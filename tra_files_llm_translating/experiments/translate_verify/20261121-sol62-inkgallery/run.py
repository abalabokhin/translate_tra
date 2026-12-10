"""Compare archived-prompt retranslation with editing the actual InkGallery draft."""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import csv
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
OUT = Path(__file__).resolve().parent
SCRIPTS = OUT.parents[2]
sys.path.insert(0, str(SCRIPTS))
from codex_backend import CLI_INSTRUCTION, run_cli, save
from translation_common import merge_dialogue_rows, strict_json, validate_text

ROOT = SCRIPTS.parent / 'work/InkGallery'
DRAFT = ROOT / 'russian_csv_sol62_pro'
CASES = {
    'glabrezu': 'L#IGB5E_dialogue_29',
    'blood': 'L#IGCS6_dialogue_45',
    'gallery': 'L#IGSTA_dialogue_46',
    'sisters_end': 'L#IGB8_dialogue_38',
    'women_archers': 'baf__l#ig05__f387f026__b0001_r01',
    'chin_yi': 'L#IGB2E2_dialogue_19',
    'fire_ring': 'item__l#igrin',
}
ARMS = {
    'sol_low_translate': ('gpt-6.2-sol', 'low'),
    'sol_high_translate': ('gpt-6.2-sol', 'high'),
    'astra_high_translate': ('gpt-6.2-astra', 'high'),
    'sol_high_review': ('gpt-6.2-sol', 'high'),
    'sol_low_with_context': ('gpt-6.2-sol', 'low'),
}
CONTEXT = {
    'women_archers': ('The bow-wielders in this victory notification are the same female archers '
                      'described earlier as the glabrezu’s huntresses.'),
    'chin_yi': ('Use the official Russian BG2EE spelling Кван Инь for Kwan Ying '
                '(Celestial Fury item description, strref 60102).'),
}
REVIEW_RULES = """Review the existing Russian translations against their English sources and supplied context.
Check both Player1 variants, including where the existing variants match. Prioritize factual
meaning, speaker/addressee agreement, omission, mistranslated conditions, important terms and
clearly unnatural Russian. Retain acceptable wording even when another version is possible.
Correct only concrete problems and preserve each unaffected variant and part of the line.
Check what the scene establishes before deciding a speaker or referent. When an external
glossary or context fact is missing, leave acceptable ambiguous wording alone.
Return a patch for each affected ID with a brief reason and both complete Russian variants.
Keep the original formatting constraints and every protected token. An empty patches
array is appropriate if there are no actionable issues.
"""
PATCH_SCHEMA = {
    'type': 'object', 'additionalProperties': False, 'required': ['patches'],
    'properties': {'patches': {'type': 'array', 'items': {
        'type': 'object', 'additionalProperties': False, 'required': ['id', 'reason', 'male', 'female'],
        'properties': {key: {'type': 'string'} for key in ('id', 'reason', 'male', 'female')},
    }}},
}

def load_case(stem):
    archived, = DRAFT.glob(f'_requests/*/*-{stem}-both')
    raw_prompt = (archived / 'prompt.txt').read_text(encoding='utf-8')
    saved = (archived / 'schema.json').read_text(encoding='utf-8')
    system, sep, user = raw_prompt.removeprefix(CLI_INSTRUCTION).partition('\n\nDIALOGUE DATA:\n')
    assert sep
    with (DRAFT / f'{stem}.csv').open(encoding='utf-8-sig', newline='') as stream:
        rows = list(csv.reader(stream))
    merged, _ = merge_dialogue_rows(rows)
    header = merged[0]
    before, refs = {}, {}
    original = json.loads(user)
    for line, row in zip(original['dialogue'], merged[1:], strict=True):
        key = line['id']
        record = dict(zip(header, row))
        assert record['Dialogue_Text'] == line['english'], (stem, key)
        before[key] = dict(male=record['Russian_Male'], female=record['Russian_Female'])
        refs[key] = record['Additional_Info']
    return dict(system=system, user=user, schema=json.loads(saved), baseline=before, refs=refs,
                source_prompt=str(archived.relative_to(ROOT)), sha256=hashlib.sha256(raw_prompt.encode()).hexdigest())

def check_pair(line, pair):
    assert isinstance(pair, dict) and set(pair) == {'male', 'female'}
    validate_text(line['english'], pair['male'], f"{line['id']}/male")
    validate_text(line['english_female'], pair['female'], f"{line['id']}/female")

def run(case_name, case, arm, out=None):
    out = out or OUT / 'requests' / case_name / arm
    model, effort = ARMS[arm]
    user, system, schema = case['user'], case['system'], case['schema']
    review = arm == 'sol_high_review'
    data = json.loads(user)
    lines = {line['id']: line for line in data['dialogue']}
    if review:
        system += '\n' + REVIEW_RULES
        data['instruction'] = 'Review both versions using the editorial instructions and return only patches.'
        for key, line in lines.items():
            line['russian_male'] = case['baseline'][key]['male']
            line['russian_female'] = case['baseline'][key]['female']
        data['output'] = {'patches': [{'id': 'line id', 'reason': 'specific issue',
                                      'male': 'complete Russian male line', 'female': 'complete Russian female line'}]}
        user = json.dumps(data, ensure_ascii=False)
        schema = PATCH_SCHEMA
    elif arm == 'sol_low_with_context':
        data['editorial_context'] = CONTEXT[case_name]
        system += '\nApply the provided editorial context as established source facts and terminology.\n'
        user = json.dumps(data, ensure_ascii=False)
    record, reply = run_cli('codex', model, system, user, schema, out, effort=effort)
    result = {'status': record['status'], 'call': str(out.relative_to(OUT)),
              'model': model, 'effort': effort, 'invalid': []}
    if reply is None:
        result['error'] = record['error']
        return result
    value = strict_json(reply)
    if review:
        candidate = dict(case['baseline'])
        patched = set()
        assert set(value) == {'patches'}
        for change in value['patches']:
            key = change['id']
            assert key in lines and key not in patched, (key, change)
            patched.add(key)
            pair = {gender: change[gender] for gender in ('male','female')}
            try:
                check_pair(lines[key], pair)
            except ValueError as exc:
                result['invalid'].append({'id': key, 'error': str(exc)})
            else:
                candidate[key] = pair
    else:
        assert set(value) == {'translations'} and value['translations'].keys() == lines.keys()
        candidate = value['translations']
        for key, line in lines.items():
            try:
                check_pair(line, candidate[key])
            except ValueError as exc:
                result['invalid'].append({'id': key, 'error': str(exc)})
    save(out / 'candidate.json', candidate)
    result['changed_pairs'] = sum(pair != case['baseline'][key] for key,pair in candidate.items())
    return result

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--plan', action='store_true')
    args = parser.parse_args()
    cases = {name: load_case(stem) for name, stem in CASES.items()}
    print({name: len(case['baseline']) for name,case in cases.items()}, flush=True)
    if args.plan:
        return
    save(OUT / 'fixtures.json', cases)
    results = {}
    astra = 'astra_high_translate'
    # Test one real request before sending more calls to this model ID.
    first_astra = 'glabrezu'
    jobs = [(name, arm) for name in cases for arm in ARMS
            if (arm != astra or name == first_astra)
            and (arm != 'sol_low_with_context' or name in CONTEXT)]
    with ThreadPoolExecutor(max_workers=6) as pool:
        futures = {pool.submit(run, name, cases[name], arm): (name,arm) for name,arm in jobs}
        while futures:
            future = next(as_completed(futures))
            name, arm = futures.pop(future)
            try:
                record = future.result()
            except (ValueError, TypeError, KeyError, AssertionError) as error:
                record = {'status':'invalid', 'error':str(error)}
            results.setdefault(name, {})[arm] = record
            save(OUT / 'results.json', results)
            print(f'{name:15} {arm:22} {record["status"]} {record.get("invalid", [])}', flush=True)
            if (name, arm) == (first_astra, astra) and record['status'] == 'completed':
                futures.update({pool.submit(run, other, cases[other], astra): (other,astra)
                                for other in cases if other != first_astra})

if __name__ == '__main__':
    main()
