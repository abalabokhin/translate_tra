"""Synthetic regressions: no model downloads or running Ollama required."""

import contextlib
import csv
import io
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

SCRIPTS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(SCRIPTS))

from translate_dialogs import DialogTranslator, TRANSLATION_RULES
from translation_common import (DIALOGUE_COLUMNS, TRANSLATION_COLUMNS, describe_engine_tags, read_csv,
                                review_reasons, validate_text, validate_translation, write_csv)
from tra_format import parse_tra, replace_entry
from update_tra_from_csv import TraUpdater


class PipelineTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.source = self.root / 'english'
        self.target = self.root / 'russian'
        self.tra = self.root / 'tra'
        self.output = self.root / 'output'
        for path in (self.source, self.target, self.tra):
            path.mkdir()
        self.actors = self.root / 'actors.csv'
        self.actors.write_text('NPC,FEMALE\n', encoding='utf-8')
        self.dictionary = self.root / 'dict.csv'
        self.dictionary.write_text('Icewind Dale,Долина Ледяного Ветра\nIcewind,Айсвинд\n', encoding='utf-8')
        self.quiet = contextlib.redirect_stdout(io.StringIO())
        self.quiet.__enter__()
        self.addCleanup(self.quiet.__exit__, None, None, None)


    def dialogue(self, rows=None, name='dialogue.csv'):
        if rows is None:
            rows = [['NPC', '1', '', 'You returned, <PLAYER1>!', '@1', 'TRA:TEST.tra:@1'],
                    ['Player1', '2', '1', 'I said "hello", then left.\nAnother line.', '@2', 'TRA:TEST.tra:@2']]
        data = [dict(zip(DIALOGUE_COLUMNS, row)) for row in rows]
        path = self.source / name
        write_csv(path, DIALOGUE_COLUMNS, data)
        return path


    def test_npc_only_also_gets_both_genders(self):
        self.dialogue([['NPC', '1', '', 'You returned!', '@1', 'TRA:test.tra:@1']])
        translator = self.translator(test_mode=True)
        self.assertTrue(translator.translate_all_dialogs())
        _, result = read_csv(self.target / 'dialogue.csv', TRANSLATION_COLUMNS)
        self.assertEqual(len(result), 1)

    def test_player1_token_expansion_round_trip_with_actor_tokens_and_female_source(self):
        header = DIALOGUE_COLUMNS + ['Source_Female_Text', 'Source_Has_Female']
        male_source = 'Tell this <PRO_MALEFEMALE> about <PRO_HISHER> swords<pro_manwoman>, <MALEFEMALE>.'
        female_source = 'Tell your <PRO_SONDAUGHTER> about <PRO_HISHER> sword, <MALEFEMALE>.'
        tagged_male = 'Tell this male about his swordsman, <MALEFEMALE>.'
        tagged_female = 'Tell your daughter about her sword, <MALEFEMALE>.'
        male = 'Расскажи этому самцу о его мечнике, <MALEFEMALE>.'
        female = 'Расскажи дочери о её мече, <MALEFEMALE>.'
        english = [
            ['NPC', '1', '', male_source, '@1', 'TRA:test.tra:@1', female_source, '1'],
            ['NPC', '2', '', 'Yes, <PRO_SIRMAAM>. <PRO_CUSTOM>', '@2', 'TRA:test.tra:@2', '', '1'],
        ]
        write_csv(self.source / 'dialogue.csv', header, [dict(zip(header, row)) for row in english])
        (self.tra / 'test.tra').write_text(
            f'@1 = ~{male_source}~ [M] ~{female_source}~ [F]\n'
            '@2 = ~Yes, <PRO_SIRMAAM>. <PRO_CUSTOM>~ ~~\n', encoding='utf-8')
        for method in ('both', 'two-pass'):
            translator = self.translator(method=method)

            def reply(prompt, schema):
                dialogue = json.loads(prompt)['dialogue']
                if method == 'both':
                    self.assertEqual(dialogue[0]['english'], tagged_male)
                    self.assertEqual(dialogue[0]['english_female'], tagged_female)
                    self.assertEqual(dialogue[1]['english'], 'Yes, sir. <PRO_CUSTOM>')
                    self.assertEqual(dialogue[1]['english_female'], '')
                    return json.dumps({'translations': {
                        '1': {'male': male, 'female': female},
                        '2': {'male': 'Да, господин. <PRO_CUSTOM>', 'female': ''}}})
                if 'male_translation' in dialogue[0]:
                    self.assertEqual([line['english'] for line in dialogue], [tagged_female])
                    return self.response(prompt, {'1': female})
                self.assertEqual([line['english'] for line in dialogue],
                                 [tagged_male, 'Yes, sir. <PRO_CUSTOM>'])
                return self.response(prompt, {'1': male, '2': 'Да, господин. <PRO_CUSTOM>'})

            with self.subTest(method=method), patch.object(translator, '_call_ollama', side_effect=reply):
                self.assertTrue(translator.translate_all_dialogs())
                _, translated = read_csv(self.target / 'dialogue.csv', header + TRANSLATION_COLUMNS)
                self.assertEqual(translated[0]['Dialogue_Text'], male_source)
                self.assertEqual(translated[0]['Source_Female_Text'], female_source)
                updater = TraUpdater(self.tra, self.target, self.output)
                updater.load_translations_from_csvs()
                updater.update_all_tra_files()
                self.assertEqual((self.output / 'test.tra').read_text(encoding='utf-8'),
                                 f'@1 = ~{male}~ [M] ~{female}~ [F]\n'
                                 '@2 = ~Да, господин. <PRO_CUSTOM>~ ~~\n')
                rows = translator._read_csv_content(self.source / 'dialogue.csv')
                for invalid in (male.replace('<MALEFEMALE>', '<HESHE>'), male + ' <PRO_MALEFEMALE>'):
                    with self.assertRaisesRegex(ValueError, 'tokens'):
                        translator._parse_translation(json.dumps({'translations': {
                            '1': invalid, '2': 'Да, господин. <PRO_CUSTOM>'}}), rows)

    def test_legacy_retained_player1_tokens_still_export(self):
        self.dialogue([['NPC', '1', '', 'Hello, <PRO_SIRMAAM>.', '@1', 'TRA:test.tra:@1']])
        original = (self.source / 'dialogue.csv').read_text(encoding='utf-8')
        (self.target / 'dialogue.csv').write_text(original.replace(
            'Hello, <PRO_SIRMAAM>.', 'Привет, <PRO_SIRMAAM>.'), encoding='utf-8')
        (self.tra / 'test.tra').write_text('@1 = ~Hello, <PRO_SIRMAAM>.~\n', encoding='utf-8')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'test.tra').read_text(encoding='utf-8'),
                         '@1 = ~Привет, <PRO_SIRMAAM>.~\n')


    def test_unused_lines_multiline_and_gendered_export(self):
        source = 'Hello | "friend"\n<PLAYER1> <PRO_MALEFEMALE> <MALEFEMALE>'
        write_csv(self.source / '_unused_tra_lines.csv', ['Reference', 'Text'],
                  [{'Reference': 'test.tra:@1', 'Text': source}])
        translator = self.translator(test_mode=True)
        self.assertTrue(translator.translate_all_dialogs())
        _, rows = read_csv(self.target / '_unused_tra_lines.csv', TRANSLATION_COLUMNS)
        (self.tra / 'test.tra').write_text(f'@1 = ~{source}~\n', encoding='utf-8')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        variants = parse_tra((self.output / 'test.tra').read_text(encoding='utf-8'))[1].variants
        self.assertEqual(rows[0]['English_Text'], source)
        for gender, variant in zip(('male', 'female'), variants, strict=True):
            expected = source.replace('<PRO_MALEFEMALE>', gender)
            self.assertEqual(rows[0][f'Russian_{gender.title()}'], expected)
            self.assertEqual(variant.text, expected)


    def test_empty_source_female_variant_survives(self):
        path = self.source / 'dialogue.csv'
        row = dict(zip(DIALOGUE_COLUMNS, ['NPC', '1', '', 'Hello', '@1', 'TRA:test.tra:@1']))
        row.update(Source_Female_Text='', Source_Has_Female='1')
        write_csv(path, DIALOGUE_COLUMNS + ['Source_Female_Text', 'Source_Has_Female'], [row])
        self.assertTrue(self.translator(test_mode=True).translate_all_dialogs())
        (self.tra / 'test.tra').write_text('@1 = ~Hello~ ~~\n')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'test.tra').read_text(encoding='utf-8'), '@1 = ~Hello~ ~~\n')


    def test_empty_female_text_is_not_sent_and_exports_empty(self):
        path = self.source / 'dialogue.csv'
        header = DIALOGUE_COLUMNS + ['Source_Female_Text', 'Source_Has_Female']
        rows = [['NPC', '1', '', 'The door is open.', '@1', 'TRA:test.tra:@1', '', '1'],
                ['Player1', '2', '1', 'I will wait.', '@2', 'TRA:test.tra:@2', '', '']]
        write_csv(path, header, [dict(zip(header, row)) for row in rows])
        translator = self.translator()
        male = {'1': 'Дверь открыта.', '2': 'Я подожду.'}
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p, male)) as call:
            self.assertTrue(translator.translate_all_dialogs())
        female_prompt = json.loads(call.call_args_list[1].args[0])
        female_schema = call.call_args_list[1].args[1]['properties']['translations']
        self.assertEqual([line['id'] for line in female_prompt['dialogue']], ['2'])
        self.assertEqual(female_prompt['dialogue'][0]['predecessors'], [])
        self.assertEqual(female_schema['required'], ['2'])
        _, exported = read_csv(self.target / 'dialogue.csv', TRANSLATION_COLUMNS)
        self.assertEqual([(r['Russian_Male'], r['Russian_Female']) for r in exported],
                         [('Дверь открыта.', ''), ('Я подожду.', 'Я подожду.')])
        # A reply that fills the empty line is still rejected.
        with self.assertRaises(ValueError):
            DialogTranslator._parse_translation('{"translations":{"1":"Дверь открыта.","2":"Я подожду."}}',
                                                [header] + rows, female=True)

    def test_cli_mock_from_another_working_directory(self):
        self.dialogue()
        result = subprocess.run([sys.executable, str(SCRIPTS / 'translate_dialogs.py'),
                                 str(self.source), '--target', str(self.target), '--test',
                                 '--backend', 'ollama', '--url', 'http://localhost:11434'],
                                cwd=self.root, capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue((self.target / 'dialogue.csv').exists())


    def test_different_source_for_same_reference_is_rejected(self):
        self.dialogue([['NPC', '1', '', 'Hello', '@1', 'TRA:test.tra:@1'],
                       ['NPC', '2', '', 'Goodbye', '@1', 'TRA:test.tra:@1']])
        translator = self.translator(test_mode=True)
        self.assertFalse(translator.translate_all_dialogs())
        self.assertFalse((self.target / 'dialogue.csv').exists())


    def test_original_female_sound_and_quote_delimiter_survive_import(self):
        (self.tra / 'test.tra').write_text('@1  =  "Old male" [M] /* keep */ "Old female" [F]\n')
        row = dict(zip(DIALOGUE_COLUMNS, ['NPC', '1', '', 'Old male', '@1', 'TRA:test.tra:@1']))
        row.update(Source_Female_Text='Old female', Russian_Male='Новый', Russian_Female='Новая')
        write_csv(self.target / 'dialogue.csv', DIALOGUE_COLUMNS + ['Source_Female_Text'] + TRANSLATION_COLUMNS, [row])
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'test.tra').read_text(encoding='utf-8'),
                         '@1  =  "Новый" [M] /* keep */ "Новая" [F]\n')


    def test_grammar_keeps_reply_specific_edges(self):
        d_folder = self.root / 'd'
        d_folder.mkdir()
        (d_folder / 'test.d').write_text('BEGIN ~NPC~\n'
            'IF ~~ THEN BEGIN start\nSAY @1\n++ @2 GOTO accepted\n++ @3 EXIT\nEND\n'
            'IF ~~ THEN BEGIN accepted\nSAY @4\nIF ~~ THEN EXIT\nEND\n')
        (self.tra / 'test.tra').write_text('@1=~Question~\n@2=~Yes~\n@3=~No~\n@4=~Thanks~\n')
        result = subprocess.run([sys.executable, str(SCRIPTS / 'parse_d_grammar.py'),
                                 str(d_folder), str(self.tra), str(self.source)],
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        all_rows = []
        for path in self.source.glob('*.csv'):
            all_rows.extend(read_csv(path, DIALOGUE_COLUMNS)[1])
        by_ref = {r['TRA_Reference']: r for r in all_rows}
        self.assertEqual(by_ref['@4']['Predecessors'], by_ref['@2']['Line_ID'])


    def test_malformed_d_file_stops_extraction(self):
        d_folder = self.root / 'd'
        d_folder.mkdir()
        (d_folder / 'test.d').write_text('BEGIN ~NPC~\nIF ~~ THEN BEGIN start\nSAY @99\n')
        (self.tra / 'test.tra').write_text('@1=~Unused~\n')
        result = subprocess.run([sys.executable, str(SCRIPTS / 'parse_d_grammar.py'),
                                 str(d_folder), str(self.tra), str(self.source)],
                                capture_output=True, text=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertFalse(list(self.source.glob('*.csv')))


    def test_tra_comments_delimiters_sounds_gender_pairs_and_concatenation(self):
        content = ('// @99 = ~not an entry~\r\n/* outer /* nested */ @98 = ~fake~ */\r\n'
                   '@1  =  ~Old male~ [MALE] /* keep */ ~Old female~ [FEMALE] // tail\r\n'
                   '@2 = "He said hello"\r\n@3 = ~~~~~Has ~ and " and %~~~~~\r\n'
                   '@4 = ~Part~ /* concatenate */ ^ ~ two~\r\n')
        entries = parse_tra(content)
        self.assertEqual(set(entries), {1, 2, 3, 4})
        self.assertEqual(entries[4].variants[0].text, 'Part two')
        updated = replace_entry(content, entries[1], 'Новый', 'Новая')
        self.assertIn('@1  =  ~Новый~ [MALE] /* keep */ ~Новая~ [FEMALE] // tail\r\n', updated)
        self.assertNotIn('Old female', updated)
        entry2 = parse_tra(updated)[2]
        updated = replace_entry(updated, entry2, 'Он сказал "привет"', 'Она сказала "привет"')
        self.assertEqual(parse_tra(updated)[2].variants[1].text, 'Она сказала "привет"')
        updated = replace_entry(updated, parse_tra(updated)[4], 'Часть два', 'Часть два')
        self.assertIn('/* concatenate */ ^ ~~', updated)
        self.assertEqual(parse_tra(updated)[4].variants[0].text, 'Часть два')


    def test_conflicts_rejected_before_writing_and_failed_unused_retained(self):
        updater = TraUpdater(self.tra, self.target, self.output)
        updater._register('test.tra:@1', 'Один', 'Одна', 'first')
        with self.assertRaisesRegex(ValueError, 'Conflicting translations'):
            updater._register('TEST.TRA:@1', 'Другой', 'Другая', 'second')
        (self.tra / 'test.tra').write_text('@1 = ~One~\n@2 = ~Other~\n')
        updater._register('test.tra:@2', '', '', 'invalid')
        with self.assertRaises(ValueError):
            updater.update_all_tra_files()
        self.assertFalse(self.output.exists())
        write_csv(self.target / '_unused_tra_lines.csv', ['Reference', 'English_Text', 'Russian_Text'],
                  [{'Reference': 'test.tra:@1', 'English_Text': 'One', 'Russian_Text': ''}])
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'test.tra').read_text(encoding='utf-8'), '@1 = ~One~\n@2 = ~Other~\n')


    def test_legacy_gender_pairs_require_matching_ids(self):
        male = dict(zip(DIALOGUE_COLUMNS, ['NPC', '1', '', 'Один', '@1', 'TRA:test.tra:@1']))
        female = dict(male, Dialogue_Text='Одна')
        write_csv(self.target / 'dialogue_male.csv', DIALOGUE_COLUMNS, [male])
        write_csv(self.target / 'dialogue_female.csv', DIALOGUE_COLUMNS, [female])
        updater = TraUpdater(self.tra, self.target)
        updater.load_translations_from_csvs()
        self.assertEqual(updater.translations['test.tra'][1], {'male': 'Один', 'female': 'Одна'})
        write_csv(self.target / 'dialogue_female.csv', DIALOGUE_COLUMNS, [dict(female, Line_ID='2')])
        with self.assertRaises(ValueError):
            TraUpdater(self.tra, self.target).load_translations_from_csvs()


    def test_grammar_to_csv_mock_translation_to_tra(self):
        d_folder = self.root / 'd'
        d_folder.mkdir()
        (d_folder / 'test.d').write_text('BEGIN ~NPC~\nIF ~~ THEN BEGIN start\nSAY @1\n'
                                       '++ @2 EXIT\nEND\n', encoding='utf-8')
        original = '@1 = ~Hello, <PLAYER1>!~ [VOICE]\n@2 = ~I returned.~ ~I returned, sister.~\n@3 = ~Unused | text\nnext line~\n'
        (self.tra / 'TEST.TRA').write_text(original, encoding='utf-8')
        result = subprocess.run([sys.executable, str(SCRIPTS / 'parse_d_grammar.py'),
                                 str(d_folder), str(self.tra), str(self.source)],
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr + result.stdout)
        paths = list(self.source.glob('*.csv'))
        self.assertEqual(len(paths), 2)
        _, unused = read_csv(self.source / '_unused_tra_lines.csv', ['Reference', 'Text'])
        self.assertEqual([r['Reference'] for r in unused], ['TEST.TRA:@3'])
        self.assertTrue(self.translator(test_mode=True).translate_all_dialogs())
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'TEST.TRA').read_text(encoding='utf-8'), original)


    def translator(self, **kwargs):
        return DialogTranslator(str(self.source), str(self.target),
                                str(self.actors), str(self.dictionary), **kwargs)

    @staticmethod
    def response(prompt, values=None):
        data = json.loads(prompt)
        return json.dumps({'translations': {r['id']: values[r['id']] if values else r['english']
                                           for r in data['dialogue']}}, ensure_ascii=False)

    def test_leading_comments_go_to_the_context_and_are_not_exported(self):
        d_folder = self.root / 'd'
        d_folder.mkdir()
        (d_folder / 'test.d').write_text('BEGIN ~NPC~\nIF ~~ THEN BEGIN start\nSAY @1\n'
                                       '++ @2 EXIT\n++ @3 EXIT\nEND\n', encoding='utf-8')
        (self.tra / 'TEST.TRA').write_text(
            '@1 = ~[Alguine]Very well.~ [VOICE]\n@2 = ~[PC male] I [really] returned.~ ~[PC female] I returned.~\n'
            '@3 = ~[DRIZZT 2]~\n@4 = ~[Note]Unused~\n', encoding='utf-8')
        result = subprocess.run([sys.executable, str(SCRIPTS / 'parse_d_grammar.py'),
                                 str(d_folder), str(self.tra), str(self.source)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr + result.stdout)
        path = next(p for p in self.source.glob('*.csv') if p.name != '_unused_tra_lines.csv')
        rows = {r['TRA_Reference']: r for r in read_csv(path, DIALOGUE_COLUMNS)[1]}
        self.assertEqual(rows['@1']['Dialogue_Text'], 'Very well.')
        self.assertIn('[Alguine]', rows['@1']['Source_Context'])
        self.assertEqual((rows['@2']['Dialogue_Text'], rows['@2']['Source_Female_Text']),
                         ('I [really] returned.', 'I returned.'))
        self.assertIn('[PC male] [PC female]', rows['@2']['Source_Context'])
        self.assertEqual(rows['@3']['Dialogue_Text'], '[DRIZZT 2]')  # Nothing but a comment: unchanged.
        self.assertTrue(self.translator(test_mode=True).translate_all_dialogs())
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'TEST.TRA').read_text(encoding='utf-8'),
                         '@1 = ~Very well.~ [VOICE]\n@2 = ~I [really] returned.~ ~I returned.~\n'
                         '@3 = ~[DRIZZT 2]~\n@4 = ~Unused~\n')

    def test_translated_comments_in_older_csvs_are_dropped_on_export(self):
        (self.tra / 'TEST.TRA').write_text('@1 = ~[Alguine]Indeed.~\n', encoding='utf-8')
        row = dict(zip(DIALOGUE_COLUMNS, ['NPC', '1', '', '[Alguine]Indeed.', '@1', 'TRA:TEST.tra:@1']))
        row.update(Russian_Male='[Альгуин]Именно.', Russian_Female='[Альгуин]Именно.')
        write_csv(self.target / 'dialogue.csv', DIALOGUE_COLUMNS + ['Russian_Male', 'Russian_Female'], [row])
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output / 'TEST.TRA').read_text(encoding='utf-8'), '@1 = ~Именно.~\n')

    def test_actor_information_names_speakers_nobody_mentions(self):
        self.dictionary.write_text('''Noon Silverfeel,Нун Сильверфил,Full name of the male aasimar knight
Ondar,Ондар,Male husband of Noon
Afternoon,День,Not a person; see Noon
Aerie,Аэри
''', encoding='utf-8')
        self.actors.write_text('NOONJ,MALE,Noon\nNOONP,MALE,Noon\nAERIEJ,FEMALE,Aerie\nOLD,FEMALE\nLLEW,,"""Llew"""\n',
                               encoding='utf-8')
        info = self.translator()._build_actor_info(['NOONJ', 'NOONP', 'AERIEJ', 'OLD', 'LLEW', 'Player1'])
        self.assertIn('"NOONJ": MALE, named "Noon". "Noon Silverfeel" should be translated as "Нун Сильверфил" '
                      '(Full name of the male aasimar knight). "Ondar" should be translated as "Ондар"', info)
        self.assertIn('"NOONP": MALE, named "Noon".', info)
        self.assertEqual(info.count('Сильверфил'), 1)
        self.assertNotIn('Afternoon', info)
        self.assertIn('"AERIEJ": FEMALE, named "Aerie". "Aerie" should be translated as "Аэри"', info)
        self.assertIn('"OLD": FEMALE.', info)  # two-column files still work
        self.assertIn('"LLEW": unknown, named "Llew"', info)
        self.assertNotIn('Player1', info)

    def test_two_passes_keep_full_graph_and_original_metadata(self):
        source = self.dialogue()
        translator = self.translator()
        male = {'1': 'Ты вернулся, <PLAYER1>!',
                '2': 'Я сказал "привет", затем ушёл.\nДругая строка.'}
        female = {'1': 'Ты вернулась, <PLAYER1>!',
                  '2': 'Я сказала "привет", затем ушла.\nДругая строка.'}
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s:
                          self.response(p, female if 'male_translation' in json.loads(p)['dialogue'][0] else male)) as call:
            self.assertTrue(translator.translate_all_dialogs())
        self.assertEqual(call.call_count, 2)
        first, second = [json.loads(c.args[0]) for c in call.call_args_list]
        self.assertEqual(first['dialogue'][1]['speaker_gender'], 'male')
        self.assertEqual(second['dialogue'][1]['speaker_gender'], 'female')
        self.assertEqual(second['dialogue'][0]['male_translation'], male['1'])
        self.assertEqual(second['dialogue'][0]['speaker_gender'], 'FEMALE')
        header, original = read_csv(source, DIALOGUE_COLUMNS)
        _, exported = read_csv(self.target / source.name, header + TRANSLATION_COLUMNS)
        for before, after in zip(original, exported):
            self.assertEqual(before, {k: after[k] for k in header})
        self.assertEqual(exported[1]['Russian_Female'], female['2'])

    def test_prompt_has_no_addressee_fields(self):
        self.dialogue([['NPC', '1', '', 'You came here.', '@1', 'TRA:test.tra:@1'],
                       ['PLAYER', '2', '1', 'You said so?', '@2', 'TRA:test.tra:@2']])
        translator = self.translator(test_mode=True)
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p)) as call:
            self.assertTrue(translator.translate_all_dialogs())
        for invocation in call.call_args_list:
            for line in json.loads(invocation.args[0])['dialogue']:
                self.assertNotIn('addressee', line)
                self.assertNotIn('addressee_gender', line)
        self.assertIn('every sentence', TRANSLATION_RULES)
        self.assertIn('Infer who each line addresses', TRANSLATION_RULES)

    def test_latin_letters_inside_russian_words(self):
        rows = [DIALOGUE_COLUMNS, ['NPC', '1', '', 'Text\\nmore <CHARNAME>', '@1', 'TRA:test.tra:@1']]
        both = lambda text: json.dumps({'translations': {'1': {'male': text, 'female': text}}}, ensure_ascii=False)
        for latin, fixed in (('Кормир\u0061', 'Кормира'), ('Оп\u00e1ивал', 'Опаивал'), ('Кормира', 'Кормира')):
            text = latin + '\\nДа, <CHARNAME>, THAC0 и 1d8'
            expected = text.replace(latin, fixed)
            self.assertEqual(DialogTranslator._parse_both(both(text), rows), ({'1': expected}, {'1': expected}))
            single = json.dumps({'translations': {'1': text}}, ensure_ascii=False)
            self.assertEqual(DialogTranslator._parse_translation(single, rows), {'1': expected})
        # The spelling cannot be restored: reject the reply like any other broken one.
        with self.assertRaisesRegex(ValueError, 'line 1.*mixes Latin and Cyrillic'):
            DialogTranslator._parse_both(both('Кулда\u0068\u0061\u0072у\\nДа, <CHARNAME>'), rows)

    def test_complete_35_line_graph_is_never_partitioned(self):
        self.dialogue([['PLAYER', f'original_{i}', f'original_{i-1}' if i else '',
                        'Hello', f'@{i}', f'TRA:test.tra:@{i}'] for i in range(35)])
        translator = self.translator()
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p)) as call:
            self.assertTrue(translator.translate_all_dialogs())
        self.assertEqual(call.call_count, 2)
        for invocation in call.call_args_list:
            data = json.loads(invocation.args[0])
            self.assertEqual(len(data['dialogue']), 35)
            self.assertEqual(data['dialogue'][1]['predecessors'], ['1'])
        _, rows = read_csv(self.target/'dialogue.csv', DIALOGUE_COLUMNS)
        self.assertEqual(rows[34]['Line_ID'], 'original_34')

    def test_invalid_ids_types_tokens_and_duplicate_json_keys_are_rejected(self):
        rows = [DIALOGUE_COLUMNS, ['NPC','x','','Hi <PLAYER1>','@1','TRA:test.tra:@1']]
        invalid = ['{"translations":{"2":"Привет <PLAYER1>"}}',
                   '{"translations":{"1":"Привет <PLAYER2>"}}',
                   '{"translations":{"1":42}}',
                   '{"translations":{"1":""}}',
                   '{"translations":{"1":"<PLAYER1>","1":"<PLAYER1>"}}',
                   '{"translations":{"1":"<PLAYER1>"},"extra":0}']
        for text in invalid:
            with self.subTest(text=text), self.assertRaises(ValueError):
                DialogTranslator._parse_translation(text, rows)
        with self.assertRaises(ValueError):
            validate_text('<AMOUNT> <AMOUNT>', '<AMOUNT>')
        with self.assertRaises(ValueError):
            validate_text('a\nb', 'a b')

    def test_percentages_before_words_are_not_printf_placeholders(self):
        for text, translated in (
                ('Gained +5% Electric Resistance', 'Получено +5% сопротивления электричеству'),
                ('Gained +5% Fire Resistance', 'Получено +5% сопротивления огню'),
                ('Gained +5% Crushing Damage Resistance', 'Получено +5% сопротивления дробящему урону'),
                ('Deals 2.5% damage', 'Наносит 2.5% урона')):
            with self.subTest(text=text):
                validate_text(text, translated)
        for token in ('%s', '%d', '%03d', '%1$s', '% E', '%VARIABLE%'):
            with self.subTest(token=token):
                validate_text('Value: ' + token, 'Значение: ' + token)
                with self.assertRaises(ValueError):
                    validate_text('Value: ' + token, 'Значение')

    def test_quotes_must_be_paired_but_their_number_may_differ(self):
        for source, translated in (
                ('The Ink Gallery', '«Чернильная галерея»'),
                ('"The loudest of huzzahs!"', '"Громче всего звучали крики «ура»!"'),
                ('"The loudest of huzzahs!"', '«Громче всего звучали крики «ура»!»'),
                ('HANSHA: Works like Hansha.', '«Ханся»: действует как «Ханся».'),
                ('"Go," he said, "now."', '"Иди, — сказал он, — сейчас же".'),
                ('"Stop!" he said.', 'Он велел остановиться.'),
                ('Stop!', '"Стой!"'),
                ('A 5" blade', 'Клинок 5"'),
                ('A 5" blade', 'Клинок в 5 дюймов')):
            with self.subTest(translated=translated):
                validate_text(source, translated)
        for source, translated in (
                ('"Stop!" he said.', '"Стой! — сказал он.'),
                ('"Stop!" he said.', '«Стой! — сказал он.'),
                ('Stop!', '«Стой!'),
                ('Stop!', '»Стой!«'),
                ('"Stop!" he said.', '«Стой!» — «сказал он.')):
            with self.subTest(translated=translated):
                with self.assertRaisesRegex(ValueError, 'quotation marks'):
                    validate_text(source, translated)

        self.assertEqual(review_reasons('"Stop!" he said.', 'Он велел остановиться.'), ['fewer quotation marks'])

    def test_engine_tags_may_be_dropped_or_replaced_only_as_the_tag_list_allows(self):
        for source, translated, reasons in (
                ('Good <DAYNIGHT> to you, <SIRMAAM>.', 'Всего доброго, <SIRMAAM>.', ['dropped or replaced <DAYNIGHT>']),
                ('Be my <SONDAUGHTER>.', 'Ты мне как <SONDAUGHTER>.', []),
                ('A scary <MANWOMAN>!', 'Какой ужас!', ['dropped or replaced <MANWOMAN>']),
                ('I see a <MANWOMAN>.', 'Это <MALEFEMALE>.', ['dropped or replaced <MANWOMAN>']),
                ('I am my own <PRO_MASTERMISTRESS>.', 'Я сам себе хозяин.', [])):
            with self.subTest(translated=translated):
                validate_translation(source, translated)
                self.assertEqual(review_reasons(source, translated), reasons)
        for source, translated in (
                ('Takes <AMOUNT> damage.', 'Получает урон.'),
                ('Hello, <CUSTOM>.', 'Привет.'),
                ('Hello.', 'Привет, <CHARNAME>.'),
                ('Hello, <RACE>.', 'Привет, <MALEFEMALE>.'),
                ('A <MANWOMAN>.', '<MALEFEMALE> и <MALEFEMALE>.'),
                ('A scary <MANWOMAN>!', 'Ужас, <MANWOMAN>!')):
            with self.subTest(translated=translated):
                with self.assertRaises(ValueError):
                    validate_translation(source, translated)
        validate_translation('A <MANWOMAN>!', '<MANWOMAN>!', allow_legacy=True)
        self.assertEqual(describe_engine_tags('Hello.'), {})

    def test_request_explains_the_tags_on_each_line(self):
        rows = [DIALOGUE_COLUMNS,
                ['NPC', '1', '', 'Good <DAYNIGHTALL>, <GABBER>.', '@1', 'TRA:test.tra:@1'],
                ['NPC', '2', '', 'Hello, <PRO_SIRMAAM>.', '@2', 'TRA:test.tra:@2']]
        content = io.StringIO()
        csv.writer(content).writerows(rows)
        prompt, _ = self.translator()._both_request(content.getvalue(), rows, '', '')
        tagged, plain = json.loads(prompt)['dialogue']
        self.assertEqual(set(tagged['engine_tags']), {'<DAYNIGHTALL>', '<GABBER>'})
        self.assertIn('утро / полдень / вечер / ночь', tagged['engine_tags']['<DAYNIGHTALL>'])
        self.assertNotIn('engine_tags', plain)

    def test_added_quotes_are_listed_for_review_except_glossary_spell_titles(self):
        source = self.dialogue([
            ['NPC', '1', '', 'Visit the Ink Gallery.', '@1', 'TRA:test.tra:@1'],
            ['NPC', '2', '', 'Cast Web.', '@2', 'TRA:test.tra:@2'],
            ['NPC', '3', '', '"Stop!"', '@3', 'TRA:test.tra:@3']])
        translator = self.translator(method='both')
        texts = {'1': 'Загляни в «Чернильную галерею».', '2': 'Сотвори «Паутина».', '3': '«Стой!»'}
        with patch.object(translator, '_call_model', return_value=json.dumps({'translations': {
                line: {'male': text, 'female': text} for line, text in texts.items()}})):
            translator.translate_dialog_file(source)
        path = self.target / f'{source.stem}.wording_review.txt'
        review = path.read_text(encoding='utf-8')
        self.assertIn('TRA:test.tra:@1', review)
        self.assertIn('female Player1 (added quotation marks): Загляни в «Чернильную галерею».', review)
        self.assertNotIn('@2', review)
        self.assertNotIn('@3', review)
        translator._forget_rejected(source)
        self.assertFalse(path.exists())

    def test_invalid_female_response_does_not_export_or_retry(self):
        self.dialogue()
        translator = self.translator()
        def reply(prompt, schema):
            data = json.loads(prompt)
            return '{"translations":{}}' if 'male_translation' in data['dialogue'][0] else self.response(prompt)
        with patch.object(translator, '_call_ollama', side_effect=reply) as call:
            self.assertFalse(translator.translate_all_dialogs())
        self.assertEqual(call.call_count, 2)
        self.assertFalse((self.target/'dialogue.csv').exists())
        self.assertEqual((self.target/'dialogue.female.rejected.txt').read_text(encoding='utf-8'),
                         '{"translations":{}}')
        with patch.object(translator, '_call_ollama', side_effect=ValueError('offline')) as call:
            self.assertFalse(translator.translate_all_dialogs())
        self.assertEqual(call.call_count, 1)
        # A new run removes the stale rejected reply of the earlier run.
        self.assertFalse((self.target/'dialogue.female.rejected.txt').exists())

    def test_rejected_reply_write_failure_keeps_validation_error(self):
        translator = self.translator(test_mode=True)
        rows = [DIALOGUE_COLUMNS, ['NPC','1','','Hi','@1','TRA:test.tra:@1']]
        with patch.object(Path, 'write_text', side_effect=PermissionError('read-only')):
            with self.assertRaisesRegex(ValueError, 'IDs do not match.*could not be kept: read-only'):
                translator._parse_or_keep('{"translations":{}}', rows, Path('dialogue.csv'))

    def test_native_context_unlimited_generation_and_no_timeout(self):
        translator = self.translator()
        show = {'model_info': {'general.architecture':'qwen35','qwen35.context_length':262144}}
        done = {'message': {'content':'{"translations":{}}'}, 'done':True, 'done_reason':'stop'}
        responses = [io.BytesIO(json.dumps(result).encode()) for result in (show, done)]
        with patch('urllib.request.urlopen', side_effect=responses) as call:
            translator._call_ollama('{}', {'type':'object'})
        payload = json.loads(call.call_args_list[1].args[0].data)
        self.assertEqual(payload['options'], {'num_ctx':262144,'num_predict':-1})
        self.assertNotIn('think', payload)
        for invocation in call.call_args_list:
            self.assertNotIn('timeout', invocation.kwargs)
        self.assertEqual(payload['messages'][0]['content'], TRANSLATION_RULES)

    def test_explicit_context_override_and_incomplete_response(self):
        translator = self.translator(num_ctx=65536, think=False, ollama_url='http://localhost:11434/api/generate')
        result = {'response':'{"translations":{}}','done':True,'done_reason':'stop'}
        with patch('urllib.request.urlopen', return_value=io.BytesIO(json.dumps(result).encode())) as call:
            translator._call_ollama('{}', {})
        payload = json.loads(call.call_args.args[0].data)
        self.assertEqual(payload['options']['num_ctx'], 65536)
        self.assertIs(payload['think'], False)
        self.assertIn(TRANSLATION_RULES, payload['prompt'])
        result['done_reason'] = 'length'
        with patch('urllib.request.urlopen', return_value=io.BytesIO(json.dumps(result).encode())):
            with self.assertRaisesRegex(ValueError, 'Incomplete generation'):
                translator._call_ollama('{}', {})

    def test_glossary_longest_match_all_occurrences(self):
        translator = self.translator(test_mode=True)
        rules = translator._build_dictionary_context('Icewind Dale and Icewind Dale')
        self.assertNotIn('"Icewind" should', rules)
        rules = translator._build_dictionary_context('Icewind Dale and Icewind')
        self.assertIn('"Icewind" should', rules)

    def test_glossary_proper_nouns_case_sensitive_and_plural(self):
        self.dictionary.write_text('Bane,Бейн\nCowled Wizard,Волшебник в рясе\nArchmage,архимаг\n',
                                   encoding='utf-8')
        translator = self.translator(test_mode=True)
        self.assertEqual(translator._build_dictionary_context('He is the bane of my life.'), '')
        self.assertIn('"Archmage"', translator._build_dictionary_context('The archmage left.'))
        self.assertIn('"Bane"', translator._build_dictionary_context('Bane watches.'))
        self.assertIn('"Cowled Wizard"', translator._build_dictionary_context('The Cowled Wizards came.'))
        self.assertEqual(translator._build_dictionary_context('Cowled Wizardry'), '')

    def test_glossary_leading_article_matches_in_either_case(self):
        self.dictionary.write_text('the Five,Пятёрка\nFive Flagons,Пять графинов\nThe War Below,Подземная война\n',
                                   encoding='utf-8')
        translator = self.translator(test_mode=True)
        for text in ('One of the Five.', 'The Five are dead.'):
            self.assertIn('"the Five"', translator._build_dictionary_context(text))
        self.assertIn('"The War Below"', translator._build_dictionary_context('I read the War Below.'))
        self.assertEqual(translator._build_dictionary_context('The five of us. THE FIVE'), '')
        self.assertNotIn('"the Five"', translator._build_dictionary_context('The Five Flagons is an inn.'))

    def test_mod_dictionary_replaces_and_ignores_shared_terms(self):
        self.dictionary.write_text('Er,эр,Elvish\nBane,Бейн\nRob,Роб\nRob,Робби\n', encoding='utf-8')
        mod = self.root / 'mod_dict.csv'
        mod.write_text('er,,Ordinary word here\nRob,Роберт\nlevel,ярус,Of the ruins\nlevel,этаж,Of a house\n',
                       encoding='utf-8')
        translator = self.translator(test_mode=True, mod_dict_file=str(mod))
        self.assertEqual(translator.dictionary, {
            'Bane': [('Бейн', '')], 'Rob': [('Роберт', '')], 'level': [('ярус', 'Of the ruins'), ('этаж', 'Of a house')]})
        self.assertEqual(translator._build_dictionary_context('Er, boss?'), '')
        self.assertIn('"ярус" (Of the ruins) or "этаж"', translator._build_dictionary_context('The lower levels'))
        with self.assertRaisesRegex(ValueError, 'Mod glossary does not exist'):
            self.translator(test_mode=True, mod_dict_file=str(self.root / 'missing.csv'))

    def test_glossary_plural_forms(self):
        self.dictionary.write_text('Rob,Роб\nfairy,фея\ndwarf,дварф\nwatchman,стражник\nhuman,человек\n',
                                   encoding='utf-8')
        translator = self.translator(test_mode=True)
        self.assertEqual(translator._build_dictionary_context('Robes and Robs.'), '"Rob" should be translated as "Роб".')
        for text, entry in (('Fairies', 'fairy'), ('dwarves', 'dwarf'), ('dwarfs', 'dwarf'),
                            ('Watchmen', 'watchman'), ('humans', 'human')):
            self.assertIn(f'"{entry}"', translator._build_dictionary_context(text))

    def test_mechanics_glossary_matches_only_the_item_statistics_block(self):
        translator = self.translator(item_templates=False)
        rows = [
            DIALOGUE_COLUMNS + ['Text_Type'],
            ['NPC', '1', '', 'She knows ancient Lore.', '', '', 'dialogue'],
            ['NARRATOR', '2', '', 'Ancient Lore.\nSTATISTICS:\nOrigin: unknown', '', '', 'item_description'],
            ['NARRATOR', '3', '', 'Ancient Lore.\nSTATISTICS:\nmissile damage resistance: +5%',
             '', '', 'item_description'],
        ]
        content = io.StringIO()
        csv.writer(content).writerows(rows)
        data = json.loads(translator._create_translation_prompt(content.getvalue(), 'male', '', ''))
        dialogue, narrative, statistics = data['dialogue']
        self.assertNotIn('mechanics_glossary', dialogue)
        self.assertNotIn('mechanics_glossary', narrative)
        scoped = statistics['mechanics_glossary']
        self.assertEqual(scoped['scope'], 'item STATISTICS block only')
        self.assertIn('Сопротивление метательному урону', scoped['terms'])
        self.assertNotIn('Знание легенд', scoped['terms'])

    def test_mechanics_glossary_gives_class_terms_to_kits_but_not_dialogue(self):
        translator = self.translator(item_templates=False)
        text = 'Fighters are warriors, unlike a Cleric or a Ranger.'
        rows = [DIALOGUE_COLUMNS + ['Text_Type']] + [
            ['NARRATOR', str(i), '', text, '', '', text_type]
            for i, text_type in enumerate(('dialogue', 'kit_name', 'kit_description'), 1)]
        content = io.StringIO()
        csv.writer(content).writerows(rows)
        data = json.loads(translator._create_translation_prompt(content.getvalue(), 'male', '', ''))
        dialogue, *kits = data['dialogue']
        self.assertNotIn('mechanics_glossary', dialogue)
        for kit in kits:
            for russian in ('боец', 'воин', 'священник', 'следопыт'):
                self.assertIn(f'translated as "{russian}"', kit['mechanics_glossary']['terms'])

    def test_spell_mechanics_glossary_follows_the_english_variant(self):
        glossary = self.root / 'mechanics.csv'
        glossary.write_text(
            'Lore,Знание легенд\nMissile Damage Resistance,Сопротивление метательному урону\n'
            'Damage Resistance,Сопротивление урону\n', encoding='utf-8')
        translator = self.translator(mechanics_dict_file=glossary)
        rows = [
            DIALOGUE_COLUMNS + ['Text_Type', 'Source_Female_Text', 'Source_Has_Female'],
            ['NARRATOR', '1', '', 'Gained +5 lore', '', '', 'spell_name',
             'Gained +5% Missile Damage Resistance', '1'],
        ]
        content = io.StringIO()
        csv.writer(content).writerows(rows)
        simultaneous, _ = translator._both_request(content.getvalue(), rows, '', '')
        line = json.loads(simultaneous)['dialogue'][0]
        self.assertIn('Знание легенд', line['mechanics_glossary']['terms'])
        female = line['mechanics_glossary_female']
        self.assertEqual(female['source'], 'english_female')
        self.assertIn('Сопротивление метательному урону', female['terms'])
        self.assertNotIn('"Damage Resistance" should', female['terms'])
        single = json.loads(translator._create_translation_prompt(content.getvalue(), 'female', '', ''))
        self.assertEqual(single['dialogue'][0]['mechanics_glossary']['terms'], female['terms'])

    def test_spell_title_quotes_round_trip_with_case_sensitive_matching(self):
        source = self.dialogue([
            ['NPC', '1', '', 'Cast Web near the web.', '@1', 'TRA:test.tra:@1'],
            ['NPC', '2', '', 'The web is dusty.', '@2', 'TRA:test.tra:@2'],
            ['NPC', '3', '', 'In Icewind Dale, cast Absolute Immunity.', '@3', 'TRA:test.tra:@3'],
        ])
        translator = self.translator(method='both')
        translated = {'1': 'Сотвори заклинание «Паутина» у паутины.',
                      '2': 'Паутина покрыта пылью.',
                      '3': 'В Долине Ледяного Ветра сотвори «Абсолютная неуязвимость».'}

        def reply(prompt, schema, csv_file, gender):
            named, ordinary, icewind = json.loads(prompt)['dialogue']
            self.assertTrue(named['spell_names']['Web'].startswith('«Паутина»'))
            self.assertNotIn('spell_names', ordinary)
            self.assertTrue(icewind['spell_names']['Absolute Immunity'].startswith('«Абсолютная неуязвимость»'))
            return json.dumps({'translations': {
                line: {'male': text, 'female': text} for line, text in translated.items()
            }})

        with patch.object(translator, '_call_model', side_effect=reply):
            translator.translate_dialog_file(source)
        (self.tra / 'test.tra').write_text(
            '@1 = ~Cast Web near the web.~\n@2 = ~The web is dusty.~\n'
            '@3 = ~In Icewind Dale, cast Absolute Immunity.~\n', encoding='utf-8')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertIn(translated['1'], (self.output / 'test.tra').read_text(encoding='utf-8'))

        self.assertEqual(review_reasons('Cast Web near the web.', translated['1']), [])
        for english, russian in (
            ('The web is dusty.', '«Паутина» покрыта пылью.'),
            ('Cast Web.', 'Сотвори «Чужое заклинание».'),
            ('Cast Absolute Immunity.', 'Сотвори «Полная неуязвимость».'),
            ('Cast "Web".', 'Сотвори заклинание «Паутина» у «леса».'),
            ('Cast "Web".', 'Сотвори «Паутина» у «Паутина».'),
        ):
            with self.subTest(english=english, russian=russian):
                validate_text(english, russian)
                self.assertEqual(review_reasons(english, russian), ['added quotation marks'])

    def test_tra_import_after_two_json_passes(self):
        self.dialogue([['NPC','1','','You returned!','@1','TRA:test.tra:@1']])
        translator = self.translator()
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p,
                {'1':'Ты вернулась!' if 'male_translation' in json.loads(p)['dialogue'][0] else 'Ты вернулся!'})):
            self.assertTrue(translator.translate_all_dialogs())
        original = '@1 = ~You returned!~ [VOICE] // preserve\r\n@2 = ~Other~\r\n'
        (self.tra/'TEST.TRA').write_bytes(original.encode())
        (self.tra/'untouched.tra').write_text('@3 = ~Untouched~\n')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        result = (self.output/'TEST.TRA').read_bytes().decode()
        self.assertIn('~Ты вернулся!~ [VOICE] ~Ты вернулась!~ [VOICE] // preserve\r\n', result)
        self.assertIn('@2 = ~Other~\r\n', result)
        self.assertEqual((self.tra/'TEST.TRA').read_bytes().decode(), original)
        self.assertTrue((self.output/'untouched.tra').exists())

    def test_reused_tra_string_is_translated_once_and_exports(self):
        self.dialogue([['NPC', 's0', '', 'Hello.', '@1', 'TRA:test.tra:@1'],
                       ['PLAYER', 'r0', 's0', 'Bye.', '@2', 'TRA:test.tra:@2'],
                       ['NPC', 's1', 'r0', 'Hello.', '@1', 'TRA:test.tra:@1'],
                       ['PLAYER', 'r1', 's1', 'Bye.', '@2', 'TRA:test.tra:@2']])
        translator = self.translator()
        prompts = []
        def reply(prompt, schema):
            prompts.append(json.loads(prompt))
            return self.response(prompt, {'1': 'Привет.', '2': 'Пока.'})
        with patch.object(translator, '_call_ollama', side_effect=reply):
            self.assertTrue(translator.translate_all_dialogs())
        for prompt in prompts:
            self.assertEqual([(l['id'], l['predecessors']) for l in prompt['dialogue']],
                             [('1', ['2']), ('2', ['1'])])
        _, exported = read_csv(self.target / 'dialogue.csv', DIALOGUE_COLUMNS + TRANSLATION_COLUMNS)
        self.assertEqual([r['Line_ID'] for r in exported], ['s0', 'r0', 's1', 'r1'])
        self.assertEqual([r['Russian_Male'] for r in exported], ['Привет.', 'Пока.', 'Привет.', 'Пока.'])
        self.assertEqual([r['Predecessors'] for r in exported], ['', 's0', 'r0', 's1'])
        (self.tra/'test.tra').write_text('@1 = ~Hello.~\n@2 = ~Bye.~\n', encoding='utf-8')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output/'test.tra').read_text(encoding='utf-8'), '@1 = ~Привет.~\n@2 = ~Пока.~\n')

    def test_reused_tra_string_lists_every_speaker(self):
        self.dialogue([['NPC', 's0', '', 'I am ready.', '@1', 'TRA:test.tra:@1'],
                       ['PLAYER', 'r0', 's0', 'I am ready.', '@1', 'TRA:test.tra:@1']])
        translator = self.translator()
        prompts = []
        def reply(prompt, schema):
            prompts.append(json.loads(prompt))
            return self.response(prompt, {'1': 'Я готова.'})
        with patch.object(translator, '_call_ollama', side_effect=reply):
            self.assertTrue(translator.translate_all_dialogs())
        male, female = (p['dialogue'][0] for p in prompts)
        self.assertEqual(male['speaker'], ['NPC', 'Player1'])
        self.assertEqual(male['speaker_gender'], ['FEMALE', 'male'])
        self.assertEqual(female['speaker_gender'], ['FEMALE', 'female'])
        self.assertIn('several speakers', prompts[0]['graph_notes'])
        # Female NPC + male Player1 cannot share one gendered form; two female speakers can.
        self.assertIn('no gendered form', male['note'])
        self.assertNotIn('note', female)
        review = (self.target / 'dialogue.shared_strings_review.txt').read_text(encoding='utf-8')
        self.assertIn('TRA:test.tra:@1  speakers: NPC, PLAYER', review)
        self.assertIn('male Player1 (speakers: female, male): Я готова.', review)
        self.assertIn('  female Player1: Я готова.', review)
        # A later run without a mixed shared string removes the stale review.
        self.dialogue([['NPC', 's0', '', 'I am ready.', '@1', 'TRA:test.tra:@1']])
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p, {'1': 'Я готова.'})):
            self.assertTrue(translator.translate_all_dialogs())
        self.assertFalse((self.target / 'dialogue.shared_strings_review.txt').exists())

    def test_party_slots_remain_unspecified_in_every_player1_version(self):
        self.actors.write_text('NPC,FEMALE\n' + ''.join(f'Player{n},MALE\n' for n in range(2, 7)))
        path = self.dialogue([[f'Player{n}', str(n), '', 'I am ready.', f'@{n}',
                               f'TRA:test.tra:@{n}'] for n in range(1, 7)])
        translator = self.translator(test_mode=True)
        content = path.read_text()
        for gender in ('male', 'female'):
            payload = json.loads(translator._create_translation_prompt(content, gender, '', ''))
            self.assertEqual(payload['dialogue'][0]['speaker_gender'], gender)
            for line in payload['dialogue'][1:]:
                self.assertEqual(line['speaker_gender'], 'unknown')
                self.assertIn('works for both male and female', line['note'])
            self.assertIn('"Player2": unknown', translator._build_actor_info(['Player2']))
            self.assertEqual(translator._mixed_speakers('NPC;Player2', gender), ['female', 'unknown'])
        both, _ = translator._both_request(content, list(csv.reader(io.StringIO(content))), '', '')
        payload = json.loads(both)
        self.assertEqual(payload['dialogue'][0]['speaker_gender'], 'male in male, female in female')
        self.assertTrue(all(line['speaker_gender'] == 'unknown' for line in payload['dialogue'][1:]))
        self.assertIn('remain unspecified', payload['instruction'])

    def test_single_unspecified_actor_gets_neutral_wording_instruction(self):
        self.actors.write_text('NPC,NEITHER\nOther,OTHER\nMixed,MIXED\n')
        path = self.dialogue([[name, str(i), '', 'We are ready.', f'@{i}', f'TRA:test.tra:@{i}']
                              for i, name in enumerate(['NPC', 'Other', 'Mixed', 'Stranger'], 1)])
        translator = self.translator(test_mode=True)
        payload = json.loads(translator._create_translation_prompt(path.read_text(), 'male', '', ''))
        for line in payload['dialogue']:
            self.assertIn('works for both male and female', line['note'])
            self.assertIn('source clearly establishes gender', line['note'])
            self.assertIn('Preserve plural', line['note'])
        self.assertIn('not arbitrarily choose masculine, feminine or neuter', TRANSLATION_RULES)
        self.assertIn('plural does not establish sex', TRANSLATION_RULES)
        self.assertIn('reward/status notifications gender-neutral', TRANSLATION_RULES)
        self.assertIn('Получено +5%', TRANSLATION_RULES)

    def test_journal_entries_follow_player1_gender_in_two_passes_and_both(self):
        fields = ['Reference', 'Text', 'Text_Type']
        write_csv(self.source / '_unused_tra_lines.csv', fields, [
            {'Reference': 'test.tra:@1', 'Text': 'I spoke to a strange vampire today.', 'Text_Type': 'journal'},
            {'Reference': 'test.tra:@2', 'Text': 'Gained +5% Fire Resistance.', 'Text_Type': ''}])
        translations = {
            'male': {'1': 'Я сегодня поговорил со странным вампиром.', '2': 'Получено +5% сопротивления огню.'},
            'female': {'1': 'Я сегодня поговорила со странным вампиром.', '2': 'Получено +5% сопротивления огню.'}}
        for method in ('two-pass', 'both'):
            with self.subTest(method=method):
                translator = self.translator(method=method)
                prompts = []
                def reply(prompt, schema):
                    data = json.loads(prompt)
                    prompts.append(data)
                    journal, notification = data['dialogue']
                    self.assertEqual(journal['speaker'], 'Player1')
                    self.assertEqual(journal['text_type'], 'journal')
                    self.assertIn('dialogue REPLY', journal['note'])
                    self.assertNotIn('unspecified', journal['note'])
                    self.assertEqual(notification['speaker_gender'], 'unknown')
                    if method == 'both':
                        self.assertEqual(journal['speaker_gender'], 'male in male, female in female')
                        return json.dumps({'translations': {n: {g: translations[g][n] for g in translations}
                                                            for n in ('1', '2')}})
                    gender = 'female' if 'now FEMALE' in data['instruction'] else 'male'
                    self.assertEqual(journal['speaker_gender'], gender)
                    return self.response(prompt, translations[gender])
                with patch.object(translator, '_call_ollama', side_effect=reply):
                    self.assertTrue(translator.translate_all_dialogs())
                _, rows = read_csv(self.target / '_unused_tra_lines.csv', ['Text_Type'] + TRANSLATION_COLUMNS)
                self.assertEqual(rows[0]['Text_Type'], 'journal')
                self.assertEqual(rows[0]['Russian_Male'], translations['male']['1'])
                self.assertEqual(rows[0]['Russian_Female'], translations['female']['1'])
                self.assertEqual(rows[1]['Russian_Male'], rows[1]['Russian_Female'])
                self.assertEqual(len(prompts), 1 if method == 'both' else 2)
        (self.tra / 'test.tra').write_text('@1=~I spoke to a strange vampire today.~\n@2=~Gained +5% Fire Resistance.~')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        entries = parse_tra((self.output / 'test.tra').read_text())
        self.assertEqual([v.text for v in entries[1].variants],
                         [translations[g]['1'] for g in ('male', 'female')])

    def test_unknown_gender_in_shared_string_is_flagged(self):
        translator = self.translator(test_mode=True)
        self.assertEqual(translator._mixed_speakers('NPC;Stranger', 'male'), ['female', 'unknown'])
        self.assertEqual(translator._mixed_speakers('NPC;Player1', 'female'), None)
        self.assertEqual(translator._mixed_speakers('NPC', 'male'), None)

    def test_tra_string_shared_by_two_files_keeps_first_translation(self):
        self.dialogue([['NPC', '1', '', 'Farewell.', '@1', 'TRA:test.tra:@1']], name='a.csv')
        self.dialogue([['NPC', '1', '', 'Farewell.', '@1', 'TRA:test.tra:@1'],
                       ['PLAYER', '2', '1', 'Bye.', '@2', 'TRA:test.tra:@2']], name='b.csv')
        translator = self.translator()
        words = iter([{'1': 'Прощай.'}, {'1': 'Прощай.'},
                      {'1': 'Прощайте.', '2': 'Пока.'}, {'1': 'Прощайте.', '2': 'Пока.'}])
        with patch.object(translator, '_call_ollama', side_effect=lambda p, s: self.response(p, next(words))):
            self.assertTrue(translator.translate_all_dialogs())
        _, exported = read_csv(self.target / 'b.csv', DIALOGUE_COLUMNS + TRANSLATION_COLUMNS)
        self.assertEqual([r['Russian_Male'] for r in exported], ['Прощай.', 'Пока.'])
        (self.tra/'test.tra').write_text('@1 = ~Farewell.~\n@2 = ~Bye.~\n', encoding='utf-8')
        updater = TraUpdater(self.tra, self.target, self.output)
        updater.load_translations_from_csvs()
        updater.update_all_tra_files()
        self.assertEqual((self.output/'test.tra').read_text(encoding='utf-8'), '@1 = ~Прощай.~\n@2 = ~Пока.~\n')


    def test_reused_translation_rejects_changed_sources_and_invalid_tokens(self):
        header = DIALOGUE_COLUMNS + ['Source_Female_Text', 'Source_Has_Female']
        current = dict(zip(header, ['NPC', '1', '', 'Hello, <CHARNAME>!', '@1',
                                   'TRA:test.tra:@1', 'Welcome, <PLAYER1>!', '1']))
        write_csv(self.source / 'current.csv', header, [current])
        cases = [
            ('changed male source', {'Dialogue_Text': 'Hello!'}, 'source text differs'),
            ('changed female source', {'Source_Female_Text': 'Welcome!'}, 'source text differs'),
            ('invalid male tokens', {'Russian_Male': 'Привет, <GABBER>!'}, 'reused male'),
            ('invalid female tokens', {'Russian_Female': 'Привет, <GABBER>!'}, 'reused female'),
        ]
        for label, changes, error in cases:
            with self.subTest(label=label):
                old = dict(current, Russian_Male='Привет, <CHARNAME>!',
                           Russian_Female='Привет, <PLAYER1>!')
                old.update(changes)
                write_csv(self.target / 'old.csv', header + TRANSLATION_COLUMNS, [old])
                destination = self.target / 'current.csv'
                destination.write_text('previous export', encoding='utf-8')
                with self.assertRaisesRegex(ValueError, error):
                    self.translator(test_mode=True).translate_dialog_file(self.source / 'current.csv')
                self.assertEqual(destination.read_text(encoding='utf-8'), 'previous export')


if __name__ == '__main__':
    unittest.main()
