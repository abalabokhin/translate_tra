# InkGallery v1.5 Sol high draft and glossary revision

The complete draft used `gpt-6.2-sol` at `high` effort with both protagonist
variants in one request and the existing scene-context CSVs. The glossary
revision selectively refreshed that draft. Both exports cover 595 eligible
entries in 26 TRA files, with the three installer-only strings in English.
The audits verified CSV coverage, TRA IDs, both text variants and sound
metadata.

| Pass | CSV groups | Accepted model responses | Input tokens in accepted responses |
| --- | ---: | ---: | ---: |
| Full Sol high draft | 227 | 147 | 2,547,819 |
| Selective glossary revision | 118 | 48 | 864,368 |

The full draft and its audit are available alongside the revised version.
The audits retain local request provenance. The versioned artifacts are the
translated CSVs, TRA exports and audit summaries. [Full export](../../../work/InkGallery/russian_tra_sol62_high) ·
[Full audit](../../../work/InkGallery/russian_csv_sol62_high/_completion_audit.json) ·
[Revised export](../../../work/InkGallery/russian_tra_sol62_high_reviewed) ·
[Revision audit](../../../work/InkGallery/russian_csv_sol62_high_reviewed/_completion_audit.json)

## Glossary preparation

The rare-word pass missed complete titles formed from common words. The
collector now proposes complete capitalized phrases seen in at least two
distinct TRA entries. Lowercase connectors and ampersands can appear inside a
phrase. Repetitions within one entry and its gender variants count once.
Reference counts help reviewers identify names that need to stay consistent.
InkGallery assigns its book titles to creature display-name fields, which are
also used for ordinary labels.

The collector proposed 38 new phrases with source references. It found all
11 missing book titles. `The Waves of Flesheaters` already had an entry. The
review checked the phrases in context and used paired English and Russian
BG2EE strings for established names, including «Волшебники в Рясах»,
«Чин Йи» and «Шоу Лунг». The final decisions were 7 BG2EE terms, 23
InkGallery terms, 3 mechanics terms and 5 discards. The general dictionary
also received the confirmed journal alias `Tale of Eight-Legged Strider`.
`Hero of Baldur's Gate` stays contextual. The standalone «Ярость» and the
character name «Маэстро» already worked in the draft, so their broad phrase
candidates were discarded. [Review CSV](../../../work/InkGallery/dictionary_candidates_repeated_phrases.csv)

For a new mod, collect and review candidates before translating. Use the
base game's paired strings to establish canonical wording, assign each
approved term to the appropriate dictionary, and give verified aliases
the same Russian form. Review display names, catalogue entries and journals
together. A good translation within each file can still produce inconsistent
titles across files.

## Selective retranslation

Comparing the effective glossary hints in the male and female source variants
identified 118 affected CSV groups. The remaining 109 were copied byte for
byte. Copies of the same physical TRA string were processed together so the
normal translator could reuse one validated pair across their CSVs. This
reduced the revision to 48 model responses, including two saved replies
recovered after reconnects and passed through the usual validation. Fresh
requests covered complete affected groups, so the revision changed 174
exported text pairs overall. A glossary diff is a way to select groups for
retranslation. The current `--resume` flag skips existing CSVs by filename,
so selective refreshes need a fresh target seeded with the unaffected CSVs.

The revised export uses the approved display and catalogue title for all 12
books. The 11 books with journal entries also match there. The audit checked
the three new mechanics terms in six places and spot-checked approved names.
All 286 offline tests passed.

## Editorial status

A review of 46 entries in the initial Sol high export included the existing
23-check rubric. It passed 21 of the 23 checks, compared with 19 for the
earlier low-effort scene-context draft. The glossary revision verified title
consistency and targeted terminology. A fresh general language review,
Russian language registration in the TP2 and in-game checks remain open.
[Rubric](../../experiments/translate_verify/20261210-inkgallery-paired-review/rubric.tsv)
