"""Compare paired Sol translation and audit results on frozen InkGallery groups."""

import argparse
import csv
import io
import json
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import random
import sys
from threading import Event

HERE = Path(__file__).resolve().parent
SCRIPTS = HERE.parents[2]
sys.path.insert(0, str(SCRIPTS))

from codex_backend import run_cli, save
from translate_dialogs import DialogTranslator, TRANSLATION_RULES
from translation_common import female_source, merge_dialogue_rows, strict_json, validate_text


WORK = SCRIPTS.parent / 'work' / 'InkGallery'
SOURCE = WORK / 'english_csv_scene_context'
MODEL = 'gpt-6.2-sol'
DIFFICULT = {
    'glabrezu': 'L#IGB5E_dialogue_29',
    'blood': 'L#IGCS6_dialogue_45',
    'gallery': 'L#IGSTA_dialogue_46',
    'sisters_end': 'L#IGB8_dialogue_38',
    'women_archers': 'baf__l#ig05__f387f026__b0001_r01',
    'chin_yi': 'L#IGB2E2_dialogue_19',
    'fire_ring': 'item__l#igrin',
}
REVIEW_RULES = """
Audit the supplied Russian draft against both English versions and their source evidence.
Check every line for changed or omitted meaning, incorrect roles and agreement,
glossary inconsistencies, and clearly unnatural Russian. Preserve acceptable wording,
including the unaffected version of an edited line. Treat the conditions as evidence
about a scene and keep facts absent from the English out of the translation.
Return complete male and female replacements only for lines with a concrete defect.
Give the reason and the words or source evidence that support the correction.
Keep all required engine tokens and formatting. Use an empty patches array if appropriate.
"""
PATCH_FIELDS = ('id', 'reason', 'male', 'female')
PATCH_SCHEMA = {
    'type': 'object', 'additionalProperties': False, 'required': ['patches'],
    'properties': {'patches': {'type': 'array', 'items': {
        'type': 'object', 'additionalProperties': False, 'required': list(PATCH_FIELDS),
        'properties': {field: {'type': 'string'} for field in PATCH_FIELDS},
    }}},
}


def choose_sources(translator):
    """Select ordinary groups from English alone, with fixed strata and seed."""
    files = {path.stem: translator._read_csv_content(path) for path in sorted(SOURCE.glob('*.csv'))}
    selected = {label: stem for label, stem in DIFFICULT.items()}
    references = set()

    def refs(stem):
        return {row[5] for row in files[stem][1:] if row[4]}

    for stem in selected.values():
        if references.intersection(refs(stem)):
            raise ValueError(f'Selected groups share TRA entries: {stem}')
        references.update(refs(stem))

    rng = random.Random(20261210)
    for label, marker, minimum, maximum in (
        ('ordinary_dialogue_1', '_dialogue_', 4, 12),
        ('ordinary_dialogue_2', '_dialogue_', 4, 12),
        ('ordinary_script', 'baf__', 1, 4),
        ('ordinary_item', 'item__', 2, 6),
        ('ordinary_spell', 'spell__', 1, 3),
    ):
        eligible = [stem for stem, rows in files.items()
                    if marker in stem and minimum <= len(rows) - 1 <= maximum
                    and refs(stem) and not references.intersection(refs(stem))
                    and (marker != 'item__' or any('STATISTICS' in row[3] for row in rows[1:]))]
        selected[label] = rng.choice(eligible)
        references.update(refs(selected[label]))
    return {label: (stem, files[stem]) for label, stem in selected.items()}


def prepare():
    translator = DialogTranslator(
        SOURCE, HERE, actors_file=WORK / 'actors.csv', dict_file=SCRIPTS / 'dict.csv',
        backend='codex', model=MODEL)
    # This attested base-game term was missing from the historical pilot prompt.
    # Supply it uniformly as glossary data for this experiment.
    translator.dictionary['Building of Six'] = [('Здание Совета шестерых', 'The BG2EE location.')]
    fixtures = {}
    for label, (stem, rows) in choose_sources(translator).items():
        merged, slots = merge_dialogue_rows(rows)
        buffer = io.StringIO(newline='')
        csv.writer(buffer).writerows(merged)
        actors = translator._build_actor_info(translator._get_actors_in_dialog(rows[1:]))
        glossary = translator._build_dictionary_context('\n'.join(
            row[3] + '\n' + female_source(dict(zip(merged[0], row)), row[3])
            for row in merged[1:]))
        if label == 'gallery':
            glossary += ('\nHaer’Dalis addressing Player1 as "my raven": '
                         'мой ворон (male), моя чёрная птица (female), as in the BG2EE locale.')
        prompt, schema = translator._both_request(buffer.getvalue(), merged, actors, glossary)
        fixtures[label] = {'file': stem + '.csv', 'rows': rows, 'merged': merged, 'slots': slots,
                           'prompt': prompt, 'schema': schema}
    return fixtures


def audit_draft(fixture, draft):
    data = json.loads(fixture['prompt'])
    data['instruction'] = 'Audit the supplied draft and return only necessary corrections.'
    for line in data['dialogue']:
        line['russian_male'] = draft[line['id']]['male']
        line['russian_female'] = draft[line['id']]['female']
    data['output'] = {'patches': [{'id': 'line id', 'reason': 'defect and source evidence',
                                   'male': 'complete male line', 'female': 'complete female line'}]}
    return json.dumps(data, ensure_ascii=False)


def apply_patches(raw, fixture, draft):
    value = strict_json(raw)
    if not isinstance(value, dict) or set(value) != {'patches'} or not isinstance(value['patches'], list):
        raise ValueError('Expected one patches array')
    lines = {line['id']: line for line in json.loads(fixture['prompt'])['dialogue']}
    candidate = draft.copy()
    seen = set()
    changes = []
    for patch in value['patches']:
        if (not isinstance(patch, dict) or set(patch) != set(PATCH_FIELDS)
                or any(not isinstance(patch[key], str) for key in PATCH_FIELDS)):
            raise ValueError('Malformed patch')
        key = patch['id']
        if key in seen or key not in lines or not patch['reason'].strip():
            raise ValueError(f'Invalid or duplicate patch ID, or missing reason: {key}')
        seen.add(key)
        pair = {gender: patch[gender] for gender in ('male', 'female')}
        try:
            validate_text(lines[key]['english'], pair['male'], f'{key}/male')
            validate_text(lines[key]['english_female'], pair['female'], f'{key}/female')
        except ValueError as exc:
            changes.append(dict(patch, status='rejected', error=str(exc)))
        else:
            status = 'unchanged' if pair == draft[key] else 'applied'
            candidate[key] = pair
            changes.append(dict(patch, status=status))
    return candidate, changes


def run_arm(args, folder, arm, fixture, stop, draft=None):
    out = folder / arm
    saved = out / 'candidate.json'
    if saved.exists():
        return json.loads(saved.read_text(encoding='utf-8'))
    if stop.is_set() or out.exists():
        return None
    if arm == 'audit':
        system, prompt, schema = TRANSLATION_RULES + REVIEW_RULES, audit_draft(fixture, draft), PATCH_SCHEMA
    else:
        system, prompt, schema = TRANSLATION_RULES, fixture['prompt'], fixture['schema']
    call, raw = run_cli(args.codex_bin, MODEL, system, prompt, schema, out,
                        effort='low' if arm == 'low' else 'high')
    if raw is None:
        if call.get('failure_kind') in {'quota', 'time'}:
            stop.set()
        print(f'{folder.parent.name} {folder.name} {arm}: {call["status"]}', flush=True)
        return None
    try:
        if arm == 'audit':
            candidate, changes = apply_patches(raw, fixture, draft)
            save(out / 'patches.json', changes)
        else:
            male, female = DialogTranslator._parse_both(raw, fixture['merged'])
            candidate = {key: {'male': male[key], 'female': female[key]} for key in male}
    except ValueError as exc:
        save(out / 'validation.json', {'error': str(exc)})
        print(f'{folder.parent.name} {folder.name} {arm}: invalid ({exc})', flush=True)
        return None
    save(saved, candidate)
    print(f'{folder.parent.name} {folder.name} {arm}: completed ({call["wall_seconds"]:.1f}s)', flush=True)
    return candidate


def run_trial(args, label, fixture, repeat, stop):
    folder = args.output / 'requests' / label / str(repeat)
    draft = run_arm(args, folder, 'low', fixture, stop)
    if draft is not None:
        run_arm(args, folder, 'audit', fixture, stop, draft)
    run_arm(args, folder, 'high', fixture, stop)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=HERE / 'run-01')
    parser.add_argument('--repeats', type=int, default=3)
    parser.add_argument('--jobs', type=int, default=6)
    parser.add_argument('--codex-bin', default='codex')
    parser.add_argument('--plan', action='store_true')
    parser.add_argument('--preflight', action='store_true', help='Run the first low-effort call only')
    args = parser.parse_args()
    if min(args.jobs, args.repeats) < 1:
        parser.error('repeats and jobs must be positive')
    fixtures = prepare()
    print({label: (case['file'], len(case['merged']) - 1) for label, case in fixtures.items()}, flush=True)
    args.output.mkdir(parents=True, exist_ok=True)
    frozen = args.output / 'fixtures.json'
    plan = {'model': MODEL, 'repeats': args.repeats, 'translation_rules': TRANSLATION_RULES,
            'review_rules': REVIEW_RULES, 'patch_schema': PATCH_SCHEMA, 'fixtures': fixtures}
    if frozen.exists() and json.loads(frozen.read_text(encoding='utf-8')) != plan:
        parser.error('The frozen inputs differ. Choose a new output directory.')
    save(frozen, plan)
    if args.plan:
        return
    stop = Event()
    if args.preflight:
        first_label, first = next(iter(fixtures.items()))
        if run_arm(args, args.output / 'requests' / first_label / '1', 'low', first, stop) is None:
            sys.exit(1)
        return
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(run_trial, args, label, fixture, repeat, stop)
                   for repeat in range(1, args.repeats + 1) for label, fixture in fixtures.items()]
        for future in futures:
            future.result()
    if stop.is_set():
        sys.exit('The CLI reported an allowance or time limit. Saved requests are retained.')


if __name__ == '__main__':
    main()
