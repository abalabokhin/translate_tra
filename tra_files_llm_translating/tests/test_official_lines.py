import csv
import io
import json
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest.mock import patch

import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import list_unusual_words
import translate_dialogs
from official_lines import OfficialLines
from translation_common import DIALOGUE_COLUMNS

ENGLISH = '''@1 = ~The theft of Jaheira will not save you from my wrath.~
@2 = ~I am glad to hear it.~
@3 = ~I am glad to hear it.~
@4 = ~Yes, indeed.~
@5 = ~Speak not, for I have but little time. This place is the between. It is not so much real as it is a dream, and no mortal can remain.~
@6 = ~A line nobody has translated yet.~
@7 = ~What do you want me to do? Shall I open the gate?~
'''
RUSSIAN = '''@1 = ~Похищение Джахейры не спасёт тебя от моего гнева.~
@2 = ~Я рад это слышать.~ ~Я рада это слышать.~
@3 = ~Приятно… слышать.~
@4 = ~Да, конечно.~
@5 = ~Молчи, ибо у меня мало времени. Это место между мирами. Это скорее сон, чем явь, и смертным здесь нельзя оставаться.~
@6 = ~A line nobody has translated yet.~
@7 = ~Чего ты от меня хочешь? Открыть ворота?~
'''


class OfficialLinesTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)
        (self.folder / 'en.tra').write_text(ENGLISH, encoding='utf-8')
        (self.folder / 'ru.tra').write_text(RUSSIAN, encoding='utf-8')
        self.games = {'Game': (self.folder / 'en.tra', self.folder / 'ru.tra'),
                      'Absent': (self.folder / 'en.tra', self.folder / 'none.tra')}
        self.index = OfficialLines(self.games)

    def test_same_line_gives_every_different_translation(self):
        found = self.index.find("I am glad  to hear it!")
        self.assertEqual([m['russian'] for m in found], ['Я рад это слышать.', 'Приятно... слышать.'])
        self.assertEqual(found[0]['russian_female'], 'Я рада это слышать.')
        self.assertEqual({m['match'] for m in found}, {'same'})
        self.assertEqual(self.index.missing, ['Absent'])

    def test_changed_name_and_part_of_a_speech_are_similar(self):
        for text, number in (('The theft of Mazzy will not save you from my wrath.', 1),
                             ('This place is the between. It is not so much real as it is a dream.', 5)):
            with self.subTest(text=text):
                match, = self.index.find(text)
                self.assertEqual((match['number'], match['match']), (number, 'similar'))

    def test_short_common_or_untranslated_lines_are_not_matched(self):
        for text in ('Yes, indeed.', 'You first, Mazzy. What do you want me to do?',
                     'A line nobody has translated yet.', ''):
            with self.subTest(text=text):
                self.assertEqual(self.index.find(text), [])

    def request(self, **options):
        rows = [DIALOGUE_COLUMNS,
                ['NPC', '1', '', 'The theft of Mazzy will not save you from my wrath.', '@1', 'TRA:test.tra:@1'],
                ['NPC', '2', '', 'I am glad to hear it.', '@2', 'TRA:test.tra:@2'],
                ['NPC', '3', '', 'Yes.', '@3', 'TRA:test.tra:@3']]
        content = io.StringIO()
        csv.writer(content).writerows(rows)
        translator = translate_dialogs.DialogTranslator(
            str(self.folder), str(self.folder / 'out'), backend='codex', **options)
        with patch.object(translate_dialogs, 'official_lines', return_value=self.index):
            prompt, _ = translator._both_request(content.getvalue(), rows, '', '')
        return json.loads(prompt)

    def test_request_carries_the_official_translation(self):
        data = self.request(official_translations=True)
        changed, same, plain = data['dialogue']
        self.assertEqual(changed['official_translation'], [{
            'game': 'Game', 'match': 'similar', 'english': 'The theft of Jaheira will not save you from my wrath.',
            'russian': 'Похищение Джахейры не спасёт тебя от моего гнева.'}])
        self.assertNotIn('english', same['official_translation'][0])
        self.assertNotIn('official_translation', plain)
        self.assertEqual(data['instruction'].count(translate_dialogs.OFFICIAL_INSTRUCTION), 1)
        off = self.request()
        self.assertNotIn('official_translation', json.dumps(off))

    def test_unusual_words_skip_ordinary_words_and_dictionary_names(self):
        path = self.folder / 'mod.tra'
        path.write_text('@1 = ~Орден Лучезного Сердца.~\n@2 = ~Я видел Тэлмовара и бо\u0301льшая часть ушла.~\n'
                        '@3 = ~Мраккоход.~ ~Мраккохода.~\n', encoding='utf-8')
        ordinary = list_unusual_words.ordinary_words(self.games, word_list=None) | {'мраккоход'}
        rows = list_unusual_words.unusual_words([path], ordinary, {'тэлмовар'})
        self.assertEqual([(row['word'], row['reason'], row['places']) for row in rows],
                         [('бо\u0301льшая', 'stress mark', 'mod.tra:@2'),
                          ('Лучезного', 'unknown word', 'mod.tra:@1'),
                          ('Мраккохода', 'unknown word', 'mod.tra:@3')])

    def test_command_writes_the_list(self):
        from official_lines import main
        out = self.folder / 'lines.csv'
        with patch('official_lines.official_lines', return_value=self.index), redirect_stdout(io.StringIO()) as text:
            main([str(self.folder / 'en.tra'), '--output', str(out)])
        self.assertIn('5 of 7 lines', text.getvalue())
        self.assertIn('Похищение Джахейры', out.read_text(encoding='utf-8-sig'))


if __name__ == '__main__':
    unittest.main()
