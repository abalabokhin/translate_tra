"""Game D references remain locked through extraction, translation and TRA export."""
import contextlib
import csv
import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

SCRIPTS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(SCRIPTS))
from parse_d_grammar import ImprovedGrammarDialogueParser
from text_categories import CategorizedTextBuilder
from translate_dialogs import DialogTranslator
from translation_common import DIALOGUE_COLUMNS, TRANSLATION_COLUMNS, read_csv, write_csv
from update_tra_from_csv import TraUpdater


class GameDialogueContextTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.mod = self.root / 'mod'
        self.dialogues = self.mod / 'dialogue'
        self.tra = self.mod / 'english'
        self.game = self.root / 'game'
        self.source = self.root / 'csv'
        for path in (self.dialogues, self.tra, self.game):
            path.mkdir(parents=True)
        self.english = self.root / 'english.tra'
        self.russian = self.root / 'russian.tra'
        self.english.write_text('''@1=~Hello <CHARNAME>.~
@2=~Continue.~
@3=~I am ready.~ ~I am ready too.~
@4=~Goodbye.~
@5=~Later.~
@6=~Other branch.~
''')
        self.russian.write_text('''@1=~Приветствую.~
@2=~Продолжим.~
@3=~Я готов.~ ~Я тоже готова.~
@4=~Прощай.~
@5=~До встречи.~
@6=~Другой ответ.~
''')
        (self.game / 'BASE.D').write_text('''BEGIN ~BASE~
IF ~~ THEN BEGIN 0 SAY #1 /* comment with a fake SAY #999 */
 IF ~~ THEN REPLY #2 GOTO 10
 IF ~~ THEN GOTO 20
END
IF ~Global("Ready","GLOBAL",1)~ THEN BEGIN 10 SAY #3
 IF ~~ THEN REPLY #4 GOTO 20
 IF ~~ THEN REPLY #6 EXIT
END
IF ~~ THEN BEGIN 20 SAY #5 IF ~~ THEN EXIT END
''')
        (self.tra / 'talk.tra').write_text('@1=~Indeed.~\n@2=~All right.~\n')
        self.tp2 = self.mod / 'setup.tp2'
        self.tp2.write_text('LANGUAGE ~English~ ~english~ ~mod/english/talk.tra~\n'
                            'COMPILE ~mod/dialogue/talk.d~')
        self.actors = self.root / 'actors.csv'
        self.actors.write_text('BASE,FEMALE\nMOD,MALE\n')
        self.dictionary = self.root / 'dictionary.csv'
        self.dictionary.write_text('')

    def extract(self, text):
        (self.dialogues / 'talk.d').write_text(text)
        parser = ImprovedGrammarDialogueParser(str(self.dialogues), str(self.tra), str(self.tp2),
                                               game_d_folder=self.game, game_english_tra=self.english,
                                               game_russian_tra=self.russian)
        with contextlib.redirect_stdout(io.StringIO()):
            parser.process_all_d_files()
            parser.write_csv_files(self.source)
            manifest = CategorizedTextBuilder(parser, actors_file=self.actors).write(self.source)
        return parser.graph_report['game_interjections'], manifest

    def test_copy_trans_preserves_incoming_replies_added_chain_and_original_branches(self):
        report, manifest = self.extract('''INTERJECT_COPY_TRANS BASE 10 Inserted
== MOD @1
== BASE @2
END
''')
        self.assertEqual(report['attached'], 1)
        self.assertEqual(report['missing_states'], [])
        self.assertEqual(report['missing_text'], [])
        self.assertEqual(manifest['exported_distinct_entries'], 2)
        _, rows = read_csv(next(self.source.glob('MOD_dialogue_*.csv')), DIALOGUE_COLUMNS)
        by_ref = {row['Additional_Info']: row for row in rows}
        expected = ['TLK:#1', 'TLK:#2', 'TLK:#3', 'TRA:talk.tra:@1', 'TRA:talk.tra:@2',
                    'TLK:#4', 'TLK:#6', 'TLK:#5']
        self.assertEqual(list(by_ref), expected)
        for left, right in zip(expected[:6], expected[1:6]):
            self.assertIn(by_ref[left]['Line_ID'], by_ref[right]['Predecessors'].split(';'))
        self.assertEqual(by_ref['TLK:#6']['Predecessors'], by_ref['TRA:talk.tra:@2']['Line_ID'])
        self.assertEqual(by_ref['TLK:#5']['Predecessors'], by_ref['TLK:#4']['Line_ID'])
        self.assertEqual(by_ref['TLK:#3']['Existing_Russian_Male'], 'Я готов.')
        self.assertEqual(by_ref['TLK:#3']['Existing_Russian_Female'], 'Я тоже готова.')
        self.assertEqual(by_ref['TLK:#3']['Source_Female_Text'], 'I am ready too.')
        self.assertEqual(by_ref['TLK:#3']['Speaker_Gender'], 'FEMALE')
        self.assertTrue(all(not row['TRA_Reference'] for row in rows if row['Read_Only'] == '1'))

    def test_ordinary_interject_uses_its_destination_and_not_the_copied_replies(self):
        report, _ = self.extract('''INTERJECT BASE 0 Inserted == MOD @1 EXTERN BASE 20
CHAIN MOD second @2 EXIT
''')
        self.assertEqual(report['attached'], 1)
        rows = []
        for path in self.source.glob('*.csv'):
            rows.extend(read_csv(path, DIALOGUE_COLUMNS)[1])
        by_ref = {row['Additional_Info']: row for row in rows}
        self.assertIn('TLK:#1', by_ref)
        self.assertIn('TLK:#5', by_ref)
        self.assertNotIn('TLK:#2', by_ref)
        self.assertEqual(by_ref['TLK:#5']['Predecessors'], by_ref['TRA:talk.tra:@1']['Line_ID'])

    def test_mixed_csv_only_requests_new_lines_in_each_gender_method(self):
        self.extract('''INTERJECT_COPY_TRANS BASE 10 Inserted == MOD @1 == BASE @2 END''')
        source_file = next(self.source.glob('MOD_dialogue_*.csv'))
        for method in ('both', 'two-pass'):
            with self.subTest(method=method):
                target = self.root / method
                translator = DialogTranslator(str(self.source), str(target), str(self.actors),
                                              str(self.dictionary), method=method)
                requests = []

                def reply(prompt, schema):
                    data = json.loads(prompt)
                    requests.append((data, schema))
                    locked = {line['id']: line for line in data['dialogue'] if line.get('read_only')}
                    editable = {line['id']: line for line in data['dialogue'] if not line.get('read_only')}
                    ids = schema['properties']['translations']['required']
                    self.assertEqual(set(ids), set(editable))
                    self.assertEqual(len(ids), 2)
                    self.assertEqual(len(locked), 6)
                    anchor = next(line for line in locked.values() if line['english'] in ('I am ready.', 'I am ready too.'))
                    if method == 'both':
                        self.assertEqual(anchor['existing_russian_female'], 'Я тоже готова.')
                        values = {i: {'male': 'Действительно.', 'female': 'Действительно.'} for i in ids}
                    else:
                        if len(requests) == 2:
                            self.assertEqual(anchor['existing_russian'], 'Я тоже готова.')
                            self.assertTrue(all('male_translation' not in line for line in locked.values()))
                        values = {i: 'Действительно.' for i in ids}
                    return json.dumps({'translations': values})

                with contextlib.redirect_stdout(io.StringIO()), patch.object(translator, '_call_ollama', side_effect=reply):
                    translator.translate_dialog_file(source_file)
                self.assertEqual(len(requests), 1 if method == 'both' else 2)
                header, rows = read_csv(target / source_file.name, TRANSLATION_COLUMNS)
                for row in rows:
                    if row['Read_Only'] == '1':
                        self.assertEqual(row['Russian_Male'], row['Existing_Russian_Male'])
                        self.assertEqual(row['Russian_Female'], row['Existing_Russian_Female'])
                updater = TraUpdater(str(self.tra), str(target), str(self.root / (method + '-tra')))
                updater.load_translations_from_csvs()
                updater.update_all_tra_files()
                self.assertEqual(set(updater.translations['talk.tra']), {1, 2})
                self.assertIn('Действительно.', (self.root / (method + '-tra') / 'talk.tra').read_text())
                next(row for row in rows if row['Read_Only'] == '1')['Russian_Male'] = 'Изменено'
                write_csv(target / source_file.name, header, rows)
                with self.assertRaisesRegex(ValueError, 'read-only reference translation changed'):
                    TraUpdater(str(self.tra), str(target)).load_translations_from_csvs()

    def test_extra_model_translation_for_a_read_only_row_is_rejected(self):
        self.extract('INTERJECT_COPY_TRANS BASE 10 Inserted == MOD @1 == BASE @2 END')
        path = next(self.source.glob('MOD_dialogue_*.csv'))
        with path.open(newline='') as stream:
            rows = list(csv.reader(stream))
        ids = DialogTranslator._editable_ids(rows)
        values = {i: {'male': 'Да.', 'female': 'Да.'} for i in ids}
        values['1'] = {'male': 'Переписано.', 'female': 'Переписано.'}
        with self.assertRaisesRegex(ValueError, 'Translation IDs'):
            DialogTranslator._parse_both(json.dumps({'translations': values}), rows)

    def test_missing_game_state_is_reported_without_losing_mod_text(self):
        report, manifest = self.extract('INTERJECT_COPY_TRANS BASE 99 Inserted == MOD @1 == BASE @2 END')
        self.assertEqual(report['missing_states'], ['BASE:99'])
        self.assertEqual(report['attached'], 0)
        self.assertEqual(manifest['exported_distinct_entries'], 2)


if __name__ == '__main__':
    unittest.main()
