"""Test mechanics term extraction and review CSV generation with paired TRA fixtures."""

import csv
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

SCRIPTS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(SCRIPTS))
from collect_mechanics_glossary import Collector


class MechanicsCollectorTests(unittest.TestCase):
    def test_nested_terms_stay_separate_and_item_lore_is_out_of_scope(self):
        collector = Collector()
        with tempfile.TemporaryDirectory() as directory:
            en, ru = (Path(directory) / name for name in ('en.tra', 'ru.tra'))
            en.write_text('@1=~The ancient lore of this item.\n\nSTATISTICS:\n'
                          'Missile Damage Resistance: +15%\nDamage: 1d4 (piercing)~', encoding='utf-8')
            ru.write_text('@1=~Древние знания об этом предмете.\n\nПАРАМЕТРЫ:\n'
                          'Сопротивление метательному урону: +15%\nУрон: 1d4 (колющий)~',
                          encoding='utf-8')
            counts = collector.scan('BG1EE', en, ru)
        self.assertEqual(counts['paired item statistics'], 1)
        rows = {r['English'].casefold(): r for r in collector.rows()}
        self.assertNotIn('lore', rows)
        self.assertEqual(rows['missile damage resistance']['Russian'], 'сопротивление метательному урону')
        self.assertEqual(rows['missile damage']['Russian'], 'метательный урон')
        self.assertIn('метательному урону', rows['missile damage']['Observed forms'])
        self.assertEqual(rows['piercing']['Russian'], 'колющий')
        self.assertLess(list(rows).index('missile damage resistance'), list(rows).index('missile damage'))

    def test_reordered_item_fields_align_by_unique_number(self):
        collector = Collector()
        collector.item('STATISTICS:\nFighting Bonus: +1\nOther Bonus: +2',
                       'ПАРАМЕТРЫ:\nДругая добавка: +2\nБоевой бонус: +1', ('SoD', 2))
        result = {r['English']: r['Russian'] for r in collector.rows()}
        self.assertEqual(result['Fighting Bonus'], 'боевой бонус')
        self.assertEqual(result['Other Bonus'], 'другая добавка')

    def test_cli_merges_base_and_sod_sources_and_records_variants(self):
        en_item = 'STATISTICS:\nLore: +10'
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            en, ru, out = (root / name for name in ('en.tra', 'ru.tra', 'review.csv'))
            en.write_text(f'@1=~{en_item}~', encoding='utf-8')
            ru.write_text('@1=~ПАРАМЕТРЫ:\nЗнание легенд: +10~', encoding='utf-8')
            sod = root / 'sod_rus' / 'sodrus' / 'tra'
            sod.mkdir(parents=True)
            (sod / 'sod-english.tra').write_text(
                f'@34000=~{en_item}~\n'
                '@34001=~(Evocation)\nLevel: 1\nRange: Touch\nDuration: Instant\nCasting Time: 2\n'
                'Area of Effect: 5-ft. cone\nSaving Throw: None\n\nThe target takes fire damage.~',
                encoding='utf-8')
            (sod / 'sod-russian.tra').write_text(
                '@34000=~ПАРАМЕТРЫ:\nЗнание: +10~\n'
                '@34001=~(Проявление)\nУровень: 1\nДистанция: прикосновение\nДлительность: мгновенно\n'
                'Время чтения: 2\nЗона действия: 5-футовый конус\nСпасбросок: нет\n\n'
                'Цель получает огненный урон.~', encoding='utf-8')
            command = [sys.executable, '-B', str(SCRIPTS / 'collect_mechanics_glossary.py'),
                       '--bg1-english', str(en), '--bg1-russian', str(ru),
                       '--sod-dir', str(root / 'sod_rus'), '--output', str(out)]
            subprocess.run(command, check=True, capture_output=True, text=True)
            with out.open(encoding='utf-8', newline='') as handle:
                rows = {r['English']: r for r in csv.DictReader(handle)}
        self.assertEqual(rows['Lore']['Status'], 'Ambiguous')
        self.assertEqual(rows['Lore']['References'], 'BG1EE:@1 SoD:@34000')
        self.assertIn('знание легенд', rows['Lore']['Observed forms'])
        self.assertEqual(rows['Evocation']['Russian'], 'проявление')
        self.assertEqual(rows['Cone']['Russian'], 'конус')
        self.assertEqual(rows['Fire Damage']['Russian'], 'огненный урон')


if __name__ == '__main__':
    unittest.main()
