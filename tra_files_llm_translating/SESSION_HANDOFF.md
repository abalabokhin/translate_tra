# Session handoff — start here

Current state, open items and standing decisions. Commands and details are in
[README.md](README.md). Replace outdated text here instead of adding a new dated
section. The full earlier log is in git:
`git show 7786ca09:tra_files_llm_translating/SESSION_HANDOFF.md`.

## Current state — 2027-01-01

**Workflow.** Follow the [seven steps](README.md#complete-mod-routine-and-readiness-audit--2026-11-07), including
[step 4b](README.md#4b-prepare-the-mods-own-dictionary-and-its-quest-names): the per-mod dictionary with the quest names.
Translation uses Codex, `gpt-6.3-astra`, `high` effort and both protagonist variants
in one pass. These are the defaults of `translate_dialogs.py`. The user
chose Astra on 2026-12-26 and wants no more model tests. The drafts below were made with Sol 6.2 high.
A ChatGPT Plus five-hour window fits about 59 Astra high requests (115 with Sol high).

**Environment.** Work now also runs on Windows 11. All offline tests pass in the
repository `venv` with `PYTHONUTF8=1`, which is required on Windows. See the
[setup](README.md#preparation-python-environment-and-tools).

| Mod | Draft | State |
| --- | --- | --- |
| InkGallery v1.5 | [26 TRA files](../work/InkGallery/russian_tra_sol62_high_reviewed), 595 entries | Glossary revision applied: [report](reviews/InkGallery/20261213_GLOSSARY_REVISION.md) |
| Dendjelion (IWDEE) | [7 TRA files](../work/dendjelion/translations/russian), 96 CSVs | Forgotten Realms idioms revised: [report](experiments/translate_verify/20261220-fr-idioms/REPORT.md) |

Installer-only entries stay in English in both drafts. Keep the source CSVs and
the matching glossary with each export.

## Open items

- **Human review of both drafts:** meaning, omissions, gender, shared strings and
  terminology, then an in-game check with both protagonist genders. The reviewer
  adds Russian to the mod's TP2 by hand when testing.
- **Mazzy Romance by The Artisan (BG2EE/EET), translated and exported (2027-01-01), review open:** files are in
  `work/Artisans_MazzyRom` (the mod in `mod/`, English only). Steps 1-6 are done: 81 CSVs with 1,007 entries in
  `russian_csv_astra63_high`, exported to `mod/tra/russian`. All of it fitted in one five-hour window (the requests are short).
  - 14 lines copied from BG2EE have the official Russian (TLK number in brackets), with the female player's forms and Mazzy
    kept female: `dialog.tra` @651 (56536), @703 (59167), @711 (59184), @715 (57512), @716 (59383), @717 (59237),
    @718 (56579), @719 (56580), @760 (16440), @785 (24501), @789 (24795), @965 (65981), @966 (65960), @968 (67880).
  - Rerun of the 17 dialogues with copied game lines (2027-01-01), to test `official_translation` in the prompt: it works,
    see the [comparison](experiments/translate_verify/20270101-mazzy-official-lines/README.md). The user approved
    seven new lines, now in the CSVs and the export: @704-@707, @777, @964, @972. @714 and @715 stay as they were.
  - `list_unusual_words.py` lists 4 words, all correct Russian.
  - Russian is in `Setup-Artisans_MazzyRom.tp2`. Installed and uninstalled on a copy of the clean BG2EE (WeiDU 249, 2027-01-01):
    all 1,007 strings are in both Russian TLKs, correct UTF-8; the uninstall restores every game file and string.
    The line "ERROR: cannot convert therow" comes from the mod itself (also in English) and is harmless: the music is song 107, as it should be.
  - Next: human review and a check in the running game with both protagonist genders. EET was not tested.
- **Orra v2.7 (IWDEE), in progress:** unpacked to `work/orra`. Step 1 is done with the
  recall-first collector, which finds all 43 terms without manual additions; the user
  approved the 43 glossary rows in `dict.csv`. Decisions and evidence are in the
  [review file](reviews/Orra/20261222_dictionary_review.csv). Step 3 is
  done: all 4 speakers resolve in `work/orra_translation/actors.csv` (no base
  PDIALOG/INTERDIA tables needed: IWDEE has no talking companions of its own, so the
  mod's TP2 has the whole mapping).
  Steps 4-6 are done: all 651 entries are translated in `work/orra/translations/russian`.
  All 12 interjections had Russian IWDEE context. One rejected reply was repaired; see
  `work/orra_translation/validation_repairs`. Manual edits to the CSVs: «Орра» instead of
  «ОРРА» in the biography, «боец» and «священник» for the class names, and the
  installer-only component name (`ORRA.TRA` @1) kept in English. Next: human review and
  an in-game check (step 7). The mod's English disagrees with itself on Souseiji healing:
  1 HP per second (@43) or per round (@39).
  Japanese speech is written in Cyrillic with sh = «ш» (Йошимо, вакизаши), except
  «Ханся» and «Хансяками».
- **Balduran's Seatower v1.0_beta260923 (BG1EE/BGT/EET), translated and
  exported (2026-12-28), final review open.** Files are in
  `work/BS_Baldurans_Seatower/main`, source `origin/main` `3a230b1` of `~/source/BS_Baldurans_Seatower`.
  Done: 879 CSVs in `extracted_csv` with 5,613 entries, `actors.csv` (217 of 218 speakers), and a glossary of 185
  terms. The user wants everything translated from scratch; CblblP decides what to do with the result.
  Next steps:
  1. Done: all terms are approved and committed in `dict.csv`. Correct names there. Typos of the source, "level" and
     false matches ("Er", "Familiar", "Wa") are in `main/mod_dict.csv`, with the 61 quest names since window 7
     (README, step 4b). From window 6 these two files replace
     `reviewed_dictionary_final.csv` and `build_glossary.py`, which are no longer needed.
     Conflicts with CblblP's wording: [list sent to CblblP](reviews/BS_Baldurans_Seatower/cblblp_against_bg1.csv). His final spellings (2027-01-01):
     Iakhovas = Йаховас, Telmov = Тэлмо (indeclinable). The exported mod still has «Телмов»; he changes it himself.
  2. Done 2026-12-28: all 879 CSVs in seven windows; rows, references and empty lines are checked, and all 61 quest
     names have one wording. Command, if a file has to be translated again (delete it from the target first): translate
     `main/extracted_csv` with `--actors main/actors.csv --mod-dictionary main/mod_dict.csv
     --target main/russian_csv_astra63_high --resume`.
     `extracted_csv` was regenerated after window 2 without the leading `[comments]` and with the reviewed genders, and
     the comments were removed from the finished translations. To extract again: `main/bst` with `main/bst/language/english`,
     `--tp2-file main/bst/setup-bst.tp2 --source-language english --actors-file main/actors.csv`,
     `--cre-folder reference/bg1ee_sod_cre --game-d-folder reference/bg1ee_sod_d`,
     `--game-english-tra reference/bg1-english.tra` and `--game-russian-tra` with `bgee.tra` of `~/source/BG1RUS-EET`.
  3. Exported 2026-12-28 to `~/source/BS_Baldurans_Seatower`, branch `russian_translation_v1.0` (from `origin/main` `3a230b1`),
     committed and pushed by the user as `f76e583`. 24 exported files, `worldmap.tra` written by hand, and Russian as
     language 3 in `setup-bst.tp2`. The installer lines stay English: the tp2 loads only the English `bst_install.tra`.
     The `//` comments with "Selûne" are changed to "Selune" there, because BGT converts the files to cp1251.
     Component 0 installs and uninstalls on a copy of BG1EE with SoD: 5,253 new strings, all valid UTF-8.
     Not tested: components 1-5, BGT and EET, and the texts in the game.
  4. Final review: start with the [list of wording to make consistent](reviews/BS_Baldurans_Seatower/final_review.md).
  5. "Seatower" is «Морская Крепость» since 2027-01-01 (user's decision; changed in `dict.csv`, BG1RUS-EET and SandrahEET).
     The mod itself and `main/mod_dict.csv` still say «Морская Башня»: the mod's translator will change the mod by hand, so do
     not change it there. Before translating any of its files again, change the 13 quest names in `main/mod_dict.csv`.
  Sources: `dict.csv` and BG1, then CblblP's hand translation (`bst_setup`, `bst_setup_ee`, `bst_highlevel`, `worldmap`
  in `reference_ru/russian`, not in git), then ours. The other archive files are machine-translated, and so is the
  2024 `russian_translation` branch of the clone: do not use their terms.
- **Full spell descriptions:** not yet checked in a live translation. In the first mod
  that has them, check level, school, range, duration, casting time, area, saves and
  numbers.
- **Spell names:** when updated IWDEE and BG2EE localizations arrive, check that they
  contain the wording below.

- **Speaker names in the prompt (2026-12-24):** `actors.csv` has a third column, the character's
  English name, and every request describes its speakers with their `dict.csv` rows. The
  [live test](experiments/translate_verify/20261224-actor-names/README.md) found no measurable
  difference (18 : 20, 168 ties), so the drafts are not retranslated for it. The change
  stays for now; the user has not decided otherwise.
- **Possible next test, postponed by the user (2026-12-24):** describe how a character speaks in
  their `dict.csv` comment (for example Dendjelion: crude, mocking, short street phrases). Start
  with Dendjelion and Noon only, on the same dialogues, with a copy of `dict.csv` (about 24 Codex
  requests; the `astra_high/` outputs of the [Astra test](experiments/translate_verify/20261226-astra63/README.md)
  are the baseline if the prompt and `dict.csv` are still the same). Ask before starting.

## Standing instructions from the user

- Information about characters belongs in `dict.csv`, not in a separate file about the mod.
- The goal is the best possible machine translation. Fix weak lines through the prompt or the
  algorithm; do not ask the user to check or edit lines.
- A second pass where Sol reviews its own dialogue was tested and is not worth doubling the
  requests: [results](experiments/translate_verify/20261224-people-wording/REPORT.md#attempts-to-improve-the-weak-lines).
- «Люди» and «человек» are only for humans as a race, not for people in general. The rule
  is in the prompt: [report](experiments/translate_verify/20261224-people-wording/REPORT.md).
- Mods already used as a source in `dict.csv` (BG1NPC and others) are canon, like the base games: a new term found
  in one of them goes into `dict.csv` with that mod as its source.
- Only names of some sort belong in `dict.csv` (people, places, titles, item names, setting terms), plus typos of
  names in the source. Ordinary words stay out: synonyms are fine. Search BG1 ignoring case before adding a term.
- Terminology is uniform across all games: `dict.csv` decides, even when the target game's
  own localization differs (Icewind Dale = «Долина Ледяного Ветра»). The
  `change_russian_eet_terms` mod aligns the games' own texts with it.
- The Fighter class is «боец» in mechanical text only (items, kits, spells, class
  names). In dialogue and stories, "fighter" and "warrior" can be «воин» or «боец»,
  whichever fits the line.
- Do not commit unless asked. Commit directly to `main`.
- Agree on any new approach with the user first: limits, retries, splitting,
  fallbacks, model changes or extra review passes.
- Keep changes minimal and tied to a demonstrated defect.
- Send complete dialogue graphs in each request. Do not split them.
- The LLM must write complete Russian lines with full gender agreement. The user
  rejected mechanical word replacement; do not propose it again.
- Ollama runs use the model's native context, with no generation or time cap.
- Report progress during long work and explain failures. Do not silently restart
  or change an experiment.
- Structural checks do not prove meaning, gender or language quality.
- `<PRO_…>` gender tags are split into two English variants, so the LLM never sees them.
  It gets the meaning of every other tag from `engine_tags.csv`, keeps it only where the
  nominative fits and otherwise rephrases without it. `<MANWOMAN>` is never kept: its
  Russian value differs between games. Dropped tags and added quotes are listed in
  `<name>.wording_review.txt`.

## Terminology decisions

- Prepare the glossary before translating: collect names, review them in context, add
  missed terms, and stop for the user's approval.
- The collector skips any English term already in `dict.csv`. Revisit this only if an
  existing translation causes a wrong result.
- `mechanics_dict.csv` has one Russian title per spell across all games. Priority is
  BG1EE and BG2EE, then SoD, IWDEE and IWD2; BG1EE breaks ties. Variants are in the
  [spell-name review](reference/spell_name_review.csv), which predates the latest
  localization fixes. Mechanics terms are in the
  [glossary decisions](reference/mechanics_glossary_decisions.csv).
- Do not use «чёрт» forms, generic Devil or Hell curses, or singular-God formulas.
  Named deities, planes and actual fiends stay. The rules are in the prompt.

### Spell-name corrections sent to the localization maintainers

On 2026-12-11 the user confirmed sending all corrections. Preserve the
[user-edited draft](reference/spell_name_fixes_by_game.md) and write any new comparison
to a new file.

- Agreed for IWDEE and BG2EE, and already in `mechanics_dict.csv`: «Жуткое увядание
  Аби-Далзима», «Исцеление умеренных ран», «Ограждение от нежити», «Копьё аликорна».
  The local exports checked in December still had the older titles.
- Verified in BG1EE `ff63655`: «Глухота», «Пронзающая магия».
- Verified in IWD2 `96d0f9e`: «Глухота», «Статический заряд», «Дьявольское слово»,
  «Волшебный огонь», «Ягоды». The Static Charge description still says
  «статический разряд».

## Long-term goal — unattended mod translation

Take an unseen Infinity Engine mod from English sources and a prepared glossary to a
complete, high-quality Russian TRA export, without the user editing dialogue, writing
scene notes or approving individual fixes. Use deterministic code for extraction,
validation and export. InkGallery is a test fixture: its corrections should show where
the engine needs to improve.

Astra 6.3 high was chosen on a [blind dialogue test](experiments/translate_verify/20261226-astra63/README.md):
45 : 11 against Sol 6.2 high with 569 ties, and 85 : 9 against Opus 5.6 high. Items, spells and scripts
were not compared. Sol high had been chosen on the
[InkGallery pilot](experiments/translate_verify/20261210-inkgallery-paired-review/REPORT.md): 67/69, against 66/69 for Sol low with a high-effort audit and 62/69 for Sol low. The
rubric covered 23 entries from one familiar mod, so other mods remain unmeasured.

Ideas, not agreed for implementation:

- A read-back check that reports who "я" and "ты" are in each line and their gender, with
  suggested fixes in a review column. Reconsider if review still finds gender errors.
- Automatic glossary checks, and reuse of validated translations by content.

The local-model diagnostic grid (`experiments/run_all.py`) was dropped when the workflow
moved to Codex. Past experiments are in [experiments/README.md](experiments/README.md).
