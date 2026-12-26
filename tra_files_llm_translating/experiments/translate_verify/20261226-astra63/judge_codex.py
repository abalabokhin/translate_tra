"""Second blind judge for one comparison: Sol 6.2 high through Codex, one request per dialogue.

    python judge_codex.py NAME     reads blind_NAME.txt, writes blind_NAME_sol_verdicts.json and _sol_reasons.json
Finished dialogues are kept in judge_sol_NAME/ and not sent again. The key is never read.
"""
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2]))
import codex_backend  # noqa: E402

codex_backend.CLI_INSTRUCTION = ('Judge using only the supplied text. Do not use tools, inspect files, browse or '
                                 'delegate. Return only the JSON required by the output schema.\n\n')
RULES = """You are a demanding bilingual editor (English to Russian) of Infinity Engine game dialogue. Judge pairs
of Russian translations blind. You get the original translation request (rules, speakers with gender, glossary, the
full English dialogue in order) and then the pairs. Pair format: `#number dialogue actor: English`, then ` A ...` and
` B ...`; `[F: ...]` is the variant for a female Player1, otherwise it equals the male one. The same English line may
occur in several pairs; judge each pair on its own. A/B sides are random per pair.
Verdict "A" or "B" only if that side is concretely better, else it is a tie. Concrete means: meaning lost, added or
misread, wrong referent; wrong gender or agreement; glossary or prompt rule broken (including the rule about «люди» and
«человек»); calque, broken or clearly unnatural Russian; register or voice clearly wrong for the speaker. Mere taste,
synonyms, word order and punctuation are ties. If both have defects, choose the side with the less serious one. Expect
many ties. severity: major = wrong meaning, gender, glossary or broken Russian; minor = the rest.
Judge every pair. Return only the pairs that are not ties, each with a short reason, and `judged`, the number of pairs read."""
ITEM = {'number': {'type': 'integer'}, 'better': {'type': 'string', 'enum': ['A', 'B']},
        'severity': {'type': 'string', 'enum': ['major', 'minor']}, 'why': {'type': 'string'}}
SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['judged', 'preferences'], 'properties': {
    'judged': {'type': 'integer'}, 'preferences': {'type': 'array', 'items': {
        'type': 'object', 'additionalProperties': False, 'required': list(ITEM), 'properties': ITEM}}}}


def main():
    name = sys.argv[1]
    groups = defaultdict(dict)
    for block in re.split(r'(?m)^(?=#\d+ )', (HERE / f'blind_{name}.txt').read_text(encoding='utf-8')):
        if block:
            number, stem = block.split()[:2]
            groups[stem][number[1:]] = block

    def judge(stem):
        out = HERE / f'judge_sol_{name}' / stem
        if not (out / 'response.txt').is_file():
            request, = (HERE / 'astra_high' / '1' / '_requests').glob(f'*/*-{stem}-both/prompt.txt')
            user = f"ORIGINAL REQUEST:\n{request.read_text(encoding='utf-8')}\n\nPAIRS:\n{''.join(groups[stem].values())}"
            record, _ = codex_backend.run_cli('codex', 'gpt-6.2-sol', RULES, user, SCHEMA, out, effort='high')
            print(stem, record['status'], record['error'] or '', round(record['wall_seconds']), flush=True)
            if record['status'] != 'completed':
                return None
        return json.loads((out / 'response.txt').read_text(encoding='utf-8'))

    with ThreadPoolExecutor(4) as pool:
        replies = dict(zip(groups, pool.map(judge, groups)))
    verdicts, reasons = {}, {}
    for stem, reply in replies.items():
        if reply is None:
            sys.exit('Not finished; run again.')
        chosen = {str(p['number']): p for p in reply['preferences']}
        if not chosen.keys() <= groups[stem].keys() or reply['judged'] != len(groups[stem]):
            print(f"Check {stem}: judged {reply['judged']} of {len(groups[stem])}, unknown {chosen.keys() - groups[stem].keys()}")
        for number in groups[stem]:
            p = chosen.get(number)
            verdicts[number] = p['better'] if p else '='
            reasons[number] = {'v': verdicts[number], 'severity': p['severity'] if p else '', 'why': p['why'] if p else ''}
    for suffix, value in (('verdicts', verdicts), ('reasons', reasons)):
        (HERE / f'blind_{name}_sol_{suffix}.json').write_text(json.dumps(value, ensure_ascii=False, indent=1), encoding='utf-8')
    print('Finished', len(verdicts))


if __name__ == '__main__':
    main()
