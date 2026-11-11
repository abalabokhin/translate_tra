"""Revalidate InkGallery's saved replies without making any model requests.

Run from any directory after the active translation batch stops. Original replies
remain in _requests; the report records the exact replayed reply's hash. Replies
that still fail validation are left for a subsequent translation run.
"""
import csv
import hashlib
import json
from pathlib import Path
import sys
from unittest.mock import patch

REPO = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO / 'tra_files_llm_translating'))
from translate_dialogs import DialogTranslator
from translation_common import merge_dialogue_rows


def main():
    work = REPO / 'work/InkGallery'
    target = work / 'russian_csv'
    translator = DialogTranslator(
        str(work / 'english_csv'), str(target),
        actors_file=str(work / 'actors.csv'),
        dict_file=str(REPO / 'tra_files_llm_translating/dict.csv'),
        backend='codex', model='gpt-6.1-sol', effort='low', method='both')
    report = []
    for rejected in sorted(target.glob('*.both.rejected.txt')):
        source = work / 'english_csv' / (rejected.name.removesuffix('.both.rejected.txt') + '.csv')
        raw = rejected.read_text(encoding='utf-8')
        entry = {'file': source.name, 'reply_sha256': hashlib.sha256(raw.encode()).hexdigest()}
        with source.open(encoding='utf-8', newline='') as stream:
            rows, _ = merge_dialogue_rows(list(csv.reader(stream)))
        try:
            translator._parse_both(raw, rows)
        except ValueError as exc:
            entry.update(status='still_rejected', error=str(exc))
        else:
            # Exercise the normal parser, shared-string merge and CSV writer.
            # Intercept the model call: no CLI, HTTP or inference is performed.
            with patch.object(translator, '_call_model', return_value=raw):
                translator.translate_dialog_file(source)
            entry['status'] = 'recovered_without_inference'
        report.append(entry)
        print(source.name, entry['status'], entry.get('error', ''))
    output = target / '_saved_reply_revalidation.json'
    output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
