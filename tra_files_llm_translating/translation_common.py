"""Shared validation and atomic file writing for the dialogue translation pipeline."""

import csv
import json
import os
import re
import tempfile
from collections import Counter
from functools import lru_cache
from pathlib import Path
from find_closest_item import statistics_section, statistics_parts, statistics_numbers

DIALOGUE_COLUMNS = ['Actor', 'Line_ID', 'Predecessors', 'Dialogue_Text',
                    'TRA_Reference', 'Additional_Info']
TRANSLATION_COLUMNS = ['Russian_Male', 'Russian_Female']
DEFAULT_MECHANICS_DICTIONARY = Path(__file__).resolve().with_name('mechanics_dict.csv')
ENGINE_TAGS_FILE = Path(__file__).resolve().with_name('engine_tags.csv')
SPELL_NAME_SCOPE = 'spell_name'
QUOTE_CHARACTERS = '\"«»“”„'
RUSSIAN_TITLE_QUOTES = re.compile(r'«([^«»\r\n]+)»')
TITLE_QUOTE_PAIRS = {'"': '"', '«': '»', '“': '”', '„': '”'}
# Engine substitutions, printf substitutions, literal escapes and colour controls.
# A percent sign directly after a number is prose ("5% Electric Resistance"),
# not the start of a printf conversion such as "% E".
TOKEN_PATTERN = re.compile(
    r'<[^<>\r\n]+>|%[A-Za-z_][\w]*%|(?<!\d)%(?:\d+\$)?[-+0 #]*\d*(?:\.\d+)?[sdifouxXeEgGc]|'
    r'\\[nrt]|\^[A-Za-z0-9]|[\x00-\x08\x0b\x0c\x0e-\x1f]'
)

LATIN_LOOKALIKES = str.maketrans('aáceoópxyýABCEHKMOPTX', 'аасеоорхууАВСЕНКМОРТХ')
MIXED_WORD = re.compile(r'[^\W\d_]*(?:[А-Яа-яЁё][A-Za-zÀ-ɏ]|[A-Za-zÀ-ɏ][А-Яа-яЁё])[^\W\d_]*')

# BG2EE Player1 token values from the English string table, ordered male/female.
# The corresponding bare tags resolve against an actor at runtime.
PLAYER1_TOKENS = {
    '<PRO_SIRMAAM>': ('sir', "ma'am"),
    '<PRO_GIRLBOY>': ('boy', 'girl'),
    '<PRO_BROTHERSISTER>': ('brother', 'sister'),
    '<PRO_LADYLORD>': ('Lord', 'Lady'),
    '<PRO_MALEFEMALE>': ('male', 'female'),
    '<PRO_HESHE>': ('he', 'she'),
    '<PRO_HISHER>': ('his', 'her'),
    '<PRO_HIMHER>': ('him', 'her'),
    '<PRO_MANWOMAN>': ('man', 'woman'),
    '<PRO_SONDAUGHTER>': ('son', 'daughter'),
    '<PRO_MASTERMISTRESS>': ('master', 'mistress'),
}
PLAYER1_TOKEN_PATTERN = re.compile('|'.join(map(re.escape, PLAYER1_TOKENS)), re.IGNORECASE | re.ASCII)

# Journal entries repeat the quest title as their first line, followed by an empty line.
JOURNAL_HEADING = re.compile(r'^([^\r\n]{1,120})\r?\n\s*\r?\n')
# Field value of the ADD_JOURNAL TITLE strings in the source CSVs.
QUEST_TITLE_FIELD = 'quest title'

# "[Alguine]Very well.": a leading note for translators, which the game does not show.
LEADING_COMMENT = re.compile(r'\s*((?:\[[^\[\]]*\]\s*)+)(?=\S)')


def split_comment(text):
    """Separate a leading [comment] from the text; a string that is only a comment stays text."""
    match = LEADING_COMMENT.match(text)
    return (match[1].strip(), text[match.end():]) if match else ('', text)


def comment_context(*texts):
    """Describe the removed comments for the translator."""
    comments = list(dict.fromkeys(filter(None, (split_comment(text)[0] for text in texts))))
    return 'Mod author comment on this string: ' + ' '.join(comments) if comments else ''


def expand_player1_tokens(text, *, female=False):
    """Expand only known Player1 tags in an English source variant."""
    return PLAYER1_TOKEN_PATTERN.sub(lambda match: PLAYER1_TOKENS[match[0].upper()][female], text)


@lru_cache(maxsize=1)
def engine_tags():
    """Known runtime substitutions by upper-case tag, except the expanded Player1 gender tags."""
    return {f"<{row['Tag']}>": row for row in read_csv(ENGINE_TAGS_FILE, ['Tag', 'Droppable'])[1]}


def describe_engine_tags(*texts):
    """Explain each known tag present in the texts, for the translation request."""
    notes = {}
    for tag in TOKEN_PATTERN.findall('\n'.join(texts)):
        row = engine_tags().get(tag.upper())
        if row:
            values = f"; значения: {row['Russian_Values']}" if row['Russian_Values'] else ''
            advice = f"; {row['Advice']}" if row['Advice'] else ''
            notes[tag] = f"{row['Meaning']}{values}{advice}; " + (
                f"не оставляй: перефразируй без тега или замени на <{row['Replacement']}>" if row['Replacement']
                else 'можно опустить' if row['Droppable'] else 'обязательно сохранить')
    return notes


def _changed_tokens(source, translated):
    """Lost and added tokens; an allowed replacement of a tag counts only as a loss."""
    source, translated = Counter(TOKEN_PATTERN.findall(source)), Counter(TOKEN_PATTERN.findall(translated))
    lost, added = source - translated, translated - source
    for tag, count in lost.items():
        replacement = engine_tags().get(tag.upper(), {}).get('Replacement')
        if replacement:
            added[f'<{replacement}>'] -= count
    return lost, +added


@lru_cache(maxsize=8)
def _spell_name_index(path):
    names = {}
    with path.open(encoding='utf-8-sig', newline='') as handle:
        for row in csv.reader(handle):
            if len(row) > 3 and row[3].strip() == SPELL_NAME_SCOPE:
                english, russian, context = (value.strip() for value in row[:3])
                if english and russian:
                    names.setdefault(english, (russian, context))
    pattern = None
    if names:
        alternatives = '|'.join(re.escape(name) for name in sorted(names, key=len, reverse=True))
        pattern = re.compile(r'(?<!\w)(?:' + alternatives + r')(?!\w)')
    return names, pattern


def match_spell_names(text, mechanics_dict_file=DEFAULT_MECHANICS_DICTIONARY):
    names, pattern = _spell_name_index(Path(mechanics_dict_file))
    return [(m[0], names[m[0]]) for m in pattern.finditer(text)] if pattern else []


def _quote_layouts(source, translated):
    """Leave out item statistics, which may adopt the reference's quotation style."""
    if statistics_section(source) is not None:
        translated_parts = statistics_parts(translated)
        if translated_parts is not None:
            return statistics_parts(source)[0], translated_parts[0]
    return source, translated


def _extra_quotes(source, translated):
    return sum(translated.count(c) - source.count(c) for c in QUOTE_CHARACTERS)


def review_reasons(source, translated, *, female=False, mechanics_dict_file=DEFAULT_MECHANICS_DICTIONARY):
    """Accepted changes in a valid translation that a person should check."""
    source = expand_player1_tokens(source, female=female)
    reasons = [f'dropped or replaced {tag}' for tag in _changed_tokens(source, translated)[0]]
    source, translated = _quote_layouts(source, translated)
    extra = _extra_quotes(source, translated)
    if extra > 0 and extra // 2 > _added_spell_title_quotes(source, translated, mechanics_dict_file):
        reasons.append('added quotation marks')
    elif extra < 0:
        reasons.append('fewer quotation marks')
    return reasons


def _added_spell_title_quotes(source, translated, mechanics_dict_file):
    names, pattern = _spell_name_index(Path(mechanics_dict_file))
    if pattern is None:
        return 0
    matched, existing = Counter(), Counter()
    unquoted = 0
    for match in pattern.finditer(source):
        russian = names[match[0]][0].casefold()
        matched[russian] += 1
        if (match.start() > 0 and match.end() < len(source)
                and TITLE_QUOTE_PAIRS.get(source[match.start() - 1]) == source[match.end()]):
            existing[russian] += 1
        else:
            unquoted += 1
    quoted = Counter(title.casefold() for title in RUSSIAN_TITLE_QUOTES.findall(translated))
    return min(unquoted, sum(((matched & quoted) - existing).values()))


def validate_translation(source, translated, label='translation', *, female=False, allow_legacy=False):
    """Validate new text against its expanded source, or old exports against the original."""
    if not (allow_legacy and isinstance(translated, str) and PLAYER1_TOKEN_PATTERN.search(translated)):
        source = expand_player1_tokens(source, female=female)
    validate_text(source, translated, label)
    if not allow_legacy:
        for tag in TOKEN_PATTERN.findall(translated):
            if engine_tags().get(tag.upper(), {}).get('Replacement'):
                raise ValueError(f'{label}: {tag} has different Russian values across games and must not be kept')


def fix_mixed_alphabet(text, label='translation'):
    """Models sometimes type a Latin letter inside a Russian word ("Кормирa"). Letters that look the
    same become Cyrillic; any other mixed word ("Кулдаharу") is an error, because its spelling is unknown."""
    def fix(match):
        word = match[0].translate(LATIN_LOOKALIKES)
        if MIXED_WORD.search(word):
            raise ValueError(f'{label}: {match[0]!r} mixes Latin and Cyrillic letters')
        return word
    # Engine tokens keep their Latin letters, also next to Russian text ("\\nДа").
    parts = re.split(f'({TOKEN_PATTERN.pattern})', text)
    return ''.join(part if i % 2 else MIXED_WORD.sub(fix, part) for i, part in enumerate(parts))


def _unpaired_quotes(text):
    """Kinds of quotation marks that do not form pairs."""
    bad = {'"'} if text.count('"') % 2 else set()
    if sum(text.count(c) for c in '“”„') % 2:
        bad.add('“')
    depth = 0
    for mark in re.findall('[«»]', text):
        depth += 1 if mark == '«' else -1
        if depth < 0:
            break
    return bad | {'«'} if depth else bad


def validate_text(source, translated, label='translation'):
    if not isinstance(translated, str):
        raise ValueError(f'{label}: expected a string')
    if bool(source.strip()) != bool(translated.strip()):
        raise ValueError(f'{label}: empty/nonempty text does not match the source')
    # Russian often cannot fit an uninflected name, race, gender or time of day.
    lost, added = _changed_tokens(source, translated)
    if added or any(not engine_tags().get(tag.upper(), {}).get('Droppable') for tag in lost):
        raise ValueError(f'{label}: engine placeholders or formatting tokens changed')
    if statistics_section(source) is not None:
        original_parts, translated_parts = statistics_parts(source), statistics_parts(translated)
        if translated_parts is None:
            raise ValueError(f'{label}: item statistics heading is missing')
        if statistics_numbers(original_parts[1]) != statistics_numbers(translated_parts[1]):
            raise ValueError(f'{label}: item statistics numbers, signs, percentages or dice changed')
    # Statistics can adopt reference spacing/quotes. Narrative keeps the
    # existing formatting checks; engine tokens are still checked globally.
    source_layout, translated_layout = _quote_layouts(source, translated)
    for marker in ('\n', '*', '[', ']'):
        a, b = (source_layout, translated_layout) if marker == '\n' else (source, translated)
        if a.count(marker) != b.count(marker):
            raise ValueError(f'{label}: changed number of {marker!r} markers')
    # Each language has its own rules for quotation marks, so only pairs are checked, not their
    # number; review_reasons lists a changed number. A source with unpaired marks proves nothing.
    if _unpaired_quotes(translated_layout) and not _unpaired_quotes(source_layout):
        raise ValueError(f'{label}: unpaired quotation marks')


def parse_reference(value):
    """Return a case-insensitive TRA key; reject paths and ambiguous references."""
    match = re.fullmatch(r'(?:TRA:)?([^:/\\]+\.tra):@(\d+)', value, re.IGNORECASE)
    if not match:
        raise ValueError(f'Invalid TRA reference: {value!r}')
    return match[1].casefold(), int(match[2])


def translation_reference(row):
    """Return the extractor's equivalent-text reference, or the physical TRA reference."""
    return parse_reference(row.get('Translation_Reference') or row['Additional_Info'])


def is_read_only(row):
    return row.get('Read_Only') == '1'


def existing_russian(row, female=False):
    column = 'Existing_Russian_Female' if female else 'Existing_Russian_Male'
    if column not in row:
        raise ValueError(f'Read-only dialogue row lacks {column}')
    return row[column]


def female_source(row, male):
    """Distinguish an explicitly empty original female string from no variant."""
    if row.get('Source_Has_Female') == '1' or row.get('Source_Female_Text'):
        return row['Source_Female_Text']
    return male


def read_csv(path, required):
    with Path(path).open(encoding='utf-8-sig', newline='') as handle:
        reader = csv.reader(handle, strict=True)
        header = next(reader, None)
        if not header or len(set(header)) != len(header) or not set(required) <= set(header):
            raise ValueError(f'{path}: expected columns {required}')
        rows = []
        for row in reader:
            if not row:
                continue
            if len(row) != len(header):
                raise ValueError(f'{path}:{reader.line_num}: expected {len(header)} fields, got {len(row)}')
            rows.append(dict(zip(header, row)))
    return header, rows


def atomic_write(path, write):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = None
    try:
        with tempfile.NamedTemporaryFile(mode='w', encoding='utf-8', newline='',
                                         dir=path.parent, delete=False) as handle:
            temp = Path(handle.name)
            write(handle)
            handle.flush()
            os.fsync(handle.fileno())
        os.replace(temp, path)
    finally:
        if temp is not None and temp.exists():
            temp.unlink()


def write_csv(path, header, rows):
    def write(handle):
        writer = csv.DictWriter(handle, fieldnames=header)
        writer.writeheader()
        writer.writerows(rows)
    atomic_write(path, write)


def strict_json(text):
    def pairs(items):
        result = {}
        for key, value in items:
            if key in result:
                raise ValueError(f'Duplicate JSON key: {key}')
            result[key] = value
        return result
    return json.loads(text, object_pairs_hook=pairs)


def merge_dialogue_rows(rows):
    """Return prompt rows and Line_ID -> 1-based slot, merging shared translations."""
    slot, first, uses = {}, {}, []  # Line_ID -> prompt index; merge key -> index; index-1 -> rows
    for row in rows[1:]:
        key = translation_reference(dict(zip(rows[0], row))) if row[4] else row[1]
        if key not in first:
            first[key] = len(first) + 1
            uses.append([])
        slot[row[1]] = first[key]
        uses[slot[row[1]] - 1].append(row)
    prompt_rows = [rows[0]]
    for i, same in enumerate(uses, 1):
        source_pairs = {(r[3], female_source(dict(zip(rows[0], r)), r[3])) for r in same}
        if len(source_pairs) != 1:
            raise ValueError(f'Conflicting source text for reused TRA string {same[0][5]}')
        speakers, predecessors = [], []
        for row in same:
            if row[0] not in speakers:
                speakers.append(row[0])
            for predecessor in filter(None, row[2].split(';')):
                predecessor = uses[slot[predecessor] - 1][0][1] if predecessor in slot else predecessor
                if predecessor != same[0][1] and predecessor not in predecessors:
                    predecessors.append(predecessor)
        merged = [';'.join(speakers), same[0][1], ';'.join(predecessors)] + same[0][3:]
        if 'Speaker_Gender' in rows[0]:
            column = rows[0].index('Speaker_Gender')
            by_actor = {}
            for row in same:
                names, genders = row[0].split(';'), row[column].split(';')
                if len(names) != len(genders):
                    genders = ['unknown'] * len(names)
                for name, gender in zip(names, genders):
                    if name in by_actor and by_actor[name] != gender:
                        by_actor[name] = 'unknown'
                    else:
                        by_actor[name] = gender
            merged[column] = ';'.join(by_actor.get(name, 'unknown') for speaker in speakers for name in speaker.split(';'))
        for name in ('Source_Context', 'Usage_Context', 'Display_Target', 'Resource', 'Field'):
            if name in rows[0]:
                column = rows[0].index(name)
                merged[column] = ' | '.join(dict.fromkeys(row[column] for row in same if row[column]))
        if 'Addressee' in rows[0]:
            column = rows[0].index('Addressee')
            if len({r[column] for r in same}) > 1:
                merged[column] = ''  # No single listener fact applies to every use.
        prompt_rows.append(merged)
    return prompt_rows, slot
