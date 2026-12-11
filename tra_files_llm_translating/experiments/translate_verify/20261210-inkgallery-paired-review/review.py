"""Export the available paired candidates and prepare an arm-blind review sheet."""

import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2]))

from codex_backend import save
from tra_format import parse_tra
from translation_common import atomic_write, parse_reference, write_csv
from update_tra_from_csv import TraUpdater
from run import WORK


ARMS = ('low', 'high', 'audit')
TRA = WORK / 'InkGallery-v1.5' / 'InkGallery' / 'languages' / 'english'
REVIEW_COLUMNS = ('candidate', 'group', 'reference', 'english_male', 'english_female',
                  'russian_male', 'russian_female')


def load(path):
    return json.loads(path.read_text(encoding='utf-8'))


def collect(folder, plan):
    requests = []
    trials = defaultdict(dict)
    totals = {arm: Counter() for arm in ARMS}
    for group, fixture in plan['fixtures'].items():
        for repeat in range(1, plan['repeats'] + 1):
            for arm in ARMS:
                out = folder / 'requests' / group / str(repeat) / arm
                call = load(out / 'call.json') if (out / 'call.json').exists() else {}
                candidate = out / 'candidate.json'
                validation = out / 'validation.json'
                patches_path = out / 'patches.json'
                changes = load(patches_path) if patches_path.exists() else []
                patch_counts = Counter(patch['status'] for patch in changes)
                status = ('exportable' if candidate.exists() else 'invalid' if validation.exists() else
                          call.get('status', 'missing'))
                error = load(validation)['error'] if validation.exists() else call.get('error')
                requests.append(dict(group=group, repeat=repeat, arm=arm, status=status, error=error,
                                     wall_seconds=call.get('wall_seconds'), usage=call.get('usage'),
                                     patches=dict(patch_counts)))
                totals[arm][status] += 1
                if call:
                    totals[arm]['calls'] += 1
                    totals[arm]['request_seconds'] += call.get('wall_seconds', 0)
                    totals[arm].update(call.get('usage') or {})
                    totals[arm].update({f'patches_{status}': n for status, n in patch_counts.items()})
                if candidate.exists():
                    trials[repeat, arm][group] = load(candidate)
                    if arm == 'audit':
                        draft = trials[repeat, 'low'][group]
                        prompt = (out / 'prompt.txt').read_text(encoding='utf-8')
                        supplied = json.loads(prompt.split('\n\nDIALOGUE DATA:\n', 1)[1])
                        actual = {line['id']: {'male': line['russian_male'], 'female': line['russian_female']}
                                  for line in supplied['dialogue']}
                        if actual != draft:
                            raise ValueError(f'{group}/{repeat}: reviewer received a different draft')
    return requests, trials, totals


def exported_trials(folder, plan, trials):
    review_rows = {}
    provenance = defaultdict(list)
    for (repeat, arm), groups in sorted(trials.items()):
        output = folder / 'exports' / str(repeat) / arm
        updater = TraUpdater(TRA, folder, output)
        for group, candidate in groups.items():
            fixture = plan['fixtures'][group]
            lines = json.loads(fixture['prompt'])['dialogue']
            for line, row in zip(lines, fixture['merged'][1:], strict=True):
                if row[4]:
                    pair = candidate[line['id']]
                    updater._register(row[5], pair['male'], pair['female'], fixture['file'])
        exports = {}
        for source in sorted(TRA.iterdir()):
            key = source.name.casefold()
            if key not in updater.translations:
                continue
            rendered = updater.update_tra_file(source, write=False)
            atomic_write(output / source.name, lambda handle: handle.write(rendered))
            original, exported = updater.parse_tra_file(source), parse_tra(rendered)
            for number, pair in updater.translations[key].items():
                variants = exported[number].variants
                a, b = variants[0], variants[-1]
                expected_sounds = (original[number].variants[0].sound, original[number].variants[-1].sound)
                if (a.text, b.text) != (pair['male'], pair['female']) or (a.sound, b.sound) != expected_sounds:
                    raise ValueError(f'{source.name}:@{number}: text or sound metadata changed during export')
                exports[key, number] = (a.text, b.text)
        for group, candidate in groups.items():
            fixture = plan['fixtures'][group]
            for line, row in zip(json.loads(fixture['prompt'])['dialogue'], fixture['merged'][1:], strict=True):
                if not row[4]:
                    continue
                male, female = exports[parse_reference(row[5])]
                fingerprint = json.dumps([row[5], male, female], ensure_ascii=False)
                key = hashlib.sha256(fingerprint.encode()).hexdigest()[:16]
                review_rows[key] = dict(zip(
                    REVIEW_COLUMNS, (key, group, row[5], line['english'], line['english_female'], male, female)))
                provenance[key].append(dict(repeat=repeat, arm=arm))
    return review_rows, provenance


def score(folder, rows, provenance):
    with (HERE / 'rubric.tsv').open(encoding='utf-8') as stream:
        rubric = {row['reference']: row for row in csv.DictReader(stream, delimiter='\t')}
    with (folder / 'judgments.tsv').open(encoding='utf-8') as stream:
        judgments = {row['candidate']: row for row in csv.DictReader(stream, delimiter='\t')}
    expected = {key for key, row in rows.items() if row['reference'] in rubric}
    if judgments.keys() != expected:
        raise ValueError(f'Judgments differ from the frozen rubric: '
                         f'{len(expected - judgments.keys())} missing, {len(judgments.keys() - expected)} extra')
    cells = defaultdict(dict)
    groups = {}
    for key, judgment in judgments.items():
        result = judgment['result']
        if result not in {'pass', 'fail'} or (result == 'fail' and not judgment['note']):
            raise ValueError(f'Invalid or unexplained judgment: {key}')
        row = rows[key]
        groups[row['reference']] = row['group']
        for trial in provenance[key]:
            cells[row['reference'], trial['repeat']][trial['arm']] = result
    arm_results = {arm: Counter() for arm in ARMS}
    paired_results = {arm: Counter() for arm in ('high', 'audit')}
    details = []
    for (reference, repeat), arms in sorted(cells.items()):
        group = groups[reference]
        group_kind = 'ordinary' if group.startswith('ordinary_') else 'difficult'
        details.append(dict(reference=reference, category=rubric[reference]['category'],
                            group=group, repeat=repeat, **{arm: arms.get(arm, '') for arm in ARMS}))
        for arm, result in arms.items():
            arm_results[arm][result] += 1
            arm_results[arm][f'{group_kind}_{result}'] += 1
        if 'low' in arms:
            for arm in paired_results.keys() & arms.keys():
                before, after = arms['low'], arms[arm]
                paired_results[arm][f'{before}_to_{after}'] += 1
    write_csv(folder / 'score_by_reference.csv', ('reference', 'category', 'group', 'repeat', *ARMS), details)
    save(folder / 'score.json', {'arms': arm_results, 'versus_low': paired_results})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('folder', nargs='?', type=Path, default=HERE / 'paired')
    args = parser.parse_args()
    folder = args.folder
    plan = load(folder / 'fixtures.json')
    requests, trials, totals = collect(folder, plan)
    rows, provenance = exported_trials(folder, plan, trials)
    save(folder / 'usage.json', totals)
    save(folder / 'request_status.json', requests)
    save(folder / 'review_provenance.json', provenance)
    write_csv(folder / 'blind_review.csv', REVIEW_COLUMNS,
              sorted(rows.values(), key=lambda row: (row['group'], row['reference'], row['candidate'])))
    print(json.dumps(totals, ensure_ascii=False, indent=2))
    print(f'{len(rows)} unique candidate pairs in the exported review sheet.')
    if (folder / 'judgments.tsv').exists():
        score(folder, rows, provenance)


if __name__ == '__main__':
    main()
