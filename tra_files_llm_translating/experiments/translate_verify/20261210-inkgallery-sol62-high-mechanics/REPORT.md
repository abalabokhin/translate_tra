# Mechanics glossary test on InkGallery spell messages

Reran all 13 spell bonus messages with `gpt-6.2-sol`, high effort, and both protagonist variants in one request. The run used the same source CSVs, general glossary, actor table, and output schema as the [previous Sol-high run](../20261210-inkgallery-sol62-high-spells/REPORT.md). The two affected requests gained a per-line mechanics glossary. The other 11 requests were byte-identical to their baseline prompts.

| Entry | English term | Previous Sol high | With mechanics glossary |
| --- | --- | --- | --- |
| `@101` | Lore | Получено +5 к знанию | Получено +5 к знанию легенд |
| `@102` | Missile Damage Resistance | Получено +5% сопротивления урону от снарядов | Получено +5% сопротивления метательному урону |

Both requested terms now match BG1EE terminology with natural inflection. The other 11 translations match the baseline verbatim. All 13 requests passed structural checks, retained their signed values and percentages, and produced the same impersonal wording for both protagonist variants. The export updates only `@97`–`@109` and preserves all 181 original `setup.tra` entry IDs and sound metadata. [Full comparison](comparison.csv) · [Verification](verification.json) · [TRA export](russian_tra/setup.tra)

This is one live repeat on short spell messages. Offline regression tests also check that an item receives matches from its `STATISTICS:` block and that the dictionary stays out of dialogue and item narrative. Live translations of full spell descriptions and item statistics were outside this test.

## Reproduce the translation

From the repository root, with the scoped glossary support in the translator:

```bash
spell_baseline=tra_files_llm_translating/experiments/translate_verify/20261210-inkgallery-sol62-high-spells
spell_mechanics=tra_files_llm_translating/experiments/translate_verify/20261210-inkgallery-sol62-high-mechanics
python3 -B tra_files_llm_translating/translate_dialogs.py "$spell_baseline/source" \
  --target "$spell_mechanics/rerun_russian_csv" --backend codex --model gpt-6.2-sol \
  --effort high --method both --actors work/InkGallery/actors.csv \
  --dictionary tra_files_llm_translating/dict.csv \
  --mechanics-dictionary tra_files_llm_translating/mechanics_dict.csv
```
