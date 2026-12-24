# «Люди» and «человек» for people in general — 2026-12-24

The setting has many races, so «люди» and «человек» point at the human race. The user
asked to avoid them for people in general and to keep them for actual humans.

## Audit

Editable strings with «люди», «человек» or their derivatives in the current drafts
([all 93 rows](affected_before.csv)):

| Mod | Strings | CSVs |
| --- | ---: | ---: |
| InkGallery | 15 | 11 |
| Dendjelion | 43 | 23 |
| Orra | 35 | 15 |

Most mean people in general. BG1EE already follows the convention: 603 of its strings
have the English "people", and 29 of those use «люди». The same counts are 1188 and 310
in BG2EE, 433 and 148 in IWDEE, 615 and 270 in SoD. These are word searches, so a few
of the hits are real humans.

## Rule

One paragraph was added to `TRANSLATION_RULES` after the idiom rules. It limits the words
to humans as such and gives natural replacements with examples. It also forbids mechanical
substitution of «народ», «существа» and «личности».

## Pilot

Six complete dialogues, `gpt-6.2-sol`, `high`, both genders in one pass. All six requests
passed validation on the first attempt. [Output](pilot) · [requests](pilot_requests)

| Mod | Editable strings | With the words, draft | With the words, pilot |
| --- | ---: | ---: | ---: |
| Orra (3 dialogues) | 56 | 8 | 3 |
| Dendjelion (2) | 86 | 12 | 0 |
| InkGallery (1) | 25 | 2 | 0 |

The three remaining Orra strings are "human architecture", "human skin" and monsters that
"look like normal people".

The drafts were made with earlier prompts, so the pilot also includes other prompt
changes: engine tags for Orra, engine tags and idioms for Dendjelion. The held-out test
below isolates the rule.

## Held-out test

26 BG1EE strings, selected at random and sent as standalone text, with the current prompt
and with the same prompt without the new paragraph. One run each.
[Source](heldout_source) · [with the rule](heldout_rule) ·
[without](heldout_without_rule) · [BG1EE Russian](heldout_key.csv)

| English | Strings | Use the words without the rule | Use the words with the rule |
| --- | ---: | ---: | ---: |
| human, humanity | 14 | 13 | 14 |
| people, person, man | 12 | 7 | 0 |

The 14th "human" string without the rule used «людишек», which the search does not count.
Dendjelion @29 "Monster, animals, men" also kept «люди» ([output](men_contrast)).

## Wording to watch

- Noon @188 "A man of a keen mind" became the fragment «Острого ума.»
- @17971 "so many different people" became «путниками», which is narrower than the source.
- @5783 «толстых людей» is flatter than «толстых людишек» from the run without the rule.

## Applied to the drafts

The other 43 affected dialogues were retranslated with the same settings; all requests
passed ([output](retranslation) · [requests](retranslation_requests)). A full
retranslation also rewrites strings without these words (137 of 167 male strings in the
pilot), so only the affected lines were copied to the draft CSVs, and the TRA files were
rebuilt. [All 93 lines before and after](affected_after.csv)

| Result | Strings |
| --- | ---: |
| Replaced | 89 |
| Kept, the source means humans | 4 |

Exactly 89 TRA entries changed, and the entry IDs are the same. For the scimitar
(`setup.tra` @75) only the story paragraph was replaced; the statistics block is unchanged.
Four replaced lines (Dendjelion @304 and @20, Noon @94, InkGallery `l#igsta.tra` @76) come
from the first repeat below, because the first retranslation worded them badly.

## Attempts to improve the weak lines

Five affected dialogues and the 26 held-out strings, three repeats of each variant
([outputs, requests and verdicts](repeats)). «Люди» for people in general never appeared.

| Variant | Requests | Result |
| --- | ---: | --- |
| Current rule | 18 | Baseline. The same line is good in one repeat and weak in another |
| Longer rule: invent no referent, keep adjectives, no fragments | 18 | Not better, removed |
| Current rule, then Sol reviews its own dialogue | 36 | Not worth the cost, not added |

The longer rule still invented referents («Опоил и того и другого», «с таким спутником») and
softened "wretched" in all three repeats.

The review ([script](../../run_codex_review.py)) changed 130 of 564 strings. An assistant
compared them blind: 54 better, 16 worse, 60 no real difference. It doubles the requests, most
gains are small, "wretched man" stayed wrong in all three repeats and @304 got worse in all
three. The user had already seen little gain from a review with Sol 6.2. Do not repeat it
without a new idea.

## Latin letters inside Russian words

The review wrote «Опaивал» with a Latin "a", and the Dendjelion draft had «Кулдаharу». The
validator accepted both. The translator now corrects look-alike letters itself and rejects
other mixed words (`fix_mixed_alphabet`). Replayed over all saved Codex replies (17,447
strings), it corrects 16 strings and rejects 3, all of them real defects. The base game texts
have no such words, and the current drafts have none left.
