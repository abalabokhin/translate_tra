#!/usr/bin/env python3
"""Experiment: Codex reviews its own finished draft with the full dialogue. Not used in production.

The draft is the saved reply of an earlier `--method both` run, so the review is the only difference.
Accepts the options of translate_dialogs.py plus --draft-requests (the run folder with the replies).
"""
import glob
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import translate_dialogs as production  # noqa: E402

REVIEW_INSTRUCTION = (
    'A Russian draft of this dialogue already exists: draft_male and draft_female on each line. '
    'Act as a demanding Russian editor who also checks the translation. For each line, compare the '
    'draft with the English and with the rest of the dialogue, and look for real defects: '
    '(1) meaning: something lost, added, softened, narrowed or misread, a wrong referent, or an '
    'adjective or idiom with a different sense; '
    '(2) Russian: a calque, a sentence nobody would say aloud, a broken or incomplete sentence, '
    'wrong grammar, or an unclear pronoun; '
    '(3) voice: a register that does not fit the speaker; '
    '(4) gender, glossary terms and the translation rules. '
    'Rewrite every defective line completely. If a line has no real defect, return it EXACTLY as in '
    'the draft; do not change it for taste. Return complete male and female strings for every line. ')


class ReviewTranslator(production.DialogTranslator):
    draft_requests = None

    def _translate_rows(self, csv_content, rows, actor_info, dict_context, csv_file, standalone=False):
        prompt, schema = self._both_request(csv_content, rows, actor_info, dict_context, standalone)
        found = list(self.draft_requests.glob(f'*/*-{glob.escape(csv_file.stem)}-both/response.txt'))
        if len(found) != 1:
            raise ValueError(f'{csv_file.name}: expected one saved draft, found {len(found)}')
        draft = json.loads(found[0].read_text(encoding='utf-8'))
        self._parse_both(json.dumps(draft), rows)
        data = json.loads(prompt)
        data['instruction'] = REVIEW_INSTRUCTION + data['instruction']
        for line in data['dialogue']:
            if line['id'] in draft['translations']:
                pair = draft['translations'][line['id']]
                line['draft_male'], line['draft_female'] = pair['male'], pair['female']
        print(f'  Reviewing the draft ({len(rows)-1} lines)...', flush=True)
        return self._parse_both(self._call_model(json.dumps(data, ensure_ascii=False), schema, csv_file, 'review'), rows)


def main():
    argv = sys.argv[1:]
    i = argv.index('--draft-requests')
    ReviewTranslator.draft_requests = Path(argv[i + 1])
    del argv[i:i + 2]
    production.DialogTranslator = ReviewTranslator
    return production.main(argv)


if __name__ == '__main__':
    sys.exit(main())
