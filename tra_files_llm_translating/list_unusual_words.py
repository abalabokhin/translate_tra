#!/usr/bin/env python3
"""List Russian words of a translation that are neither ordinary words nor in our dictionaries.

    python3 list_unusual_words.py RUSSIAN_TRA [--mod-dictionary mod_dict.csv] [--output words.csv]

The list is for a person to read: it holds typos together with correct rare words and new names.
Nothing is changed and no model is used. Ordinary means known to wordfreq, used in the Russian
text of an official game, or present in the word list of the sibling checkout `russian-words`.
Words with a stress mark are always listed, because the game fonts may not have it.
"""
import argparse
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path

from wordfreq import zipf_frequency

from check_dictionary_terms import same_word
from official_lines import CHECKOUTS, GAMES
from tra_format import parse_tra, read_text
from translation_common import write_csv

HERE = Path(__file__).resolve().parent
DICTIONARIES = [HERE / 'dict.csv', HERE / 'mechanics_dict.csv']
WORD_LIST = CHECKOUTS / 'russian-words' / 'russian.txt'
STRESS = '\u0301'
WORD = re.compile(f'[А-Яа-яЁё{STRESS}]+')
HEADER = ['word', 'count', 'reason', 'places', 'example']


def normal(word):
    return word.lower().replace('ё', 'е').replace(STRESS, '')


def tra_words(path):
    """Yield (ID, text, words) for each male and female text of a TRA file."""
    for number, entry in parse_tra(read_text(path), allow_references=True, duplicate_policy='last').items():
        for variant in entry.variants:
            yield number, variant.text, WORD.findall(variant.text)


def dictionary_words(paths):
    found = set()
    for path in paths:
        with open(path, encoding='utf-8-sig', newline='') as handle:
            for row in list(csv.reader(handle))[1:]:
                if len(row) > 1:
                    found.update(normal(word) for word in WORD.findall(row[1]))
    return found


def ordinary_words(games=None, word_list=WORD_LIST):
    """Words of the official Russian texts and of the word list; missing files are skipped."""
    found = set()
    for _, russian in (GAMES if games is None else games).values():
        if Path(russian).is_file():
            found.update(normal(word) for _, _, words in tra_words(russian) for word in words)
    if word_list and Path(word_list).is_file():
        found.update(normal(line.strip()) for line in read_text(Path(word_list)).splitlines())
    return found


def unusual_words(paths, ordinary, known):
    """Rows of HEADER, rarest words first."""
    counts, places, examples, spelling = Counter(), defaultdict(list), {}, {}
    for path in paths:
        for number, text, words in tra_words(path):
            for word in words:
                # Sentence capitals do not make a new word; the stress mark does.
                key = word.lower()
                counts[key] += 1
                spelling.setdefault(key, word)
                examples.setdefault(key, text)
                place = f'{path.name}:@{number}'
                if place not in places[key]:
                    places[key].append(place)
    rows = []
    for key, count in counts.items():
        word = normal(key)
        if STRESS in key:
            reason = 'stress mark'
        elif (word in ordinary or zipf_frequency(key, 'ru') or zipf_frequency(word, 'ru')
              or any(same_word(name, word) for name in known)):
            continue
        else:
            reason = 'unknown word'
        text = ' '.join(examples[key].split())
        start = max(0, text.find(spelling[key]) - 60)
        rows.append(dict(zip(HEADER, [spelling[key], count, reason, ' '.join(places[key][:5]),
                                      text[start:start + 120 + len(key)]])))
    return sorted(rows, key=lambda row: (row['reason'], row['count'], row['word'].lower()))


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('russian', type=Path, help='Russian TRA file or folder')
    parser.add_argument('--mod-dictionary', type=Path, help='mod_dict.csv of this mod')
    parser.add_argument('--output', type=Path, help='CSV for the list; default: print it')
    args = parser.parse_args(argv)
    paths = sorted(args.russian.rglob('*.tra')) if args.russian.is_dir() else [args.russian]
    known = dictionary_words(DICTIONARIES + ([args.mod_dictionary] if args.mod_dictionary else []))
    rows = unusual_words(paths, ordinary_words(), known)
    if args.output:
        write_csv(args.output, HEADER, rows)
    else:
        for row in rows:
            print(f"{row['word']} ({row['count']}, {row['reason']}) {row['places']}\n    {row['example']}")
    print(f'{len(rows)} words to check')


if __name__ == '__main__':
    main()
