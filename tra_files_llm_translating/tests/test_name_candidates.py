"""Broad glossary candidate rules, comparison with translations, and the review report."""
import contextlib
import csv
import io
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(SCRIPTS))
import collect_english_names as collector
from name_candidates import candidates, load_translations, similar_names


def found(*texts, translations=None):
    entries = {('a.tra', number): [text] for number, text in enumerate(texts, 1)}
    result = candidates(entries, {('a.tra', number): [text] for number, text in (translations or {}).items()})
    return {item['word']: set(item['reasons']) for item in result.values()}


class CandidateRuleTests(unittest.TestCase):
    def test_rare_lowercase_words_are_found_without_inflections_and_sounds(self):
        words = found('She ate onigiri with the sohei, singin and amazin, aaaargh hahahaha.')
        self.assertIn('rare lowercase word', words['onigiri'])
        self.assertIn('sohei', words)
        self.assertFalse({'singin', 'amazin', 'aaaargh', 'hahahaha', 'ate'} & set(words))

    def test_foreign_phrases_stay_whole(self):
        words = found('Kirei na keshiki... What a view.', 'mizu to iki o arigatou')
        self.assertIn('foreign phrase', words['Kirei na keshiki'])
        self.assertIn('foreign phrase', words['mizu to iki o arigatou'])

    def test_one_off_titles_and_names_need_no_known_anchor(self):
        words = found('Ring of Many Arts', 'Silent Emasculator +3', 'He joined the Shadow Thieves once.',
                      'House of the Bleeding Rose. I should go.', 'To the Nine Hells with you!')
        self.assertIn('title line', words['Ring of Many Arts'])
        self.assertIn('Silent Emasculator', words)
        self.assertIn('capitalized phrase', words['Shadow Thieves'])
        self.assertIn('House of the Bleeding Rose', words)
        self.assertIn('Nine Hells', words)

    def test_common_word_used_as_a_name_and_hyphenated_name(self):
        words = found('They came from Wa by sea.', 'Thank you, Ninjin-sama.', 'I saw the Door. The door was shut.')
        self.assertIn('capitalized word', words['Wa'])
        self.assertIn('hyphenated name', words['Ninjin-sama'])
        self.assertNotIn('Door', words)

    def test_game_tokens_are_not_candidates(self):
        self.assertEqual(found('Hello <CHARNAME>, <PRO_SIRMAAM>.'), {})

    def test_text_kept_by_another_translation_is_a_candidate(self):
        text = 'The kappa told me: Shi no me.'
        self.assertNotIn('Shi no me', found(text))
        words = found(text, translations={1: 'Ten kappa powiedzial mi: Shi no me.'})
        self.assertIn('unchanged in another translation', words['kappa'])
        self.assertIn('unchanged in another translation', words['Shi no me'])

    def test_similar_names_find_misspellings_but_not_related_words(self):
        self.assertEqual(similar_names('Liira', {'LLIIRA', 'BHAAL'}), ['LLIIRA'])
        self.assertEqual(similar_names('Bhaalist', {'BHAALISTS'}), [])


class CollectionTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)

    def write(self, folder, text):
        (self.root / folder).mkdir()
        (self.root / folder / 'a.tra').write_text(text, encoding='utf-8')
        return self.root / folder

    def collect(self, *args, **kwargs):
        with contextlib.redirect_stdout(io.StringIO()):
            return collector.collect_fantasy_names_from_tra_files(*args, **kwargs)

    def test_sibling_translations_are_detected_and_other_scripts_skipped(self):
        english = self.write('english', '@1=~I saw a kappa there.~')
        polish = self.write('polish', '@1=~Widzialem tam kappa.~')
        self.write('russian', '@1=~Я видел там каппу.~')
        used, texts = load_translations([str(english / 'a.tra')])
        self.assertEqual(used, [polish])
        self.assertEqual(list(texts.values()), [['Widzialem tam kappa.']])
        self.assertIn('kappa', self.collect(str(english)))
        self.assertNotIn('kappa', self.collect(str(english), translation_folders=[]))

    def test_collection_works_without_other_translations(self):
        english = self.write('english', '@1=~She ate onigiri.~')
        self.assertEqual(self.collect(str(english)), ['onigiri'])

    def test_missing_explicit_translation_folder_is_an_error(self):
        english = self.write('english', '@1=~She ate onigiri.~')
        with self.assertRaises(ValueError):
            self.collect(str(english), translation_folders=[str(self.root / 'absent')])

    def test_report_explains_candidates_and_flags_misspelled_names(self):
        english = self.write('english', '@1=~We pray to Zyxxara.~\n@2=~We pray to Zyxara and eat onigiri.~')
        dictionary, report = self.root / 'dict.csv', self.root / 'report.csv'
        dictionary.write_text('Zyxxara,Зиксара,Goddess,Base\n', encoding='utf-8')
        self.collect(str(english), str(dictionary), 'Mod', report=str(report))
        with report.open(encoding='utf-8', newline='') as handle:
            rows = {row['English']: row for row in csv.DictReader(handle)}
        self.assertEqual(rows['Zyxara']['Note'], 'Possible misspelling of ZYXXARA')
        self.assertEqual(rows['Zyxara']['Source references'], 'a.tra@2')
        self.assertEqual(rows['onigiri']['Reasons'], 'rare lowercase word')
        self.assertEqual(rows['onigiri']['Note'], '')
        self.assertIn('eat onigiri', rows['onigiri']['Example'])


if __name__ == '__main__':
    unittest.main()
