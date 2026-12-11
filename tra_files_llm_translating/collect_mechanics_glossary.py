#!/usr/bin/env python3
"""Collect review candidates from paired BG1EE and Siege of Dragonspear TRA text."""

import argparse
import csv
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path
import re

from find_closest_item import DEFAULT_ENGLISH, DEFAULT_RUSSIAN, LABEL, statistics_numbers, statistics_section
from find_closest_spell import spell_header
from tra_format import parse_tra, read_text
from translation_common import write_csv


SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_SOD = SCRIPT_DIR.parent.parent / 'sod_rus'
DEFAULT_OUTPUT = SCRIPT_DIR / 'reference' / 'mechanics_glossary_review.csv'

# These patterns locate terms in the sources. A Russian candidate still needs
# attestation in the paired Russian text.
DAMAGE_TYPES = (
    ('Acid', r'acid', r'кислотн\w*', r'кислот\w*'),
    ('Cold', r'cold', r'холодн\w*', r'холод\w*'),
    ('Crushing', r'crushing|bludgeoning', r'дробящ\w*', ''),
    ('Electrical', r'electric(?:al)?|lightning', r'электрическ\w*', r'электричеств\w*|молни\w*'),
    ('Fire', r'fire', r'огненн\w*', r'огн\w*|пламен\w*'),
    ('Magic', r'magic(?:al)?', r'магическ\w*', r'маги(?:ей|и)'),
    ('Missile', r'missiles?|projectiles?', r'метательн\w*|стрелков\w*',
     r'снаряд\w*|метательн\w*\s+(?:атак\w*|оружи\w*)'),
    ('Piercing', r'piercing', r'колющ\w*', ''),
    ('Poison', r'poison', r'ядовит\w*', r'яд\w*'),
    ('Slashing', r'slashing', r'рубящ\w*|режущ\w*', ''),
    ('Sonic', r'sonic', r'звуков\w*', r'звук\w*'),
    ('Physical', r'physical', r'физическ\w*', ''),
)
DAMAGE_ADJECTIVES = {
    'кислотн': 'кислотный', 'холодн': 'холодный', 'дробящ': 'дробящий',
    'электрическ': 'электрический', 'огненн': 'огненный', 'магическ': 'магический',
    'метательн': 'метательный', 'стрелков': 'стрелковый', 'колющ': 'колющий',
    'ядовит': 'ядовитый', 'рубящ': 'рубящий', 'режущ': 'режущий',
    'звуков': 'звуковой', 'физическ': 'физический',
}
SAVE_TYPES = (
    ('Breath', r'breath(?: weapon)?s?', r'дыхани\w*'),
    ('Death/Poison', r'death\s*(?:/|or)\s*poison', r'смерти\s*(?:/|или|и)\s*яд\w*'),
    ('Death', r'death(?!\s*(?:/|or\s+poison))', r'смерти(?!\s*(?:/|или\s+яд))'),
    ('Petrification/Polymorph', r'petrification\s*/\s*polymorph', r'окаменени\w*\s*/\s*превращени\w*'),
    ('Petrification', r'petrification(?!\s*/)', r'окаменени\w*(?!\s*/)'),
    ('Polymorph', r'polymorph(?:ation)?', r'превращени\w*|полиморф\w*'),
    ('Poison', r'poison', r'яд\w*'),
    ('Spell', r'spells?', r'заклинани\w*'),
    ('Wand', r'wands?', r'жезл\w*|палоч\w*'),
)
MECHANICS_PATTERNS = (
    ('Armor Class', r'armor class', r'класс\w*\s+защиты'),
    ('THAC0', r'thac0', r'THAC0|ТАС0'),
    ('Strength', r'strength', r'сил(?:а|у|е|ы|ой)'),
    ('Dexterity', r'dexterity', r'ловкост\w*'),
    ('Constitution', r'constitution', r'телосложени\w*|выносливост\w*'),
    ('Intelligence', r'intelligence', r'интеллект\w*'),
    ('Wisdom', r'wisdom', r'мудрост\w*'),
    ('Charisma', r'charisma', r'харизм\w*'),
    ('Hit Points', r'hit points?', r'(?:очк\w*|пункт\w*)\s+здоровья'),
    ('Maximum Hit Points', r'maximum hit points?', r'максимум\w*\s+(?:(?:оч(?:к|ек)\w*|пункт\w*)\s+)?здоровья|максимальн\w*\s+(?:запас\w*|количеств\w*|оч(?:к|ек)\w*|пункт\w*)\s+здоровья'),
    ('Attack Roll', r'attack rolls?', r'брос(?:ок|к\w*)\s+атаки'),
    ('Damage Roll', r'damage rolls?', r'брос(?:ок|к\w*)\s+урона'),
    ('Attacks per Round', r'attacks? per round', r'атак\w*\s+(?:за|в)\s+раунд'),
    ('Critical Hit', r'critical hits?', r'критическ\w*\s+(?:удар\w*|попадани\w*)'),
    ('Critical Miss', r'critical miss(?:es)?', r'критическ\w*\s+промах\w*'),
    ('Spellcasting Failure', r'(?:spellcasting|casting|spell) failure', r'(?:провал\w*|неудач\w*)\s+(?:чтения|сотворения)\s+заклинани\w*'),
    ('Magic Resistance', r'magic resistance', r'сопротивлени\w*\s+магии'),
    ('Spell Level', r'spell levels?|level of (?:the )?spell', r'уров(?:ень|н\w*)\s+заклинани\w*'),
    ('Caster Level', r'caster(?:\'s)? levels?|level of (?:the )?caster', r'уров(?:ень|н\w*)\s+заклинателя'),
    ('Movement Rate', r'movement (?:rates?|speed)', r'скорост\w*\s+(?:передвижени\w*|движени\w*)'),
    ('Saving Throw', r'saving throws?', r'спасброс(?:ок|к\w*)'),
    ('Half Damage', r'half damage|damage (?:is )?halved', r'половин\w*\s+урона|урон\w*\s+вдвое'),
    ('Pick Pockets', r'pick pockets?|pickpocketing', r'карманн\w*\s+краж\w*'),
    ('Open Locks', r'open locks?|lockpicking', r'взлом\w*\s+замков'),
    ('Find Traps', r'(?:find|detect) traps?', r'(?:поиск\w*|обнаружени\w*)\s+ловушек'),
    ('Set Traps', r'set traps?', r'установк\w*\s+ловушек'),
    ('Move Silently', r'move silently', r'тих\w*\s+движени\w*|бесшумн\w*\s+передвижени\w*'),
    ('Hide in Shadows', r'hide in shadows', r'скры(?:ться|ваться)\s+в\s+тен\w*'),
    ('Detect Illusion', r'detect illusions?', r'обнаружени\w*\s+иллюзи\w*'),
    ('Cone', r'cones?', r'конус\w*'),
    ('Cube', r'cubes?', r'куб\w*'),
    ('Radius', r'radi(?:us|i)', r'радиус\w*'),
    ('Creature', r'creatures?', r'существ\w*'),
    ('Caster', r'casters?', r'заклинател\w*'),
    ('Line of Sight', r'line of sight|visual range', r'(?:поле|поля|в поле|предел\w*)\s+зрения|лини\w*\s+видимости'),
    ('Per Level', r'per level|(?<=/)level', r'(?:за|на)\s+(?:каждый\s+)?уровень|(?<=/)уровень'),
    ('Once per Day', r'once per day|1/day', r'(?:один\s+)?раз\s+в\s+день|ежедневно'),
    ('Round', r'rounds?', r'раунд\w*'),
    ('Turn', r'turns?', r'ход\w*'),
    ('Anti-magic', r'anti[- ]?magic', r'антимаги\w*'),
    ('Blindness', r'blindness|blinded', r'слепот\w*|ослеплени\w*'),
    ('Confusion', r'confusion|confused', r'смятени\w*|замешательств\w*'),
    ('Charm', r'charmed|charm(?:ed)? effects?', r'очаровани\w*|очарован\w*'),
    ('Deafness', r'deafness|deafened', r'глухот\w*|оглуш[её]нн\w*'),
    ('Fear', r'fear effects?|magical fear', r'страх\w*|ужас\w*'),
    ('Haste', r'haste|hasted', r'ускорени\w*|ускорен\w*'),
    ('Invisibility', r'invisibility', r'невидимост\w*'),
    ('Paralysis', r'paralysis|paraly[sz]ed', r'паралич\w*|парализован\w*'),
    ('Petrification', r'petrification|petrified', r'окаменени\w*|окамен[её]л\w*'),
    ('Silence', r'silenced|silence effects?', r'безмолви\w*|молчани\w*'),
    ('Slow', r'slowed|slow effects?', r'замедлени\w*|замедлен\w*'),
    ('Stun', r'stuns?|stunning|stunned', r'оглушени\w*|оглуш[её]н\w*'),
    ('Dispel Magic', r'dispel magic|dispels magic', r'рассеивани\w*\s+маги\w*|развеять\s+магию'),
    ('Spell Immunity', r'spell immunity|immun(?:e|ity) to spells?', r'иммунитет\w*\s+к\s+заклинани\w*|невосприимчивост\w*\s+к\s+заклинани\w*'),
    ('Level Drain', r'level drain|drain(?:s|ed|ing)? levels?', r'истощени\w*\s+уровн\w*|поглощени\w*\s+уровн\w*'),
)
VALUE_FIELDS = {'school', 'sphere', 'range', 'duration', 'casting time', 'area of effect', 'saving throw'}
ITEM_VALUE_FIELDS = {'damage type', 'launcher', 'proficiency type', 'type', 'weapon type'}
ITEM_DAMAGE_TYPE = re.compile(r'\(([^()]+)\)\s*[.;]?\s*$')
NUMBER = re.compile(r'\d')


def words(pattern):
    return re.compile(r'(?<!\w)(?:' + pattern + r')(?!\w)', re.I)


def phrase_rules():
    patterns = list(MECHANICS_PATTERNS)
    for name, english, adjective, effect in DAMAGE_TYPES:
        english = '(?:' + english + ')'
        damage = rf'(?:{adjective})\s+урон\w*'
        if effect:
            damage += rf'|урон\w*\s+(?:от\s+)?(?:{effect})'
        patterns.append((name + ' Damage', english + r' damage', damage))
        if name == 'Magic':
            resistance = english + r' damage resistance|resistance to ' + english + r' damage'
        else:
            resistance = english + r'(?: damage)? resistance|resistance to ' + english + r'(?: damage)?'
        russian = rf'сопротив(?:лени|ляемост)\w*\s+(?:к\s+)?(?:{damage})'
        if effect and name != 'Magic':
            russian += rf'|сопротив(?:лени|ляемост)\w*\s+(?:к\s+)?(?:{effect})'
        label = name + (' Resistance' if name in {'Acid', 'Cold', 'Electrical', 'Fire', 'Poison'}
                        else ' Damage Resistance')
        patterns.append((label, resistance, russian))
    for name, english, russian in SAVE_TYPES:
        patterns.append((f'Save vs. {name}', rf'(?:saves?|saving throws?)\s+(?:vs\.?|against)\s+(?:{english})',
                         rf'спасброс(?:ок|к\w*)\s+(?:против|от)\s+(?:{russian})'))
    return [(term, words(english), words(russian)) for term, english, russian in patterns]


def item_fields(section):
    fields = []
    for line in section.splitlines()[1:]:
        match = LABEL.match(line.lstrip(' \t\ufffd'))
        if match:
            label = ' '.join(match[1].split())
            if label.casefold() not in {'statistics', 'параметры'}:
                value = match.string[match.end():].strip().rstrip('.;')
                numbers = tuple(sorted(statistics_numbers(value).items()))
                fields.append((label, value, numbers))
    return fields


def item_label_matches(source, target):
    """Align compatible field sequences or uniquely numbered fields within one entry."""
    source_numbers = [numbers for _, _, numbers in source]
    target_numbers = [numbers for _, _, numbers in target]
    if source_numbers == target_numbers:
        return dict(enumerate(target))
    source_counts, target_counts = Counter(source_numbers), Counter(target_numbers)
    targets = {row[2]: row for row in target if row[2] and target_counts[row[2]] == 1}
    return {i: targets[numbers] for i, numbers in enumerate(source_numbers)
            if source_counts[numbers] == 1 and numbers in targets}


def snippet(text, start=0, end=0):
    return ' '.join(text[max(0, start - 45):max(end + 60, 120)].split())


@dataclass
class Candidate:
    english: str
    sources: set[tuple[str, int]] = field(default_factory=set)
    sections: set[str] = field(default_factory=set)
    translations: dict[str, set[tuple[str, int]]] = field(default_factory=lambda: defaultdict(set))
    structured: dict[str, set[tuple[str, int]]] = field(default_factory=lambda: defaultdict(set))
    examples: dict[str, tuple[bool, str]] = field(default_factory=dict)


def suggested_form(key, observed):
    """Normalize attested damage noun phrases and preserve their raw forms separately."""
    if key.endswith(' damage'):
        match = re.fullmatch(r'(\w+)\s+урон(?:а|у|ом|е)?', observed)
        if match:
            for stem, adjective in DAMAGE_ADJECTIVES.items():
                if match[1].startswith(stem):
                    return f'{adjective} урон'
        return re.sub(r'^урон(?:а|у|ом|е)?\b', 'урон', observed)
    return 'THAC0' if observed == 'thac0' else observed


class Collector:
    def __init__(self):
        self.rules = phrase_rules()
        self.russian_rules = {term.casefold(): russian for term, _, russian in self.rules}
        self.candidates: dict[str, Candidate] = {}

    def add(self, english, russian, source, section, example='', *, structured=False):
        key = ' '.join(english.casefold().split()).rstrip('.')
        term = self.candidates.setdefault(key, Candidate(english))
        term.sources.add(source)
        term.sections.add(section)
        if structured and (pattern := self.russian_rules.get(key)) and not pattern.search(russian):
            russian = ''
        if source[0] not in term.examples or russian and not term.examples[source[0]][0]:
            term.examples[source[0]] = bool(russian), f'{source[0]}:@{source[1]} {example}'.rstrip()
        if russian:
            russian = ' '.join(russian.casefold().split()).strip(' .;:')
            if russian:
                term.translations[russian].add(source)
                if structured:
                    term.structured[russian].add(source)

    def phrases(self, english, russian, source, section):
        for term, en_pattern, ru_pattern in self.rules:
            en_match = en_pattern.search(english)
            if en_match is None:
                continue
            ru_matches = {match.group(): match.span() for match in ru_pattern.finditer(russian)}
            for match, span in sorted(ru_matches.items()) or [('', (0, 0))]:
                sample = snippet(english, *en_match.span()) + ' → ' + snippet(russian, *span)
                self.add(term, match, source, section, sample)

    def item(self, english, russian, source):
        source_fields, target_fields = item_fields(english), item_fields(russian)
        matches = item_label_matches(source_fields, target_fields)
        for index, (label, value, _) in enumerate(source_fields):
            translated, translated_value, _ = matches.get(index, ('', '', ()))
            self.add(label, translated, source, 'item statistics',
                     f'{label} → {translated}' if translated else label, structured=True)
            key = label.casefold().split(' (', 1)[0]
            if key == 'damage':
                en_type = ITEM_DAMAGE_TYPE.search(value)
                ru_type = ITEM_DAMAGE_TYPE.search(translated_value)
                value = en_type[1] if en_type else ''
                translated_value = ru_type[1] if ru_type else ''
                key = 'damage type'
            if key in ITEM_VALUE_FIELDS and value and not NUMBER.search(value):
                self.add(value, translated_value, source, f'item {key}',
                         f'{label}: {value} → {translated}: {translated_value}', structured=True)
        self.phrases(english, russian, source, 'item statistics')

    def spell(self, english, russian, header, translated_header, source):
        for key, label in header.labels.items():
            translated = translated_header.labels.get(key, '') if translated_header else ''
            self.add(label, translated, source, 'spell header', f'{label} → {translated}', structured=True)
        for key in sorted(VALUE_FIELDS & header.values.keys()):
            value = header.values[key]
            if NUMBER.search(value):
                continue
            translated = translated_header.values.get(key, '') if translated_header else ''
            self.add(value, translated, source, f'spell {key}', f'{value} → {translated}', structured=True)
        self.phrases(english, russian, source, 'spell description')

    def scan(self, label, english_path, russian_path):
        en = read_entries(english_path)
        ru = read_entries(russian_path)
        counts = Counter()
        for number, english in en.items():
            russian = ru.get(number, '')
            source = label, number
            if statistics := statistics_section(english):
                translated = statistics_section(russian, russian=True)
                counts['item descriptions'] += 1
                counts['paired item statistics'] += translated is not None
                self.item(statistics, translated or '', source)
            elif header := spell_header(english):
                translated_header = spell_header(russian, russian=True)
                counts['spell descriptions'] += 1
                counts['paired spell headers'] += translated_header is not None
                self.spell(english, russian, header, translated_header, source)
        return counts

    def rows(self):
        # The longest expressions remain distinct from their component terms.
        for key, term in sorted(self.candidates.items(),
                                key=lambda entry: (-len(entry[0].split()), -len(entry[1].sources), entry[0])):
            forms = sorted(term.translations, key=lambda text: (
                -len(term.structured[text]), -len(term.translations[text]), text))
            evidence, structured = defaultdict(set), defaultdict(set)
            for form in forms:
                suggested = suggested_form(key, form)
                evidence[suggested].update(term.translations[form])
                structured[suggested].update(term.structured[form])
            scores = {text: (len(structured[text]), len(references)) for text, references in evidence.items()}
            best = max(scores.values(), default=None)
            leaders = [text for text, score in scores.items() if score == best]
            preferred = leaders[0] if len(leaders) == 1 else ''
            yield {
                'English': term.english, 'Russian': preferred,
                'Status': ('Multiple forms' if len(forms) > 1 else 'Observed') if preferred else
                          ('Ambiguous' if forms else 'Needs translation'),
                'Context': '; '.join(sorted(term.sections)),
                'BG1EE': sum(name == 'BG1EE' for name, _ in term.sources),
                'SoD': sum(name == 'SoD' for name, _ in term.sources),
                'Observed forms': ' | '.join(f'{text} ({len(term.translations[text])})' for text in forms),
                'References': ' '.join(f'{name}:@{number}' for name, number in sorted(term.sources)),
                'Examples': ' | '.join(term.examples[name][1] for name in sorted(term.examples)),
            }


def read_entries(path):
    entries = parse_tra(read_text(path), allow_references=True, duplicate_policy='last')
    return {number: entry.variants[0].text for number, entry in entries.items() if entry.variants}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bg1-english', type=Path, default=DEFAULT_ENGLISH)
    parser.add_argument('--bg1-russian', type=Path, default=DEFAULT_RUSSIAN)
    parser.add_argument('--sod-dir', type=Path, default=DEFAULT_SOD, help='Path to the sod_rus checkout')
    parser.add_argument('--bg1-only', action='store_true', help='Run without a local SoD checkout')
    parser.add_argument('--output', type=Path, default=DEFAULT_OUTPUT, help='Write a review CSV')
    args = parser.parse_args(argv)
    if args.output.resolve() in {(SCRIPT_DIR / name).resolve() for name in ('mechanics_dict.csv', 'dict.csv')}:
        parser.error('choose a review output separate from the active dictionaries')

    collector = Collector()
    try:
        pairs = [('BG1EE', args.bg1_english, args.bg1_russian)]
        if not args.bg1_only:
            sod = args.sod_dir / 'sodrus' / 'tra'
            pairs.append(('SoD', sod / 'sod-english.tra', sod / 'sod-russian.tra'))
        for label, english, russian in pairs:
            counts = collector.scan(label, english, russian)
            print(f'{label}: {", ".join(f"{value} {key}" for key, value in counts.items())}')
        rows = list(collector.rows())
        columns = ('English', 'Russian', 'Status', 'Context', 'BG1EE', 'SoD',
                   'Observed forms', 'References', 'Examples')
        write_csv(args.output, columns, rows)
        print(f'Wrote {len(rows)} candidates to {args.output}')
    except (csv.Error, OSError, ValueError) as exc:
        parser.exit(1, f'Error: {exc}\n')


if __name__ == '__main__':
    main()
