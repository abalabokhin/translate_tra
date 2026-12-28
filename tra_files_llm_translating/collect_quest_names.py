#!/usr/bin/env python3
"""Collect the quest names of a mod for its mod_dict.csv, so that every journal entry of a quest gets one title.

    python3 collect_quest_names.py ENGLISH_CSV_FOLDER --output quest_names.csv [--translations RUSSIAN_CSV_FOLDER]
    # fill in and check the Russian column of quest_names.csv, then:
    python3 collect_quest_names.py --accept quest_names.csv --mod-dictionary mod_dict.csv --source MOD

Run it after the source CSVs are built and before the translation. Quest names are the ADD_JOURNAL TITLE strings and
the first lines of journal entries. Names already in dict.csv or mod_dict.csv are left out. The first form changes no
dictionary: an empty Russian value in mod_dict.csv would mean "ignore this term".
"""
import argparse
import csv
import re
import sys
from collections import Counter
from pathlib import Path

from translation_common import JOURNAL_HEADING, QUEST_TITLE_FIELD, atomic_write, write_csv

DICTIONARY = Path(__file__).with_name('dict.csv')
HEADER = ['English', 'Russian', 'Entries', 'Other_Russian', 'Also_In']
CONTEXT = 'Quest name in the journal'


def read_rows(folder):
    for path in sorted(Path(folder).glob('*.csv')):
        with path.open(encoding='utf-8-sig', newline='') as handle:
            for row in csv.DictReader(handle):
                if row.get('Dialogue_Text') is not None:
                    yield path.stem, row


def is_journal(row):
    return (row.get('Text_Type') or '').strip().casefold() == 'journal'


def first_line(text, names=()):
    """The quest name at the start of an entry; a known name may lack the empty line after it."""
    match = JOURNAL_HEADING.match(text)
    if match:
        return match[1].strip()
    line, _, rest = text.partition('\n')
    return line.strip() if rest.strip() and line.strip() in names else None


def known_terms(*dictionaries):
    known = set()
    for path in dictionaries:
        if path:
            with Path(path).open(encoding='utf-8-sig', newline='') as handle:
                known.update(row[0].strip().casefold() for row in csv.reader(handle) if row and row[0].strip())
    return known


def collect(folder, known=frozenset(), translations=None):
    """Rows of the review file. The Russian of finished entries is preferred to that of the separate title string."""
    rows = list(read_rows(folder))
    entries, titles, other = Counter(), {}, []
    for stem, row in rows:
        text = row['Dialogue_Text']
        if not is_journal(row):
            other.append((stem, text))
            continue
        name = first_line(text)
        if name:
            entries[name] += 1
        elif text.strip() and (row.get('Field') or '') == QUEST_TITLE_FIELD:
            titles[text.strip()] = True
    for _, row in rows:
        if is_journal(row) and not first_line(row['Dialogue_Text']):
            name = first_line(row['Dialogue_Text'], {**entries, **titles})
            if name:
                entries[name] += 1
    names = sorted((name for name in {**entries, **titles} if name.casefold() not in known), key=str.casefold)
    from_entries, from_titles = {name: Counter() for name in names}, {name: Counter() for name in names}
    for _, row in read_rows(translations) if translations else ():
        russian = row.get('Russian_Male') or ''
        if not is_journal(row) or not russian.strip():
            continue
        name = first_line(row['Dialogue_Text'], from_entries)
        translated = russian.partition('\n')[0].strip()
        if name in from_entries:
            from_entries[name][translated] += 1
        elif row['Dialogue_Text'].strip() in from_titles:
            from_titles[row['Dialogue_Text'].strip()][russian.strip()] += 1
    result = []
    for name in names:
        found = [text for text, _ in from_entries[name].most_common() + from_titles[name].most_common()]
        found = list(dict.fromkeys(found))
        pattern = re.compile(r'(?<!\w)' + re.escape(name) + r'(?!\w)')
        also = list(dict.fromkeys(stem for stem, text in other if pattern.search(text)))
        result.append([name, found[0] if found else '', entries[name], ' | '.join(found[1:]), ' '.join(also[:5])])
    return result


def accept(review, mod_dictionary, source=''):
    """Add the checked names to the mod dictionary, keeping its other lines as they are. Returns the number added."""
    with Path(review).open(encoding='utf-8-sig', newline='') as handle:
        rows = list(csv.DictReader(handle))
    empty = [row['English'] for row in rows if not row['Russian'].strip()]
    if empty:
        raise ValueError('no Russian for: ' + '; '.join(empty))
    path = Path(mod_dictionary)
    present = []
    if path.exists():
        with path.open(encoding='utf-8-sig', newline='') as handle:
            present = [row for row in csv.reader(handle) if row]
    known = {row[0].strip().casefold() for row in present}
    added = [[row['English'].strip(), row['Russian'].strip(), CONTEXT, source] for row in rows
             if row['English'].strip().casefold() not in known]
    # Stable sort: several rows of one term keep their order.
    result = sorted(present + added, key=lambda row: row[0].casefold())
    atomic_write(path, lambda handle: csv.writer(handle, lineterminator='\n').writerows(result))
    return len(added)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('folder', nargs='?', type=Path, help='Folder with the English CSVs')
    parser.add_argument('--output', type=Path, help='Review file to write')
    parser.add_argument('--translations', type=Path, help='Finished Russian CSVs that supply the Russian column')
    parser.add_argument('--dictionary', type=Path, default=DICTIONARY, help='Default: dict.csv beside the script')
    parser.add_argument('--mod-dictionary', type=Path, help='mod_dict.csv of the mod')
    parser.add_argument('--accept', type=Path, metavar='REVIEW', help='Add the checked review file to --mod-dictionary')
    parser.add_argument('--source', default='', help='Mod name for the Source column (with --accept)')
    args = parser.parse_args(argv)
    try:
        if args.accept:
            if args.folder or not args.mod_dictionary:
                parser.error('--accept needs --mod-dictionary and no folder')
            print(f'Added {accept(args.accept, args.mod_dictionary, args.source)} quest names to {args.mod_dictionary}')
            return
        if not args.folder or not args.output:
            parser.error('provide the folder with the English CSVs and --output')
        if not args.folder.is_dir():
            raise ValueError(f'not a folder: {args.folder}')
        own = args.mod_dictionary if args.mod_dictionary and args.mod_dictionary.exists() else None
        rows = collect(args.folder, known_terms(args.dictionary, own), args.translations)
        write_csv(args.output, HEADER, [dict(zip(HEADER, row)) for row in rows])
        print(f'{len(rows)} quest names, {sum(not row[1] for row in rows)} without Russian: {args.output}')
    except (ValueError, OSError, csv.Error, KeyError) as exc:
        sys.exit(f'Error: {exc}')


if __name__ == '__main__':
    main()
