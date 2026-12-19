# Dendjelion interjection context trial — 2026-12-18

The extraction used Dendjelion v2.1, the 212 clean IWDEE D exports supplied in
`reference/iwdee_d`, the IWDEE CRE references, and the local localization pair
`../IWDEE-russian/iwdeetra/tra/dialog-eng-sil.tra` and `rec.tra`. The actor
snapshot includes reviewed CRE/name matches for Mirek, Icasaracht and Norlinor.
The general and mechanics glossaries were the existing repository versions.
The mod's new glossary still needs its normal review before full translation.

The same ANTLR listener parsed the reference D and mod D files. The full
extraction attached context to all 29 interjections, with 214 read-only rows,
no missing states or reference text, and 1,191 eligible physical TRA entries
out of 1,192 source entries. The original installer-only entry stays in English.
[Extraction audit](extraction_audit.json)

Two live requests used `gpt-6.2-sol`, explicit `high` effort and the `both`
method. The following are the original mixed inputs and model outputs.

| Interjection | New lines | Existing context rows | Request time |
| --- | ---: | ---: | ---: |
| DWEENOG:0, [source](source/L%23DENDJJ_dialogue_42.csv), [translation](translated/L%23DENDJJ_dialogue_42.csv) | 7 | 9 | 26.443 s |
| DNORLINO:0, [source](source/L%23DENDJJ_dialogue_50.csv), [translation](translated/L%23DENDJJ_dialogue_50.csv) | 1 | 5 | 23.409 s |

The schema and reply IDs matched the eight editable rows exactly, and the
translated CSVs preserved every source column and all 14 existing Russian
rows. A separate real TRA export changed only `L#DENDJJ.TRA:@712–718` and
`@727`, preserving all 1,192 source IDs and sound references. The original mod
source was used read-only. [Translation audit](translation_audit.json) ·
[Saved requests](requests/codex-h5r3rn54)

The Weenog response uses the established name «Виног» and reproduces his
unusual speech, including «Виног такое не любить». The Norlinor response uses
«Осквернитель...?», which echoes the existing Russian wording «осквернить»
and «осквернителям», and retains the male/female protagonist distinction.
These two requests check context integration and structural consistency.
A comparative language-quality evaluation and full glossary/editorial review
remain open.

To repeat the translation of the frozen source CSVs from the repository root,
choose a fresh target and request directory:

```bash
trial=tra_files_llm_translating/experiments/translate_verify/20261218-dendjelion-interjection-context
venv/bin/python -B -u tra_files_llm_translating/translate_dialogs.py "$trial/source" \
  --target "$trial/translated_repeat" --requests-dir "$trial/requests_repeat" \
  --backend codex --model gpt-6.2-sol --effort high --method both \
  --actors "$trial/actors.csv" --dictionary tra_files_llm_translating/dict.csv
```
