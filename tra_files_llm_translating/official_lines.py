#!/usr/bin/env python3
"""Find official Russian translations of lines that a mod copied from an Infinity Engine game.

    python3 official_lines.py ENGLISH_TRA [--output lines.csv]

translate_dialogs.py sends the matches to the model as a reference. This command only lists them.
"""
import argparse
import re
from collections import Counter, defaultdict
from difflib import SequenceMatcher
from functools import lru_cache
from pathlib import Path

from tra_format import parse_tra, read_text

REFERENCE = Path(__file__).resolve().with_name('reference')
CHECKOUTS = REFERENCE.parents[2]
# Game: English and Russian exports with the same string numbers. The first game wins a tie.
GAMES = {
    'BG2EE': (REFERENCE / 'bg2ee-english.tra', CHECKOUTS / 'BG2EE-russian/bg2eer/tra/bg2eer.tra'),
    'SoD': (REFERENCE / 'sod-english.tra', CHECKOUTS / 'sod_rus/sodrus/tra/sod-russian.tra'),
    'BG1EE': (REFERENCE / 'bg1-english.tra', CHECKOUTS / 'BG1RUS-EET/bgeetextpackeetnames/tra/bgee.tra'),
    'IWDEE': (REFERENCE / 'iwdee-english.tra', CHECKOUTS / 'IWDEE-russian/iwdeetra/tra/rec.tra'),
    'IWD2': (REFERENCE / 'iwd2-english.tra', CHECKOUTS / 'iwd2_rus/iwd2tra/Russian/tra/rec_utf8.tra'),
    'PSTEE': (CHECKOUTS / 'PSTEE-russian/psteeru/tra/pstee.tra', CHECKOUTS / 'PSTEE-russian/psteeru/tra/ru.tra'),
}
MIN_EXACT_WORDS = 4     # "Yes." or "What is it?" depend on the scene too much
MIN_SHARED_WORDS = 8    # "what do you want me to do" alone is a common phrase, not a copied line
MIN_SHARED = 0.7        # share of the mod line's words found in the official line, in the same order
MIN_RUN = 3             # shorter runs of equal words are chance
MAX_WORDS = 400
MAX_VARIANTS = 3
SHINGLE = 4
WORD = re.compile(r"\w+(?:'\w+)*")
CYRILLIC = re.compile('[а-яё]', re.I)


def words(text):
    return tuple(WORD.findall(text.replace('’', "'").casefold()))


def _texts(entry):
    """Male and female text; the female one is empty if it does not differ."""
    # Mods write "..."; the model would copy the single character of the official text.
    male, female = ([variant.text.strip().replace('…', '...') for variant in entry.variants] + [''])[:2]
    return male, '' if female == male else female


class OfficialLines:
    def __init__(self, games=None):
        self.lines = []      # game, number, English, Russian, Russian for a female protagonist
        self.exact = defaultdict(list)
        self.shingles = defaultdict(list)
        self.missing = []
        self._words = []
        for game, paths in (GAMES if games is None else games).items():
            if not all(Path(path).is_file() for path in paths):
                self.missing.append(game)
                continue
            english, russian = (parse_tra(read_text(path), allow_references=True, duplicate_policy='last')
                                for path in paths)
            for number, entry in english.items():
                translated = russian.get(number)
                if not entry.variants or not translated or not translated.variants:
                    continue
                text, (male, female) = entry.variants[0].text.strip(), _texts(translated)
                if CYRILLIC.search(male):
                    self._add(game, number, text, male, female)

    def _add(self, game, number, english, male, female):
        found = words(english)
        if not MIN_EXACT_WORDS <= len(found) <= MAX_WORDS:
            return
        index = len(self.lines)
        self.lines.append((game, number, english, male, female))
        self._words.append(found)
        self.exact[found].append(index)
        for shingle in {found[i:i + SHINGLE] for i in range(len(found) - SHINGLE + 1)}:
            self.shingles[shingle].append(index)

    def _shared(self, found, index):
        blocks = SequenceMatcher(None, found, self._words[index], autojunk=False).get_matching_blocks()
        return sum(block.size for block in blocks if block.size >= MIN_RUN)

    def find(self, text):
        """References for one English line, best first: {game, number, match, english, russian[, russian_female]}."""
        found = words(text)
        if len(found) < MIN_EXACT_WORDS or len(found) > MAX_WORDS:
            return []
        if found in self.exact:
            return self._variants(found, 'same')
        counts = Counter()
        for shingle in {found[i:i + SHINGLE] for i in range(len(found) - SHINGLE + 1)}:
            counts.update(self.shingles.get(shingle, ()))
        best = max(((self._shared(found, index), -abs(len(self._words[index]) - len(found)), -index)
                    for index, _ in counts.most_common(20)), default=(0, 0, 0))
        if best[0] < max(MIN_SHARED_WORDS, MIN_SHARED * len(found)):
            return []
        return self._variants(self._words[-best[2]], 'similar')

    def _variants(self, found, match):
        """Different Russian translations of one official line, e.g. for speakers of different genders."""
        result, seen = [], set()
        for index in self.exact[found]:
            if self.lines[index][3:] not in seen:
                seen.add(self.lines[index][3:])
                result.append(self._reference(index, match))
        return result[:MAX_VARIANTS]

    def _reference(self, index, match):
        game, number, english, male, female = self.lines[index]
        result = {'game': game, 'number': number, 'match': match, 'english': english, 'russian': male}
        if female:
            result['russian_female'] = female
        return result


@lru_cache(maxsize=1)
def official_lines():
    return OfficialLines()


def main(argv=None):
    from translation_common import split_comment, write_csv
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('english', type=Path, help='English TRA file or folder')
    parser.add_argument('--output', type=Path, help='CSV with the matches; default: print them')
    args = parser.parse_args(argv)
    index = official_lines()
    if index.missing:
        print('No files for: ' + ', '.join(index.missing))
    rows, total = [], 0
    for path in sorted(args.english.glob('*.tra')) if args.english.is_dir() else [args.english]:
        for number, entry in parse_tra(read_text(path), allow_references=True, duplicate_policy='last').items():
            if not entry.variants:
                continue
            total += 1
            text = split_comment(entry.variants[0].text)[1]
            rows += [[path.name, f'@{number}', match['match'], match['game'], f"#{match['number']}",
                      text, match['english'], match['russian'], match.get('russian_female', '')]
                     for match in index.find(text)]
    header = ['file', 'id', 'match', 'game', 'strref', 'mod_english', 'official_english', 'official_russian',
              'official_russian_female']
    if args.output:
        write_csv(args.output, header, [dict(zip(header, row)) for row in rows])
    else:
        for row in rows:
            print(' | '.join(row[:5]) + '\n  ' + '\n  '.join(filter(None, row[5:])))
    print(f'{len({(row[0], row[1]) for row in rows})} of {total} lines have an official translation')


if __name__ == '__main__':
    main()
