"""Quest names from the journal for the per-mod dictionary."""
import csv
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from collect_quest_names import accept, collect, known_terms
from translation_common import QUEST_TITLE_FIELD, write_csv

COLUMNS = ['Dialogue_Text', 'Text_Type', 'Field', 'Russian_Male']


class QuestNameTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)

    def folder(self, name, **files):
        (self.root / name).mkdir()
        for stem, rows in files.items():
            write_csv(self.root / name / f'{stem}.csv', COLUMNS, [dict(zip(COLUMNS, list(row) + [''] * 3)) for row in rows])
        return self.root / name

    def test_titles_and_first_lines_are_collected_once(self):
        source = self.folder('en', journal=[('Lost Ring', 'journal', QUEST_TITLE_FIELD), ('Lost Ring\n\nI found it.', 'journal'),
                                            ('Lost Ring\r\n\r\nI sold it.', 'journal'), ('No Entries', 'journal', QUEST_TITLE_FIELD),
                                            ('I met a man.', 'journal'), ('Only Entry\n\nText.', 'journal')],
                             talk=[('Is it the Lost Ring?', ''), ('my lost ring', '')])
        self.assertEqual(collect(source), [['Lost Ring', '', 2, '', 'talk'], ['No Entries', '', 0, '', ''],
                                           ['Only Entry', '', 1, '', '']])
        self.assertEqual([row[0] for row in collect(source, {'lost ring'})], ['No Entries', 'Only Entry'])

    def test_finished_entries_are_preferred_to_the_title(self):
        source = self.folder('en', journal=[('Lost Ring', 'journal'), ('Lost Ring\n\nA.', 'journal'), ('Rats\n\nB.', 'journal'),
                                            ('Rats', 'journal')])
        done = self.folder('ru', journal=[('Lost Ring', 'journal', '', 'Потерянное кольцо'), ('Rats', 'journal', '', 'Крысы'),
                                          ('Lost Ring\n\nA.', 'journal', '', 'Пропавшее кольцо\n\nА.')])
        self.assertEqual([row[:4] for row in collect(source, translations=done)],
                         [['Lost Ring', 'Пропавшее кольцо', 1, 'Потерянное кольцо'], ['Rats', 'Крысы', 1, '']])

    def test_known_name_without_the_empty_line(self):
        rows = [('Rats\n\nA.', 'journal', '', 'Крысы\n\nА.'), ('Rats\nB.', 'journal', '', 'Крысы!\nБ.'), ('I left.\nC.', 'journal')]
        source = self.folder('en', journal=rows)
        self.assertEqual(collect(source, translations=source), [['Rats', 'Крысы', 2, 'Крысы!', '']])

    def test_accept_needs_russian_and_keeps_existing_rows(self):
        review, own = self.root / 'review.csv', self.root / 'mod_dict.csv'
        header = ['English', 'Russian', 'Entries', 'Other_Russian', 'Also_In']
        own.write_text('Azala,Алаза,,Mod\nlevel,ярус,ruins,Mod\nlevel,этаж,house,Mod\n', encoding='utf-8')
        def write_review(*rows):
            write_csv(review, header, [dict(zip(header, row)) for row in rows])
        write_review(['Lost Ring', '', 1, '', ''])
        with self.assertRaisesRegex(ValueError, 'Lost Ring'):
            accept(review, own, 'Mod')
        write_review(['Lost Ring', 'Кольцо', 1, '', ''], ['AZALA', 'Другая', 1, '', ''], ['Bats', 'Мыши', 1, '', ''])
        self.assertEqual(accept(review, own, 'Mod'), 2)
        with own.open(encoding='utf-8', newline='') as handle:
            rows = list(csv.reader(handle))
        self.assertEqual([row[:2] for row in rows], [['Azala', 'Алаза'], ['Bats', 'Мыши'], ['level', 'ярус'], ['level', 'этаж'],
                                                     ['Lost Ring', 'Кольцо']])
        self.assertEqual(accept(review, own, 'Mod'), 0)
        self.assertIn('bats', known_terms(own))


if __name__ == '__main__':
    unittest.main()
