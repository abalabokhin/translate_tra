# Astra 6.3 medium and high against Sol 6.2 high

**Finished 2026-12-26. Astra `high` is better than Sol high on dialogue; Astra `medium` has a small,
inconclusive lead.** Production defaults are unchanged.

| Against Sol 6.2 high | Astra medium | Astra high |
| --- | ---: | ---: |
| Astra better | 36 | 45 |
| Sol better | 18 | 11 |
| Equally good | 566 | 569 |
| Identical text | 217 | 212 |
| Major errors, Sol / Astra | 4 / 2 | 3 / 0 |
| Each source line once, Astra : Sol | 21 : 11 (p = 0.11) | 32 : 6 (p < 0.001) |
| Per repeat, Astra : Sol | 11:5, 12:5, 13:8 | 17:4, 11:1, 17:6 |

## Setup

- The 8 dialogues of [20261224-actor-names](../20261224-actor-names/README.md) (6 Dendjelion,
  2 Orra), three repeats, `actors/with_names.csv`, method `both`.
- Sol 6.2 high: the saved `with/1..3` of that test, not rerun.
- Astra: `gpt-6.3-astra`, output and request evidence in `astra_medium/` and `astra_high/`.
- All prompts are identical. All 48 Astra requests passed validation on the first attempt.

## What differs

- Dendjelion's "sack" joke: Sol wrote the literal «мешок» in repeats 1 and 3, Astra never did.
- Sol more often has calques and clumsy sentences, and once turned the death of the man Noon killed
  into Noon's own loss («его брата мы тоже потеряли»). Astra medium did that once too.
- Astra high's 11 losses are all minor, for example «а с жрецами», «Ещё как сам!», «с кое-какими вещами».
- One of Sol's major errors, a masculine male variant of "I'm a woman", is in a line only a female
  Player1 sees.

## Usage, ChatGPT Plus

| 24 requests | Astra medium | Astra high | Sol high |
| --- | ---: | ---: | ---: |
| Five-hour window used | 37% | 41% | about 21% (estimate) |
| Weekly limit used | 6% | 7% | about 3% (estimate) |
| **Requests like these per window** | **about 65** | **about 59** | **about 115** (105-130) |
| Request seconds, summed | 1,311 | 1,724 | 1,374 |
| Input tokens (cached) | 500,039 (0) | 499,161 (0) | 547,468 (90,880) |
| Output tokens | 60,250 | 80,831 | 64,607 |
| of which reasoning | 384 | 20,906 | 4,636 |

Astra was measured with `account/rateLimits/read` of `codex app-server`, which uses no requests; the
window opened with the medium run. Sol is estimated from the December Codex logs: about 1.9 credits of
tokens per percentage point (20 windows, OpenAI's credit rates), 1.6-1.8 credits per request here.

## Limits

Claude subagents judged the pairs blind, three per effort, one judge per pair; no human review. They
saw the prompt and A/B text without model names. Different judges scored medium and high, and the two
were not compared directly, so high over medium is likely but not proven. The test covers dialogue from
two mods, with no items, spells or scripts.

## Files

`run_test.py [effort]` translates what is missing. `compare.py make|score [effort]` writes the blind
sheet and counts verdicts. `blind_<effort>.txt`, `_key.json`, `_verdicts.json`, `_reasons.json` (why
each side was preferred).
