# Live test: speaker names in the prompt

**Finished 2026-12-24. No measurable difference:** in the blind comparison, 18 lines were better
with names, 20 better without, and 168 equally good. The mod drafts are unchanged.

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

## Result

All 48 dialogues were translated; none was rejected. Of 837 line pairs, 613 differ and 224 are
identical. Claude judged the 206 changed pairs of repeat 1 blind (`blind.txt`,
`blind_verdicts.json`, `blind_key.json`); repeats 2 and 3 were not judged line by line.

| Dialogue | With names better | Without names better |
| --- | --- | --- |
| L#DENDJJ_dialogue_15 | 3 | 2 |
| L#DENDJJ_dialogue_19 | 2 | 6 |
| L#DENDJJ_dialogue_33 | 1 | 2 |
| L#NOONJ_dialogue_57 | 1 | 3 |
| L#NOONJ_dialogue_59 | 3 | 0 |
| L#NOONJ_dialogue_80 | 2 | 4 |
| L#ORRAJ_dialogue_8 | 3 | 1 |
| L#ORRA_dialogue_1 | 3 | 2 |
| **Total** | **18** | **20** |

Checked in all three repeats:

- Names: the same Russian forms on both sides, all correct. Codex already got every spoken name
  from the glossary.
- Gender of Dendjelion, Noon and Orra: no wrong forms found on either side.
- Dendjelion's rough speech: 30-48 colloquial words per repeat with names, 32-38 without; the
  ranges overlap.
- Size: about 80 more input tokens per request (22,811 instead of 22,728).

Reading: the text of a dialogue already shows Codex who is speaking and how. The present
descriptions ("Male halfling blackguard") add facts but nothing about manner of speech. The test
covers main characters only; it does not show whether names help minor speakers.

## Repeat or extend

From `tra_files_llm_translating`: `run_test.py` translates what is missing, `compare.py make` writes
the blind list, `compare.py score` counts the verdicts.
