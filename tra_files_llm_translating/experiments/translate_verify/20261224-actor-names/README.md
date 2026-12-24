# Live test: speaker names in the prompt

**Status (2026-12-24): not finished.** 11 of 48 dialogue translations were saved before the
Codex usage limit. There is no result yet, and the mod drafts are unchanged.

## Question

Does Codex translate better when the request says who is speaking? Requests used to have only
`"L#NOONJ": MALE`. Now they also have the character's name and `dict.csv` rows (Russian name,
description, people described through the character). Before the change, at least one speaker's
description was missing in 64 of 80 Dendjelion dialogues and 28 of 50 Orra dialogues.

## Setup

- `source/`: 8 dialogues (6 Dendjelion, 2 Orra) in which a speaker's description was missing.
- `actors/without_names.csv` and `actors/with_names.csv`: the only difference between the variants.
  The first also lacks the genders of base-game speakers that the new extraction adds.
- `without/1..3`, `with/1..3`: three repeats of each variant, with request evidence in `_requests/`.
- Defaults: Codex, `gpt-6.2-sol`, effort `high`, method `both`.

## TODO: continue on any PC

Needs: this repository, the Python environment ([setup](../../../README.md#preparation-python-environment-and-tools))
and a logged-in `codex` CLI (0.179.0 was used). Run from `tra_files_llm_translating`; on Windows
use `python` and set `$env:PYTHONUTF8 = '1'`.

1. Do not change `dict.csv`, `TRANSLATION_RULES` or the prompt until the test is finished:
   both variants must differ only in the actor file. If they have changed, move the old
   outputs away and run all 48 again.
2. Run `python3 experiments/translate_verify/20261224-actor-names/run_test.py`. It skips finished
   dialogues and stops at a usage limit; run it again after the reset. Run it on one PC at a time.
3. `python3 experiments/translate_verify/20261224-actor-names/compare.py make`, then judge every
   line in `blind.txt` (meaning, natural Russian, the character's voice, gender) without looking
   at the key. Save the verdicts as `blind_verdicts.json`, then run `compare.py score`.
   Claude judges the lines; do not ask the user to check them.
4. Write the result here and in the handoff. Earlier repeats of the same prompt also differ from
   each other, so a small difference is not evidence.
5. If names help: suggest retranslating the affected dialogues to the user. If they do not: tell
   the user and decide together whether to keep the change.
6. Separate later test: personality and manner of speech in the characters' `dict.csv` comments.
