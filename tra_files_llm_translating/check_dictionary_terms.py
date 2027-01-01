#!/usr/bin/env python3
"""Find dict.csv terms whose Russian form is missing from an existing translation.

    python3 check_dictionary_terms.py ENGLISH_TRA RUSSIAN_TRA [--output terms.csv]

Both arguments are files or folders with the same file names. Nothing is changed.
The result is a list of candidates to read, not of errors: a sentence may rightly
use a pronoun or another word instead of the name.
"""
import argparse
import re
from collections import Counter, defaultdict
from pathlib import Path

from tra_format import parse_tra, read_text
from translate_dialogs import DialogTranslator
from translation_common import write_csv

DICTIONARY = Path(__file__).with_name('dict.csv')
HEADER = ['term', 'expected', 'status', 'term_ok', 'term_missing', 'file', 'id', 'english', 'russian', 'comment']
ENDING = re.compile(r'(?:иями|ями|ами|ого|его|ому|ему|ыми|ими|иях|иям|ией|ий|ый|ой|ей|ая|яя|ое|ее|ые|ие|ых|их|'
                    r'ым|им|ом|ем|ах|ях|ам|ям|ую|юю|ою|ею|ов|ев|ия|ию|ии|[аеиоуыэюяйь])$')
CYRILLIC = re.compile(r"[а-яё]+(?:['’-][а-яё]+)*", re.I)
SERVICE_WORDS = {'и', 'в', 'на', 'с', 'из', 'от', 'о', 'у', 'к', 'по', 'для', 'за', 'под', 'над'}


def words(text):
    return [word.lower().replace('ё', 'е').replace('’', "'") for word in CYRILLIC.findall(text)]


def text_words(text):
    """Words of a sentence plus the parts of compounds: эльфы-авариэль, актёр-тифлинг."""
    found = words(text)
    return found + [part for word in found if '-' in word for part in word.split('-') if len(part) > 2]


def stem(word):
    """Cut one inflectional ending; keep at least two letters."""
    short = ENDING.sub('', word)
    return short if len(short) >= 2 else word


def same_word(expected, actual):
    """True if two normalized Russian words can be forms of one word."""
    a, b = stem(expected), stem(actual)
    if a == b:
        return True
    # Fleeting vowels: дворец - дворца, коготь - когтя, крепость - крепостью.
    drop = lambda s: re.sub(r'[еоьй](?=[^аеиоуыэюяьй]$)', '', s)
    if len(a) > 3 and drop(a) == drop(b):
        return True
    # The nominative itself may look inflected (Калах - Калаха), and an adjective
    # may stand for the name (дварфский - дварфов, Амн - амнский).
    if len(expected) >= 3 and re.fullmatch(re.escape(expected) + r'(?:а|у|е|ы|и|ом|ем|ой|ей|ов|ам|ами|ах)', actual):
        return True
    root = lambda s: re.sub(r'(?<=...)ск$', '', s)
    return root(a) == root(b) or len(a) >= 4 and actual.startswith(a) and len(actual) - len(a) <= 4


def contains(russian_words, expected):
    """True if every meaningful word of the expected term has a form in the text."""
    needed = [word for word in words(expected) if word not in SERVICE_WORDS] or words(expected)
    return bool(needed) and all(any(same_word(word, other) for other in russian_words) for word in needed)


class TermIndex:
    def __init__(self, dictionary):
        self.dictionary = dictionary
        self.by_word = defaultdict(list)
        for english, options in dictionary.items():
            forms = DialogTranslator._forms(english)
            # As in the translator: a capitalized Russian side marks a case-sensitive name.
            proper = all(russian[:1].isupper() for russian, _ in options)
            pattern = re.compile(r'(?<!\w)(?:' + '|'.join(map(re.escape, forms)) + r')(?!\w)',
                                 0 if proper else re.I)
            for key in {re.search(r'\w+', form)[0].lower() for form in forms if re.search(r'\w', form)}:
                self.by_word[key].append((len(english), english, pattern))
        for entries in self.by_word.values():
            entries.sort(reverse=True)

    def find(self, text):
        """English terms in the text; a longer term hides the shorter ones inside it."""
        matches = []
        for word in re.finditer(r'\w+', text):
            for length, english, pattern in self.by_word.get(word[0].lower(), ()):
                match = pattern.match(text, word.start())
                if match:
                    matches.append((-length, *match.span(), english))
        found = []
        for _, start, end, english in sorted(matches, key=lambda match: match[:2]):
            if all(end <= other_start or start >= other_end for other_start, other_end, _ in found):
                found.append((start, end, english))
        return list(dict.fromkeys(english for _, _, english in sorted(found)))


def check(index, english, russian):
    """Yield (term, status); every nonempty Russian variant must contain the term."""
    variants = [text_words(text) for text in russian if text.strip()]
    for term in index.find(english):
        options = index.dictionary[term]
        if all(any(contains(variant, option) for option, _ in options) for variant in variants):
            yield term, 'ok'
        elif all(any(contains(variant, form) for _, comment in options
                     for form in re.findall(CYRILLIC.pattern + r'(?:\s' + CYRILLIC.pattern + ')*', comment, re.I))
                 for variant in variants):
            yield term, 'other_form'  # a form the dictionary comment mentions
        else:
            yield term, 'missing'


def tra_files(path):
    if path.is_file():
        return {'': path}
    return {file.relative_to(path).as_posix().lower(): file for file in path.rglob('*') if file.suffix.lower() == '.tra'}


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('english', type=Path)
    parser.add_argument('russian', type=Path)
    parser.add_argument('--dictionary', type=Path, default=DICTIONARY)
    parser.add_argument('--output', type=Path, default=Path('dictionary_terms.csv'))
    args = parser.parse_args()

    index = TermIndex(DialogTranslator._load_dictionary(args.dictionary))
    english_files, russian_files = tra_files(args.english), tra_files(args.russian)
    for name in sorted(set(english_files) ^ set(russian_files)):
        print(f'No pair for {name}')
    rows, counts, untranslated = [], Counter(), 0
    for name in sorted(set(english_files) & set(russian_files)):
        try:
            source, target = (parse_tra(read_text(files[name]), allow_references=True, duplicate_policy='last')
                              for files in (english_files, russian_files))
        except ValueError as error:
            print(f'NOT CHECKED {name}: {error}')
            continue
        for number in sorted(set(source) & set(target)):
            if not source[number].variants or not target[number].variants:
                continue
            english = source[number].variants[0].text
            russian = [variant.text for variant in target[number].variants]
            if not CYRILLIC.search(' '.join(russian)):
                untranslated += bool(re.search('[a-z]', english, re.I))
                continue
            for term, status in check(index, english, russian):
                counts[term, status] += 1
                if status != 'ok':
                    rows.append({'term': term, 'status': status, 'file': english_files[name].name, 'id': number,
                                 'expected': ' | '.join(option for option, _ in index.dictionary[term]),
                                 'english': english, 'russian': ' ~ '.join(russian),
                                 'comment': ' | '.join(c for _, c in index.dictionary[term] if c)})
    for row in rows:
        row['term_ok'] = counts[row['term'], 'ok']
        row['term_missing'] = counts[row['term'], 'missing']
    rows.sort(key=lambda row: (row['status'], row['term'], row['file'], row['id']))
    write_csv(args.output, HEADER, rows)
    totals = Counter()
    for (_, status), count in counts.items():
        totals[status] += count
    print(f'{dict(totals)}; {untranslated} entries without Russian text skipped; {len(rows)} rows in {args.output}')


if __name__ == '__main__':
    main()
