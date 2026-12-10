"""Test extracted CRE context on one InkGallery notification, apart from the drafts."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import csv
import io
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
SCRIPTS = HERE.parents[2]
sys.path.insert(0, str(SCRIPTS))
from codex_backend import run_cli, save
from extract_actors_using_grammar import (
    extract_death_variable_from_cre, extract_dialog_file_from_cre,
)
from text_categories import ActorIndex, baf_responses, calls, render
from translate_dialogs import DialogTranslator, TRANSLATION_RULES
from translation_common import read_csv
from weidu_usage import WeiduUsage, tokenize

WORK = SCRIPTS.parent / 'work/InkGallery'
MOD = WORK / 'InkGallery-v1.5/InkGallery'
ENGLISH = WORK / 'english_csv'
TARGET = 'TRA:setup.tra:@160'
ARMS = ('baseline', 'cre_metadata', 'cre_and_dialogue')


def load_rows():
    files = {p.name: read_csv(p, ['Additional_Info', 'Dialogue_Text', 'Source_Context'])
             for p in sorted(ENGLISH.glob('*.csv'))}
    targets = [(header, row) for header, rows in files.values() for row in rows
               if row['Additional_Info'] == TARGET]
    header, target = targets[0]
    assert len(targets) == 1
    return {name: rows for name, (_, rows) in files.items()}, header, target


def find_triggers(target):
    location = target['Source_Context'].split(';', 1)[0]
    file, line_number = location.rsplit(':', 1)
    script = MOD / file
    usage = WeiduUsage(MOD / 'InkGallery.tp2')
    for _, _, _, condition, actions in baf_responses(usage.tokens(script)):
        if not any(call.name.upper() == 'DISPLAYSTRINGHEAD' and call.line == int(line_number)
                   and render(call.args[1]) == target['TRA_Reference'] for call in calls(actions)):
            continue
        tokens = list(tokenize(condition))
        triggers = list(calls(tokens))
        # The demonstration accepts simple positive conjunctions, leaving any
        # negation or alternative conditions out of the exported evidence.
        if any(token.kind != 'string' and token.value.startswith('!') for token in tokens):
            continue
        if any(call.name.upper() == 'OR' for call in triggers):
            continue
        for call in triggers:
            if call.name.upper() not in {'DEAD', 'NUMDEAD'}:
                continue
            if len(call.args[0]) != 1 or call.args[0][0].kind != 'string':
                continue
            yield call.args[0][0].value, {
                'condition': f'{call.name}({", ".join(render(arg) for arg in call.args)})',
                'display_source': location,
            }


def extract_evidence(files, target):
    index = ActorIndex(MOD)
    cre_files = {}
    for path in sorted((MOD/'creatures').glob('*.cre')):
        identifier = extract_death_variable_from_cre(path)
        if identifier:
            cre_files.setdefault(identifier.casefold(), []).append(path)
    facts = []
    for identifier, fact in find_triggers(target):
        key = identifier.casefold()
        candidates = cre_files.get(key, [])
        actors = {a for a in index.by_name.get(key, ()) if a.name.casefold() == key}
        if len(candidates) != 1 or len(actors) != 1:
            continue
        path = candidates[0]
        actor, = actors
        aliases = [row for rows in files.values() for row in rows if row['Text_Type'] == 'creature_name'
                   and row['Actor'].casefold() == key
                   and any(Path(name.strip()).name.casefold() == path.name.casefold()
                           for name in row['Resource'].split(';'))]
        # Keep known CRE sex and uniquely routed English name as separate facts.
        fact['death_variable'] = identifier
        fact['creature_file'] = str(path.relative_to(MOD))
        if len({(r['Dialogue_Text'], r['Additional_Info']) for r in aliases}) == 1:
            fact['english_creature_name'] = aliases[0]['Dialogue_Text']
            fact['name_source'] = aliases[0]['Additional_Info']
        if actor.gender in {'MALE', 'FEMALE'}:
            fact['cre_gender'] = actor.gender
        dialogue = extract_dialog_file_from_cre(path)
        if dialogue:
            owner_lines = [
                {'source': row['Additional_Info'], 'english': row['Dialogue_Text']}
                for name, rows in files.items()
                if name.casefold().startswith(dialogue.casefold()+'_dialogue_')
                for row in rows if row['Actor'].casefold() == dialogue.casefold()
            ]
            if owner_lines:
                fact['linked_dialogue'] = owner_lines[:3]
        facts.append(fact)
    return facts


def make_request(arm, evidence, header, target, translator):
    row = dict(target)
    if arm != 'baseline':
        visible = [{key: value for key, value in fact.items()
                    if key != 'linked_dialogue' or arm == 'cre_and_dialogue'} for fact in evidence]
        row['Source_Context'] += '; source evidence from referenced creatures: ' + json.dumps(visible, ensure_ascii=False)
    rows = [header, [row[key] for key in header]]
    buffer = io.StringIO(newline='')
    csv.writer(buffer).writerows(rows)
    dialogue = translator._build_actor_info([row['Actor']])
    glossary = translator._build_dictionary_context(row['Dialogue_Text'])
    return translator._both_request(buffer.getvalue(), rows, dialogue, glossary, standalone=False), rows


def trial(output, arm, repeat, request, rows):
    out = output / 'requests' / f'{repeat}-{arm}'
    record, raw = run_cli('codex', 'gpt-6.2-sol', TRANSLATION_RULES, request[0], request[1], out, effort='low')
    result = {'arm': arm, 'repeat': repeat, 'status': record['status'],
              'wall_seconds': record['wall_seconds'], 'error': record.get('error')}
    if raw is not None:
        try:
            male, female = DialogTranslator._parse_both(raw, rows)
        except ValueError as exc:
            return dict(result, status='invalid', error=str(exc))
        result['male'], result['female'] = male['1'], female['1']
        result['feminine_archers'] = all(re.search(r'\bлучниц[а-яё]*\b', t, re.I) for t in (male['1'], female['1']))
        result['added_count'] = any(re.search(r'\b(?:3|три|тр[её]х|тр[её]м|тремя|трое|троих)\b', t, re.I)
                                    for t in (male['1'], female['1']))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--plan', action='store_true')
    parser.add_argument('--out', default=HERE, type=Path)
    args = parser.parse_args()
    output = args.out.resolve()
    files, header, target = load_rows()
    evidence = extract_evidence(files, target)
    assert evidence and any(f.get('cre_gender') == 'FEMALE' for f in evidence)
    assert any(f.get('linked_dialogue') for f in evidence)
    if args.plan:
        print(json.dumps(evidence, ensure_ascii=False, indent=2))
        return
    if any((output / name).exists() for name in ('results.json', 'requests')):
        parser.exit(2, f'Use a fresh output directory: {output}\n')
    output.mkdir(parents=True, exist_ok=True)
    save(output/'evidence.json', {'target': target, 'facts': evidence})
    translator = DialogTranslator(source_folder=ENGLISH, target_folder=output, actors_file=WORK/'actors.csv',
                                  backend='codex', model='gpt-6.2-sol', effort='low', method='both')
    jobs = [(arm, repeat, *make_request(arm, evidence, header, target, translator))
            for repeat in range(1, 4) for arm in ARMS]
    with ThreadPoolExecutor(max_workers=3) as pool:
        results = list(pool.map(lambda job: trial(output, *job), jobs))
    save(output/'results.json', results)
    keys = ['arm', 'repeat', 'status', 'male', 'female', 'feminine_archers', 'added_count',
            'wall_seconds', 'error']
    with (output/'comparison.csv').open('w', encoding='utf-8-sig', newline='') as stream:
        writer = csv.DictWriter(stream, fieldnames=keys)
        writer.writeheader()
        writer.writerows(results)
    for row in results:
        print(row, flush=True)
    sys.exit(any(r['status'] != 'completed' for r in results))

if __name__ == '__main__':
    main()
