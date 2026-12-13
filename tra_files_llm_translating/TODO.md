# Translation TODO

Current target: InkGallery v1.5. See [README.md](README.md) for commands and workflow.

- [x] Prepare InkGallery glossary: 18 translated entries with context.
- [x] Prepare actor genders and source CSVs: 595 distinct TRA entries;
  three installer-only entries intentionally excluded.
- [x] Restore project virtual environment; all 266 offline tests pass (2026-11-11).
- [x] Run the full Codex/Sol/low/both translation: all 227 CSVs completed; no reported
  quota/time exhaustion. Request logs retained; actual remaining allowance unmeasured.
- [x] Export and reparse 26 draft TRA files; audit all 598 IDs, 595 translated
  entries, source metadata, shared translations, sound metadata and text validation.
  This real-output round trip supersedes the pending no-inference plumbing check.
- [x] Diagnose formatting failures: fix percentage/printf detection, clarify quote
  preservation and confirm three formerly rejected files pass with the new prompt.
- [x] Add [spell header templates](README.md#spell-header-templates) for full spell
  descriptions, with paired base-game examples and a keyword inventory.
- [x] Verify the two-entry mechanics dictionary in a live Sol 6.2 high
  [spell-message rerun](experiments/translate_verify/20261210-inkgallery-sol62-high-mechanics/REPORT.md).
- [x] Collect 268 BG1EE and SoD mechanics glossary candidates.
- [x] Review the [candidate glossary](reference/mechanics_glossary_decisions.csv) and
  add approved terms to `mechanics_dict.csv`.
- [x] Translate all 227 InkGallery scene-context CSVs
  with `gpt-6.2-sol` at `high` effort, both protagonist variants in one pass.
  Export and audit the 26 TRA files.
- [x] Review the repeated-phrase candidates, update both dictionaries and
  selectively retranslate 118 affected CSV groups. Verify all book titles
  in the revised export. [Revision report](reviews/InkGallery/20261213_GLOSSARY_REVISION.md)
- [ ] Review Russian output for meaning, omissions, gender, shared strings,
  glossary consistency and item statistics.
- [x] Review InkGallery's 13 spell bonus messages (`setup.tra` @97–@109): preserve
  bonuses, percentages and game terminology. All are already in `spell__*.csv`.
- [ ] Export editorially reviewed Russian TRA files, register Russian in the TP2, check coverage
  and review in game with both protagonist genders.
- [x] Refresh SESSION_HANDOFF.md to match the current preparation and results.

Later:

- [ ] Review a live translation of a mod with full spell descriptions. Check
  level, school, range, duration, casting time, area, saves, and mechanical values.
  InkGallery exercises 13 bonus-effect messages.
- [ ] Make Codex the bare CLI default, as requested; explicit options work now.
- [ ] Update general CLAUDE.md routing after completing the full translation cycle.
