# InkGallery spell messages with Sol 6.2 high

Ran the standard Codex translation pipeline with `gpt-6.2-sol`, high effort, and both protagonist variants in one request. The input was all 13 InkGallery v1.5 spell CSVs from the scene-context extraction, with the current glossary and actor table.

All 13 requests completed in 75 seconds of summed request time. All gains kept their sign, value, percentage marker where present, and intended effect. Both protagonist variants received the same impersonal notification. The export changed only `setup.tra` entries `@97`–`@109` and preserved all 181 entry IDs and sound references. [Translations](comparison.csv) · [Export](russian_tra/setup.tra) · [Verification](verification.json)

Twelve messages match the existing Sol 6.2 low scene-context draft verbatim. The high-effort run used the plural `к спасброскам против заклинаний` at `@106`, where the low draft uses singular `к спасброску против заклинаний`. Both refer to the same saving-throw category.

Two messages use looser terminology than the bundled BG1EE Russian string table. At `@101`, the translation uses `знание` for *Lore*. The game labels that stat `Знание легенд` at strrefs 9459 and 14008. At `@102`, the translation uses `сопротивление урону от снарядов` for *Missile Damage Resistance*. The table labels it `Сопротивление метательному урону` at strref 14082. Both runs used the same wording for these two messages. [BG1EE Russian reference](../../../reference/bgee.tra)

The installer supplies these strings as names of spell bonus effects. The two other SPL resources have empty names. The saved prompts contain zero spell header examples. Testing live retrieval and translation of a full spell description requires a source with a structured spell header.

## Reproduce

Run from the repository root. The source snapshots and original request records are saved in this directory.

```bash
spell_run=tra_files_llm_translating/experiments/translate_verify/20261210-inkgallery-sol62-high-spells
python3 -B tra_files_llm_translating/translate_dialogs.py "$spell_run/source" \
  --target "$spell_run/rerun_russian_csv" --backend codex --model gpt-6.2-sol \
  --effort high --method both --actors work/InkGallery/actors.csv \
  --dictionary tra_files_llm_translating/dict.csv
```
