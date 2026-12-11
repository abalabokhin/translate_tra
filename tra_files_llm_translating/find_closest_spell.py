#!/usr/bin/env python3
"""Select paired spell headers as translation examples using only structured fields."""
import argparse
from collections import Counter
import csv
from dataclasses import dataclass
from functools import lru_cache
import json
import math
from pathlib import Path
import re

from find_closest_item import DEFAULT_ENGLISH, DEFAULT_RUSSIAN, source_items, statistics_section
from tra_format import parse_tra, read_text


SPELL_INSTRUCTION = (
    'Use the paired English/Russian spell header only as a template for translating the '
    'target header’s field names, terminology and format. Keep the target spell’s name, '
    'school, fields, mechanics, numbers, units and line breaks. Include all target fields, '
    'including ones absent from the example. Translate the complete target text including '
    'its effect description. The example supplies terminology, never additional spell rules.'
)
ENGLISH_FIELDS = {
    'school': 'school', 'level': 'level', 'sphere': 'sphere', 'range': 'range',
    'duration': 'duration', 'casting time': 'casting time',
    'area of effect': 'area of effect', 'saving throw': 'saving throw',
    'components': 'components',
}
RUSSIAN_FIELDS = {
    'школа': 'school', 'уровень': 'level', 'сфера': 'sphere',
    'дистанция': 'range', 'дальность': 'range',
    'длительность': 'duration', 'продолжительность': 'duration',
    'время чтения': 'casting time', 'время сотворения': 'casting time',
    'зона действия': 'area of effect', 'область действия': 'area of effect',
    'спасбросок': 'saving throw', 'спасительный бросок': 'saving throw',
    'компоненты': 'components',
}
CORE_FIELDS = {'range', 'duration', 'casting time', 'area of effect', 'saving throw'}
SCHOOL_SUFFIX = re.compile(r'\(([^()\r\n]+)\)$')
NUMBER = re.compile(r'\d+(?:[.,]\d+)?')
VARIANTS = {
    'ft': 'foot', 'feet': 'foot', 'rounds': 'round', 'turns': 'turn',
    'hours': 'hour', 'days': 'day', 'creatures': 'creature', 'targets': 'target',
    'deg': 'degree', 'degrees': 'degree', 'minutes': 'minute', 'seconds': 'second',
    'levels': 'level', 'members': 'member', 'enemies': 'enemy',
    'cones': 'cone', 'cubes': 'cube', 'spheres': 'sphere', 'radii': 'radius',
    'arcs': 'arc', 'jets': 'jet', 'clouds': 'cloud',
}
VALUE_VARIANT = re.compile(r'\b(?:' + '|'.join(VARIANTS) + r')\b\.?')
SAVE_VARIANTS = {'neg': 'negates', 'negate': 'negates', '1/2': 'half', '½': 'half'}
WORD = re.compile(r'[a-z]{2,}')
GLUE_WORDS = {'after', 'and', 'any', 'by', 'from', 'in', 'nd', 'of', 'or', 'per',
              'rd', 'st', 'th', 'the', 'to', 'up', 'with', 'within'}


@dataclass(frozen=True)
class SpellHeader:
    text: str
    values: dict[str, str]
    labels: dict[str, str]


def spell_header(text, *, russian=False):
    """Read a leading spell field block and an optional parenthesized school."""
    fields = RUSSIAN_FIELDS if russian else ENGLISH_FIELDS
    lines = text.strip().splitlines()
    prefix = []
    values, labels = {}, {}
    start = end = None
    for index, line in enumerate(lines):
        stripped = line.strip()
        if not stripped:
            continue
        label, separator, value = stripped.partition(':')
        key = fields.get(' '.join(label.casefold().split()))
        if separator and key and value.strip() and key not in values:
            if start is None:
                start = index
            end = index + 1
            labels[key], values[key] = label.strip(), value.strip()
        elif start is not None:
            break
        else:
            prefix.append((index, stripped))
            if len(prefix) > 2 or statistics_section(line, russian=russian) is not None:
                return None
    if len(CORE_FIELDS & values.keys()) < 3 or not {'casting time', 'saving throw'} & values.keys():
        return None
    block = '\n'.join(lines[start:end])
    if prefix and 'school' not in values and (school := SCHOOL_SUFFIX.search(prefix[-1][1])):
        values['school'] = school[1].strip()
        labels['school'] = 'Школа' if russian else 'School'
        block = '\n'.join([school[0], *lines[prefix[-1][0] + 1:start], block])
    return SpellHeader(block, values, labels)


def normalized_values(values):
    normalized = {}
    for field, value in values.items():
        value = ' '.join(value.casefold().split())
        value = VALUE_VARIANT.sub(lambda match: VARIANTS[match[0].rstrip('.')], value)
        value = value.rstrip('.')
        normalized[field] = SAVE_VARIANTS.get(value, value) if field == 'saving throw' else value
    return normalized


def value_patterns(values):
    # Keep zero range distinct from numeric distances such as 30 ft.
    return {
        (field, value if field == 'range' and value == '0' else NUMBER.sub('#', value))
        for field, value in values.items()
    }


def value_keywords(values):
    """Keep names of individual schools and words such as cone, radius and touch."""
    keywords = set()
    for field, value in values.items():
        if field == 'school':
            terms = {name.strip() for name in re.split(r'[,/]', value) if name.strip()}
        else:
            terms = set(WORD.findall(value)) - GLUE_WORDS
        keywords.update((field, term) for term in terms)
    return keywords


def header_features(values):
    return value_patterns(values) | value_keywords(values)


@dataclass(frozen=True)
class SpellTemplate:
    reference: int
    english: SpellHeader
    russian: SpellHeader
    values: dict[str, str]
    features: frozenset[tuple[str, str]]


class SpellTemplateIndex:
    def __init__(self, english=DEFAULT_ENGLISH, russian=DEFAULT_RUSSIAN):
        en = parse_tra(read_text(english), allow_references=True)
        ru = parse_tra(read_text(russian), allow_references=True)
        self.templates = []
        self.frequencies = Counter()
        self.skipped = []
        for number, entry in sorted(en.items()):
            source = spell_header(entry.variants[0].text) if entry.variants else None
            if source is None:
                continue
            translated = ru.get(number)
            target = (spell_header(translated.variants[0].text, russian=True)
                      if translated and translated.variants else None)
            if target is None:
                self.skipped.append(number)
                continue
            values = normalized_values(source.values)
            features = frozenset(header_features(values))
            self.frequencies.update(features)
            self.templates.append(SpellTemplate(number, source, target, values, features))
        if not self.templates:
            raise ValueError('Spell references contain no paired English/Russian spell headers')

    def keyword_inventory(self):
        def labels(language):
            counts = Counter(
                (field, label) for item in self.templates
                for field, label in getattr(item, language).labels.items())
            return [{'field': field, 'keyword': label, 'spells': count}
                    for (field, label), count in sorted(counts.items())]

        def values(extract, column):
            counts = Counter(feature for item in self.templates for feature in extract(item.values))
            return [{'field': field, column: value, 'spells': count}
                    for (field, value), count in sorted(counts.items())]

        school_pairs = Counter(
            (item.english.values['school'], item.russian.values['school'])
            for item in self.templates if 'school' in item.english.values and 'school' in item.russian.values)
        return {
            'paired_spells': len(self.templates),
            'skipped_unpaired': self.skipped,
            'english': labels('english'),
            'russian': labels('russian'),
            'english_value_keywords': values(value_keywords, 'keyword'),
            'english_value_patterns': values(value_patterns, 'pattern'),
            'school_name_pairs': [{'english': english, 'russian': russian, 'spells': count}
                                  for (english, russian), count in sorted(school_pairs.items())],
        }

    def closest(self, text):
        header = spell_header(text)
        return self._closest_header(header.text) if header else None

    @lru_cache(maxsize=2048)
    def _closest_header(self, text):
        values = normalized_values(spell_header(text).values)
        features = header_features(values)
        count = len(self.templates)

        def weight(feature):
            return 1 + math.log((count + 1) / (self.frequencies[feature] + 1))

        source_weight = sum(map(weight, sorted(features)))

        def rank(item):
            overlap = sum(map(weight, sorted(features & item.features)))
            total = 4 * source_weight + sum(map(weight, sorted(item.features)))
            exact_values = sum(item.values.get(field) == value for field, value in values.items())
            field_difference = len(values.keys() ^ item.values.keys())
            return 5 * overlap / total, exact_values, -field_difference, -len(item.english.text), -item.reference

        selected = max(self.templates, key=rank)
        keywords, reference_keywords = value_keywords(values), value_keywords(selected.values)
        return {
            'reference': f'@{selected.reference}',
            'score': round(rank(selected)[0], 6),
            'matched_fields': sorted(values.keys() & selected.values.keys()),
            'unmatched_fields': sorted(values.keys() - selected.values.keys()),
            'matched_keywords': [f'{field}: {keyword}' for field, keyword in sorted(keywords & reference_keywords)],
            'unmatched_keywords': [f'{field}: {keyword}' for field, keyword in sorted(keywords - reference_keywords)],
            'english_header': selected.english.text,
            'russian_header': selected.russian.text,
        }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', nargs='?', help='Target .tra, .csv or spell description text file')
    parser.add_argument('--tra-ref', type=int, help='Select one source TRA entry by number')
    parser.add_argument('--reference-english', default=DEFAULT_ENGLISH, type=Path)
    parser.add_argument('--reference-russian', default=DEFAULT_RUSSIAN, type=Path)
    parser.add_argument('--list-keywords', action='store_true', help='List observed spell header keywords and patterns')
    parser.add_argument('--output', type=Path, help='Write JSON to this file instead of stdout')
    args = parser.parse_args(argv)
    if not args.list_keywords and not args.source:
        parser.error('provide a source file or --list-keywords')
    if args.tra_ref is not None and (not args.source or Path(args.source).suffix.casefold() != '.tra'):
        parser.error('--tra-ref requires a source .tra file')
    try:
        index = SpellTemplateIndex(args.reference_english, args.reference_russian)
        result = index.keyword_inventory() if args.list_keywords else [
            {'source': identifier, **match}
            for identifier, text in source_items(args.source, args.tra_ref)
            if (match := index.closest(text)) is not None]
        output = json.dumps(result, ensure_ascii=False, indent=2) + '\n'
        if args.output:
            args.output.write_text(output, encoding='utf-8')
        else:
            print(output, end='')
    except (ValueError, OSError, csv.Error) as exc:
        parser.exit(1, f'Error: {exc}\n')


if __name__ == '__main__':
    main()
