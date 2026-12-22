"""Broad glossary candidate rules used by collect_english_names.py.

These rules prefer false positives over missed terms: every candidate is reviewed
before translation. Each rule records a reason that the report shows to the reviewer.
"""
import re
from collections import Counter, defaultdict
from pathlib import Path

from wordfreq import zipf_frequency

from tra_format import parse_tra, read_text

RARE_ZIPF = 2.5  # same threshold as the capitalized-name rule
FOREIGN_ZIPF = 3.0  # words of a foreign phrase may also exist in English
UNTRANSLATED_ZIPF = 3.6  # single words kept unchanged by another translation
OPENING_WORD_ZIPF = 5.0  # ordinary words opening a sentence: "To the Nine Hells"

LETTER = r"[^\W\d_]"
WORD = re.compile(rf"{LETTER}+(?:[-'’]{LETTER}+)*")
SEGMENT_END = re.compile(r'[.!?,;:…"“”()|\r\n—]+')
TITLE_JOINERS = {'a', 'and', 'at', 'for', 'from', 'in', 'of', 'on', 'or', 'the', 'to', 'with', '&', '/'}
FULL_NAME = re.compile(
    r"(?<![\w<>'’-])[A-Z][\w'’-]*(?:[ \t]+(?:(?:of|the|in|on|for|from|to|with|de|van|von|&)[ \t]+)*"
    r"[A-Z][\w'’-]*)+(?![\w<>])")
ENGLISH_GRAMMAR = {'the', 'and', 'of', 'is', 'are', 'for', 'in', 'with', 'that', 'this', 'it', "it's",
                   "i'm", 'be', 'so', 'they', 'you', 'was', 'as', 'or', 'can', 'some', 'who'}
PRONOUN = re.compile(r"(?<![\w'’])I(?:['’](?:m|ve|ll|d))?(?![\w'’])")
ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZ'-"


def normalize(term):
    return ' '.join(term.replace('’', "'").split()).upper()


def frequency(word):
    return zipf_frequency(word.lower().replace('’', "'"), 'en')


def _plain(text):
    """Hide game tokens so that they neither join nor become candidates."""
    return re.sub(r'<[^>]*>', '|', text)


def _without_possessive(word):
    return re.sub(r"['’]s$", '', word, flags=re.I)


def _without_article(term):
    return re.sub(r'^(?:the|a|an) (?=\S)', '', term, flags=re.I)


def _inflection(word):
    """Dialect -in', plural and verb forms of known English words need no glossary row."""
    word = word.lower()
    if word.endswith('in') and frequency(word + 'g') >= 2:
        return True
    return word.endswith('s') and any(
        len(stem) > 3 and frequency(stem) >= RARE_ZIPF for stem in (word[:-1], word[:-2]))


def _noise(word):
    """Stretched sounds such as Aaargh or hahaha."""
    return bool(re.search(r'(.)\1\1', word, re.I) or re.fullmatch(r'(.{1,2})\1{2,}.?', word, re.I))


def _rare_words(text):
    for match in WORD.finditer(text):
        word = _without_possessive(match[0])
        if (word[0].islower() and len(word) > 2 and frequency(word) < RARE_ZIPF
                and not _inflection(word) and not _noise(word)):
            yield word


def _foreign_phrases(text):
    for segment in SEGMENT_END.split(text):
        words = WORD.findall(segment)
        rare = sum(frequency(word) < FOREIGN_ZIPF for word in words)
        if (rare >= 2 and rare * 2 >= len(words)
                and not any(word.lower().replace('’', "'") in ENGLISH_GRAMMAR for word in words)
                and not any(_inflection(word) or _noise(word) for word in words)):
            yield ' '.join(words)


def _titles(text):
    for line in text.splitlines():
        title = re.sub(r'\s*[+-]\d+$', '', line.strip().strip('"“”'))
        words = title.split()
        if (1 < len(words) <= 8 and not re.search(r'[.!?:,;|~\d]', title) and not PRONOUN.search(title)
                and not title.isupper() and sum(word[0].isupper() for word in words) >= 2
                and all(word[0].isupper() or word in TITLE_JOINERS for word in words)):
            yield title


def _opens_sentence(text, start):
    before = text[:start].rstrip(' \t"“‘\'(*')
    return not before or before[-1] in '.!?:;…\n\r|-—–~'


def _full_names(text):
    for match in FULL_NAME.finditer(text):
        name = _without_possessive(match[0])
        if name.isupper() or PRONOUN.search(name):
            continue
        words = name.split()
        if _opens_sentence(text, match.start()):
            # "To the Nine Hells": drop the ordinary opening word, keep the name.
            if words[1] in TITLE_JOINERS and frequency(words[0]) >= OPENING_WORD_ZIPF and words[1] != 'of':
                while words and (words[0] in TITLE_JOINERS or len(words) == len(name.split())):
                    words.pop(0)
            elif 'of' not in words[1:]:
                continue
        if sum(word[0].isupper() for word in words) >= 2:
            yield ' '.join(words)


def _hyphenated_names(text):
    for match in WORD.finditer(text):
        parts = _without_possessive(match[0]).split('-')
        if len(parts) > 1 and parts[0][:1].isupper() and not match[0].isupper() and not _noise(match[0]) and (
                any(len(part) > 1 and frequency(part) < RARE_ZIPF for part in parts)
                or len(parts) > 2 and parts[-1][:1].isupper()):
            yield _without_possessive(match[0])


def _untranslated(text, translations):
    """Longest word runs that another translation keeps exactly as in English."""
    kept = [WORD.findall(_plain(other)) for other in translations]
    for segment in SEGMENT_END.split(text):
        words = WORD.findall(segment)
        start = 0
        while start < len(words):
            longest = 0
            for other in kept:
                for position in range(len(other)):
                    length = 0
                    while (start + length < len(words) and position + length < len(other)
                           and words[start + length] == other[position + length]):
                        length += 1
                    longest = max(longest, length)
            run = words[start:start + longest]
            if len({word.lower() for word in run}) > 1 or (
                    len(run) == 1 and len(run[0]) > 3 and frequency(run[0]) < UNTRANSLATED_ZIPF
                    and not _noise(run[0])):
                yield ' '.join(run)
            start += max(longest, 1)


def _capitalized_words(texts, foreign):
    """Words capitalized on their own inside a sentence more often than used in lowercase."""
    lowercase = Counter(match[0] for text in texts for segment in SEGMENT_END.split(text)
                        if ' '.join(WORD.findall(segment)) not in foreign
                        for match in WORD.finditer(segment) if match[0].islower())
    inside = Counter()
    for text in texts:
        for line in text.splitlines():
            if re.match(r'\s*[-–—]', line) or ':' in line[:40]:
                continue  # statistics and field labels
            phrases = [match.span() for match in FULL_NAME.finditer(line)]
            for match in re.finditer(r"(?<![\w<'’-])[A-Z][a-z][\w'’]*(?!-)", line):
                if not _opens_sentence(line, match.start()) and not any(
                        start <= match.start() < end for start, end in phrases):
                    inside[_without_possessive(match[0])] += 1
    return {word for word, count in inside.items()
            if count > lowercase[word.lower()]}


def candidates(entries, translations=None):
    """Return {normalized: {'word', 'locations', 'reasons'}} for {location: [texts]}."""
    translations = translations or {}
    found = {}

    def add(term, location, reason):
        term = _without_article(' '.join(term.split()))
        item = found.setdefault(normalize(term), {'word': term, 'locations': {}, 'reasons': {}})
        item['locations'][location] = None
        item['reasons'][reason] = None

    foreign = set()
    plain = {location: [_plain(text) for text in texts] for location, texts in entries.items()}
    for location, texts in plain.items():
        for text in texts:
            for phrase in _foreign_phrases(text):
                foreign.add(phrase)
                add(phrase, location, 'foreign phrase')
            for reason, rule in (('rare lowercase word', _rare_words), ('title line', _titles),
                                 ('capitalized phrase', _full_names), ('hyphenated name', _hyphenated_names)):
                for term in rule(text):
                    add(term, location, reason)
            for term in _untranslated(text, translations.get(location, ())):
                add(term, location, 'unchanged in another translation')
    single = _capitalized_words([text for texts in plain.values() for text in texts], foreign)
    for location, texts in plain.items():
        for word in {_without_possessive(match[0]) for text in texts for match in WORD.finditer(text)} & single:
            add(word, location, 'capitalized word')
    return found


def combines_known_names(term, known):
    """Rare names that each have a glossary row already: "Zyxxara in Evermeet"."""
    words = [word for word in term.split() if word.lower() not in TITLE_JOINERS]
    return len(words) > 1 and all(
        frequency(word) < RARE_ZIPF and (normalize(word) in known or normalize(word)[-1:] == 'S'
                                         and normalize(word)[:-1] in known) for word in words)


def similar_names(name, names):
    """Names one edit away: likely the correct spelling of a misspelled name."""
    name = normalize(name)
    if len(name) < 5 or ' ' in name:
        return []
    splits = [(name[:i], name[i:]) for i in range(len(name) + 1)]
    edits = {left + right[1:] for left, right in splits if right}
    edits |= {left + right[1] + right[0] + right[2:] for left, right in splits if len(right) > 1}
    edits |= {left + letter + right[1:] for left, right in splits if right for letter in ALPHABET}
    edits |= {left + letter + right for left, right in splits for letter in ALPHABET}
    # Kozakura/Kozakuran and Bhaalist/Bhaalists are related words, not misspellings.
    related = {name + 'S', name + 'N', name[:-1] if name[-1] in 'SN' else name, name}
    return sorted((edits & set(names)) - related)


def _latin(texts):
    letters = [char for text in texts for char in text if char.isalpha()]
    return bool(letters) and sum(char < '\u0250' for char in letters) > 0.9 * len(letters)


def load_translations(source_files, folders=None):
    """Read other Latin-script translations of the same TRA files.

    Without explicit folders, look at the siblings of the English folder. Returns the
    used folders and {(source file, id): [texts]}, keyed by the given source paths.
    """
    english_folder = Path(source_files[0]).parent.resolve()
    automatic = folders is None
    if automatic:
        folders = sorted(path for path in english_folder.parent.iterdir()
                         if path.is_dir() and path.resolve() != english_folder)
    english = {}
    used, result = [], defaultdict(list)
    for folder in map(Path, folders):
        if not folder.is_dir():
            raise ValueError(f'{folder}: translation folder does not exist')
        try:
            files = {path.name.casefold(): path for path in folder.iterdir()
                     if path.suffix.casefold() == '.tra' and path.is_file()}
        except PermissionError as exc:
            print(f'Skipping {folder} for comparison: {exc}')
            continue
        texts, same = {}, 0
        for source in source_files:
            other = files.get(Path(source).name.casefold())
            if other is None:
                continue
            try:
                if source not in english:
                    english[source] = parse_tra(read_text(source), allow_references=True, duplicate_policy='last')
                entries = parse_tra(read_text(other), allow_references=True, duplicate_policy='last')
            except (ValueError, UnicodeError) as exc:
                print(f'Skipping {other} for comparison: {exc}')
                continue
            for number, entry in entries.items():
                original = english[source].get(number)
                values = [variant.text for variant in entry.variants if variant.text.strip()]
                if not original or not values:
                    continue
                # An untranslated sentence says nothing about its words.
                if len(values[0].split()) > 8 and values[0] in [variant.text for variant in original.variants]:
                    same += 1
                    continue
                texts[(source, number)] = values
        # Skip other scripts and folders holding (mostly) copied English text.
        if texts and same <= len(texts) and _latin([text for values in texts.values() for text in values]):
            used.append(folder)
            for key, values in texts.items():
                result[key].extend(values)
        elif not automatic:
            print(f'Skipping {folder}: no matching Latin-script translation')
    return used, dict(result)
