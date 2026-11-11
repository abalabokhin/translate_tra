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
- [ ] Review Russian output for meaning, omissions, gender, shared strings,
  glossary consistency and item statistics.
- [ ] Review InkGallery's 13 spell bonus messages (`setup.tra` @97–@109): preserve
  bonuses, percentages and game terminology. All are already in `spell__*.csv`.
- [ ] Export editorially reviewed Russian TRA files, register Russian in the TP2, check coverage
  and review in game with both protagonist genders.
- [x] Refresh SESSION_HANDOFF.md to match the current preparation and results.

Later:

- [ ] Add spell-description guidance and reference templates, analogous to item
  support, before translating a mod with actual spell descriptions. Review level,
  school, range, duration, casting time, area, saving throws and mechanical values.
  InkGallery installs 15 SPL resources: 13 named bonus effects and two with empty
  names; its installer supplies no spell descriptions, so this work can wait.
- [ ] Make Codex the bare CLI default, as requested; explicit options work now.
- [ ] Update general CLAUDE.md routing after completing the full translation cycle.
