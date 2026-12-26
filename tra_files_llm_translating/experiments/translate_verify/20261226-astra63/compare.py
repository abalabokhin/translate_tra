"""Blind comparison of two variants: medium and high are Astra 6.3 against the saved Sol 6.2 high
baseline, opus is Opus 5.6 high against Astra 6.3 high.

    compare.py make [name]     write blind_<name>.txt and blind_<name>_key.json
    compare.py score [name]    read blind_<name>_verdicts.json: {"1": "A" | "B" | "=", ...} and count
Judge from the text file without opening the key or the output folders.
Identical A/B pairs that recur in several repeats are listed once and counted once per repeat.
"""
from collections import Counter
import csv
import json
from pathlib import Path
import random
import sys

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / '20261224-actor-names'
# name: (first folder, its label, second folder, its label and key field)
PAIRS = {
    'medium': (BASE / 'with', 'Sol', HERE / 'astra_medium', 'Astra'),
    'high': (BASE / 'with', 'Sol', HERE / 'astra_high', 'Astra'),
    'opus': (HERE / 'astra_high', 'Astra', HERE / 'opus_high', 'Opus'),
}


def rows(path):
    with path.open(encoding='utf-8-sig', newline='') as handle:
        return list(csv.DictReader(handle))


def make(name):
    first_folder, _, second_folder, label_2 = PAIRS[name]
    random.seed(63)
    found, same = {}, 0
    for source in sorted((BASE / 'source').glob('*.csv')):
        originals = rows(source)
        for repeat in ('1', '2', '3'):
            sides = [first_folder / repeat / source.name, second_folder / repeat / source.name]
            if not all(path.is_file() for path in sides):
                print(f'Skipped, not translated on both sides: {source.name}, repeat {repeat}')
                continue
            for index, (original, first, second) in enumerate(zip(originals, *map(rows, sides), strict=True)):
                texts = tuple((row['Russian_Male'], row['Russian_Female']) for row in (first, second))
                if texts[0] == texts[1]:
                    same += 1
                    continue
                entry = found.setdefault((source.stem, index, texts), {'original': original, 'repeats': []})
                entry['repeats'].append(repeat)
    key, lines = {}, []
    # Repeats of one line stand together, in random order, so the judge sees the same source once.
    for (stem, index, texts), entry in sorted(found.items(), key=lambda item: (item[0][:2], random.random())):
        number, second_side = str(len(key) + 1), random.choice('AB')
        a, b = texts if second_side == 'B' else texts[::-1]
        key[number] = {label_2.lower(): second_side, 'file': stem, 'repeats': entry['repeats']}
        original = entry['original']
        lines.append(f"#{number} {stem} {original['Actor']}: {original['Dialogue_Text']}\n")
        for label, (male, female) in (('A', a), ('B', b)):
            lines.append(f' {label} {male}' + (f'  [F: {female}]' if female and female != male else '') + '\n')
    (HERE / f'blind_{name}.txt').write_text(''.join(lines), encoding='utf-8')
    (HERE / f'blind_{name}_key.json').write_text(json.dumps(key, ensure_ascii=False, indent=1), encoding='utf-8')
    print(f"{sum(len(k['repeats']) for k in key.values())} changed lines in {len(key)} distinct pairs, {same} identical")


def score(name):
    # A second judge's verdicts, if any, come from judge_codex.py.
    for judge in ('', '_sol'):
        if (HERE / f'blind_{name}{judge}_verdicts.json').is_file():
            print(f"Judge: {'Sol' if judge else 'Claude'}")
            count_verdicts(name, judge)


def count_verdicts(name, judge):
    _, label_1, _, label_2 = PAIRS[name]
    key = json.loads((HERE / f'blind_{name}_key.json').read_text(encoding='utf-8'))
    verdicts = json.loads((HERE / f'blind_{name}{judge}_verdicts.json').read_text(encoding='utf-8'))
    if not verdicts.keys() <= key.keys() or not set(verdicts.values()) <= {'A', 'B', '='}:
        sys.exit('Verdicts must be A, B or = for numbers from the blind file')
    print(f'{len(verdicts)} of {len(key)} distinct pairs judged')
    total = Counter()
    for number, side in verdicts.items():
        result = 'tie' if side == '=' else f'{label_2} better' if side == key[number][label_2.lower()] else f'{label_1} better'
        for repeat in key[number]['repeats']:
            for group in ('ALL', f'repeat {repeat}', key[number]['file']):
                total[group, result] += 1
    for (group, result), count in sorted(total.items()):
        print(group, result, count, sep='\t')


if __name__ == '__main__':
    command = {'make': make, 'score': score}.get(sys.argv[1] if len(sys.argv) in (2, 3) else '')
    if not command:
        sys.exit(__doc__)
    command(sys.argv[2] if len(sys.argv) == 3 else 'medium')
