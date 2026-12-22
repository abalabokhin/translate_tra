"""Spell header selection and translation/export integration without live inference."""

import contextlib
import csv
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

SCRIPTS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(SCRIPTS))
from find_closest_spell import SpellTemplateIndex, spell_header
from tra_format import parse_tra, read_text
from translate_dialogs import DialogTranslator
from translation_common import DIALOGUE_COLUMNS
from update_tra_from_csv import TraUpdater


TOUCH = ('Reference Touch\n(Alteration)\n\nLevel: 1\nRange: Touch\nDuration: 2 rounds\n'
         'Casting Time: 1\nArea of Effect: 1 creature\nSaving Throw: None\n\nReference effect.')
TOUCH_RU = ('Чужое прикосновение\n(Изменение)\n\nУровень: 1\nДистанция: прикосновение\n'
            'Длительность: 2 раунда\nВремя чтения: 1\nЗона действия: одно существо\n'
            'Спасбросок: нет\n\nЧужой эффект.')
RANGED = ('Reference Bolt (Evocation)\n\nLevel: 2\nRange: 30 ft.\nDuration: Instant\n'
          'Casting Time: 2\nArea of Effect: 10-ft. radius\nSaving Throw: 1/2\n\nOther reference effect.')
RANGED_RU = ('Чужой снаряд (Проявление)\n\nУровень: 2\nДистанция: 30 футов\n'
             'Длительность: мгновенная\nВремя чтения: 2\nЗона действия: радиус 10 футов\n'
             'Спасбросок: половина\n\nДругой чужой эффект.')


class SpellTemplateTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.english, self.russian = self.root / 'en.tra', self.root / 'ru.tra'
        self.english.write_text(f'@1=~{TOUCH}~\n@2=~{RANGED}~\n@3=~{TOUCH}~', encoding='utf-8')
        self.russian.write_text(f'@1=~{TOUCH_RU}~\n@2=~{RANGED_RU}~', encoding='utf-8')
        self.source = self.root / 'source'
        self.source.mkdir()
        self.actors, self.dictionary = self.root / 'actors.csv', self.root / 'dict.csv'
        self.actors.write_text('', encoding='utf-8')
        self.dictionary.write_text('', encoding='utf-8')

    def translator(self, **options):
        return DialogTranslator(self.source, self.root / 'target', self.actors, self.dictionary,
                                spell_reference_english=self.english,
                                spell_reference_russian=self.russian, **options)

    def csv_rows(self, male, female=''):
        return [
            DIALOGUE_COLUMNS + ['Source_Female_Text', 'Source_Has_Female', 'Text_Type'],
            ['NARRATOR', '1', '', male, '@1', 'TRA:spells.tra:@1', female,
             '1' if female else '0', 'spell_description'],
        ]

    @staticmethod
    def csv_text(rows):
        stream = io.StringIO()
        csv.writer(stream).writerows(rows)
        return stream.getvalue()

    def test_effect_prose_and_spell_name_are_excluded(self):
        index = SpellTemplateIndex(self.english, self.russian)
        source = RANGED.replace('Reference Bolt', 'Target Spell').replace(
            'Other reference effect.', 'The spell touches its target for 2 rounds.\nRange: Touch')
        result = index.closest(source)
        self.assertEqual(result['reference'], '@2')
        self.assertEqual(result, index.closest(RANGED))
        self.assertTrue(result['english_header'].startswith('(Evocation)\n\nLevel: 2'))
        self.assertTrue(result['russian_header'].startswith('(Проявление)'))
        for template in (result['english_header'], result['russian_header']):
            self.assertNotIn('Reference', template)
            self.assertNotIn('effect.', template)
            self.assertNotIn('Чужой', template)
            self.assertNotIn('чужой эффект', template)

    def test_value_patterns_discriminate_spells_with_the_same_fields(self):
        index = SpellTemplateIndex(self.english, self.russian)
        source = RANGED.replace('30 ft.', '45 feet').replace('10-ft.', '15-foot').replace('1/2', 'Half')
        self.assertEqual(index.closest(source)['reference'], '@2')
        self.assertEqual(index.closest(TOUCH)['reference'], '@1')
        self.assertEqual(index.keyword_inventory()['skipped_unpaired'], [3])

    def test_cone_keyword_matches_across_different_header_phrasing(self):
        cone = RANGED.replace('10-ft. radius', '17-ft. cone with 90-deg. arc')
        self.english.write_text(f'@1=~{RANGED}~\n@2=~{cone}~', encoding='utf-8')
        self.russian.write_text(
            f'@1=~{RANGED_RU}~\n@2=~{RANGED_RU.replace("радиус 10 футов", "17-футовый конус")}~',
            encoding='utf-8')
        source = RANGED.replace('10-ft. radius', 'two 15-ft.-long cones')
        result = SpellTemplateIndex(self.english, self.russian).closest(source)
        self.assertEqual(result['reference'], '@2')
        self.assertIn('area of effect: cone', result['matched_keywords'])
        self.assertNotIn('area of effect: radius', result['matched_keywords'])

    def test_school_keywords_allow_a_match_with_one_shared_school(self):
        composite = RANGED.replace('Evocation', 'Invocation/Evocation')
        self.english.write_text(f'@1=~{RANGED.replace("Evocation", "Necromancy")}~\n@2=~{composite}~',
                                encoding='utf-8')
        russian_composite = RANGED_RU.replace('Проявление', 'Воплощение/Проявление')
        self.russian.write_text(
            f'@1=~{RANGED_RU.replace("Проявление", "Некромантия")}~\n@2=~{russian_composite}~',
            encoding='utf-8')
        index = SpellTemplateIndex(self.english, self.russian)
        result = index.closest(RANGED)
        self.assertEqual(result['reference'], '@2')
        self.assertIn('school: evocation', result['matched_keywords'])
        inventory = index.keyword_inventory()
        self.assertIn({'field': 'school', 'keyword': 'invocation', 'spells': 1},
                      inventory['english_value_keywords'])
        self.assertIn({'english': 'Invocation/Evocation', 'russian': 'Воплощение/Проявление', 'spells': 1},
                      inventory['school_name_pairs'])

    def test_short_spell_messages_and_item_blocks_do_not_load_spell_references(self):
        with patch('translate_dialogs.SpellTemplateIndex', side_effect=AssertionError('must not load')):
            translator = self.translator()
            for text in ('Gained +1 Save vs. Death/Poison',
                         'Item lore\nSTATISTICS:\nRange: Touch\nDuration: 2 rounds\nCasting Time: 1'):
                with self.subTest(text=text):
                    self.assertIsNone(spell_header(text))
                    content = self.csv_text(self.csv_rows(text))
                    line = json.loads(translator._create_translation_prompt(content, 'male', '', ''))['dialogue'][0]
                    self.assertNotIn('spell_header_template', line)
            content = self.csv_text(self.csv_rows(TOUCH))
            line = json.loads(self.translator(spell_templates=False)._create_translation_prompt(
                content, 'male', '', ''))['dialogue'][0]
            self.assertNotIn('spell_header_template', line)

    def test_each_source_variant_gets_its_own_example(self):
        rows = self.csv_rows(TOUCH, RANGED)
        content = self.csv_text(rows)
        translator = self.translator()
        male = json.loads(translator._create_translation_prompt(content, 'male', '', ''))['dialogue'][0]
        female = json.loads(translator._create_translation_prompt(content, 'female', '', ''))['dialogue'][0]
        simultaneous, _ = translator._both_request(content, rows, '', '')
        self.assertEqual(male['spell_header_template']['reference'], '@1')
        self.assertEqual(female['spell_header_template']['reference'], '@2')
        line = json.loads(simultaneous)['dialogue'][0]
        self.assertEqual(line['spell_header_template']['reference'], '@1')
        self.assertEqual(line['spell_header_template_female']['reference'], '@2')
        self.assertEqual(line['english_female'], RANGED)

    def test_spell_prompt_and_tra_export_preserve_target_description(self):
        source = TOUCH.replace('Reference Touch', 'Healing Touch').replace('2 rounds', '4 rounds').replace(
            'Reference effect.', 'It cures the touched target.')
        translated = TOUCH_RU.replace('Чужое прикосновение', 'Целительное прикосновение').replace(
            '2 раунда', '4 раунда').replace('Чужой эффект.', 'Заклинание исцеляет цель при прикосновении.')
        (self.source / 'spell.csv').write_text(self.csv_text(self.csv_rows(source)), encoding='utf-8', newline='')
        tra = self.root / 'tra'
        tra.mkdir()
        (tra / 'spells.tra').write_text(f'@1=~{source}~ [voice]', encoding='utf-8', newline='')
        translator = self.translator(backend='codex')

        def reply(prompt, *args):
            line = json.loads(prompt)['dialogue'][0]
            self.assertEqual(line['english'], source)
            self.assertIn('2 rounds', line['spell_header_template']['english_header'])
            self.assertIn('Keep the target', line['spell_header_instruction'])
            return json.dumps({'translations': {'1': {'male': translated, 'female': translated}}})

        output = self.root / 'output'
        with contextlib.redirect_stdout(io.StringIO()), patch.object(translator, '_call_model', side_effect=reply):
            self.assertTrue(translator.translate_all_dialogs())
            updater = TraUpdater(tra, self.root / 'target', output)
            updater.load_translations_from_csvs()
            updater.update_all_tra_files()
        variant = parse_tra(read_text(output / 'spells.tra'))[1].variants[0]
        self.assertEqual((variant.text, variant.sound), (translated, '[voice]'))

    def test_keyword_cli_reports_observed_bilingual_fields(self):
        command = [sys.executable, '-B', str(SCRIPTS / 'find_closest_spell.py'), '--list-keywords',
                   '--reference-english', str(self.english), '--reference-russian', str(self.russian)]
        result = subprocess.run(command, capture_output=True, text=True, check=True)
        inventory = json.loads(result.stdout)
        self.assertEqual(inventory['paired_spells'], 2)
        self.assertIn('Saving Throw', {row['keyword'] for row in inventory['english']})
        self.assertIn('Зона действия', {row['keyword'] for row in inventory['russian']})
        self.assertIn('half', {row['pattern'] for row in inventory['english_value_patterns']})


if __name__ == '__main__':
    unittest.main()
