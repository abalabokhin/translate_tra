"""Blind comparison of the two variants.

    compare.py make    write blind.txt (changed lines as A/B) and blind_key.json (which side had names)
    compare.py score   read blind_verdicts.json: {"1": "A" | "B" | "=" , ...} and count
Judge from blind.txt without opening blind_key.json or the variant folders.
"""
from collections import Counter
import csv
import json
from pathlib import Path
import random
import sys

HERE = Path(__file__).resolve().parent


def rows(path):
    with path.open(encoding='utf-8-sig', newline='') as handle:
        return list(csv.DictReader(handle))


def make():
    random.seed(9124)
    key, lines, same = {}, [], 0
    for source in sorted((HERE / 'source').glob('*.csv')):
        for repeat in ('1', '2', '3'):
            sides = [HERE / variant / repeat / source.name for variant in ('without', 'with')]
            if not all(path.is_file() for path in sides):
                print(f'Skipped, not translated on both sides: {source.name}, repeat {repeat}')
                continue
            for original, old, new in zip(rows(source), *map(rows, sides), strict=True):
                texts = [(row['Russian_Male'], row['Russian_Female']) for row in (old, new)]
                if texts[0] == texts[1]:
                    same += 1
                    continue
                number, names_side = str(len(key) + 1), random.choice('AB')
                a, b = texts if names_side == 'B' else texts[::-1]
                key[number] = {'names': names_side, 'file': source.name, 'repeat': repeat}
                lines.append(f"#{number} {source.stem} {original['Actor']}: {original['Dialogue_Text']}\n")
                for label, (male, female) in (('A', a), ('B', b)):
                    lines.append(f' {label} {male}' + (f'  [F: {female}]' if female and female != male else '') + '\n')
    (HERE / 'blind.txt').write_text(''.join(lines), encoding='utf-8')
    (HERE / 'blind_key.json').write_text(json.dumps(key, ensure_ascii=False, indent=1), encoding='utf-8')
    print(f'{len(key)} changed lines, {same} identical')


def score():
    key = json.loads((HERE / 'blind_key.json').read_text(encoding='utf-8'))
    verdicts = json.loads((HERE / 'blind_verdicts.json').read_text(encoding='utf-8'))
    if not verdicts.keys() <= key.keys() or not set(verdicts.values()) <= {'A', 'B', '='}:
        sys.exit('blind_verdicts.json must have A, B or = for numbers from blind.txt')
    print(f'{len(verdicts)} of {len(key)} changed lines judged')
    total = Counter()
    for number, side in verdicts.items():
        result = 'tie' if side == '=' else 'with names better' if side == key[number]['names'] else 'without names better'
        total['ALL', result] += 1
        total[key[number]['file'], result] += 1
    for (name, result), count in sorted(total.items()):
        print(name, result, count, sep='\t')


if __name__ == '__main__':
    {'make': make, 'score': score}.get(sys.argv[1] if len(sys.argv) == 2 else '', lambda: sys.exit(__doc__))()
