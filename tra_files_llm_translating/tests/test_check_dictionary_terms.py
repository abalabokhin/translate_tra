from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from check_dictionary_terms import TermIndex, check


class DictionaryTermTests(unittest.TestCase):
    def setUp(self):
        self.index = TermIndex({
            'Candlekeep': [('Кендлкип', '')], 'Kalah': [('Калах', '')], 'Avariel': [('авариэль', '')],
            'Bane': [('Бейн', '')], 'Dwarf': [('дварф', '')], 'Shar': [('Шар', '')], 'Shar-Teel': [('Шар-Тил', '')],
            'Sharran': [('шарранин', 'feminine шарранка, plural шарране')]})

    def result(self, english, *russian):
        return dict(check(self.index, english, russian))

    def test_inflected_and_compound_forms_are_accepted(self):
        self.assertEqual(self.result('To Candlekeep, Kalah!', 'В Кендлкипе нет Калаха!'),
                         {'Candlekeep': 'ok', 'Kalah': 'ok'})
        self.assertEqual(self.result('the avariel', 'эльфы-авариэль'), {'Avariel': 'ok'})
        self.assertEqual(self.result('Two dwarves', 'Двух дварфов'), {'Dwarf': 'ok'})

    def test_another_spelling_is_reported_in_any_gender_variant(self):
        self.assertEqual(self.result('Candlekeep', 'Кэндлкип'), {'Candlekeep': 'missing'})
        self.assertEqual(self.result('Candlekeep', 'Кендлкип', 'Кэндлкип'), {'Candlekeep': 'missing'})

    def test_longest_term_wins_and_names_are_case_sensitive(self):
        self.assertEqual(self.result('Shar-Teel, the bane of my life', 'Шар-Тил, проклятие моё'), {'Shar-Teel': 'ok'})

    def test_longer_term_wins_even_if_it_starts_later(self):
        index = TermIndex({'the Five': [('Пятёрка', '')], 'Five Flagons': [('Пять графинов', '')]})
        self.assertEqual(index.find('Meet me at the Five Flagons.'), ['Five Flagons'])
        self.assertEqual(index.find('The Five drank at the Five Flagons.'), ['the Five', 'Five Flagons'])

    def test_form_from_the_comment_is_reported_separately(self):
        self.assertEqual(self.result('Sharran!', 'Шарранка!'), {'Sharran': 'other_form'})


if __name__ == '__main__':
    unittest.main()
