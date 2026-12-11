# Session handoff — start here

## Spell names checkpoint

On 2026-12-11 the user confirmed sending all spell-name corrections. The
[correspondence draft](reference/spell_name_fixes_by_game.md) contains the
user-edited IWDEE list and the BG2EE request for Abi-Dalzim's Horrid Wilting.
Preserve that draft and write the next comparison to a fresh report path.
The next checkpoint is to verify the accepted wording once updated
localizations arrive.

- BG1EE commit `ff63655` has «Глухота» for Deafness and «Пронзающая магия»
  for Pierce Magic. Both BG1EE Deafness descriptions now say «Глухой заклинатель».
- IWD2 commit `96d0f9e` has «Глухота», «Статический заряд», «Дьявольское слово»,
  «Волшебный огонь», and «Ягоды». Use `iwd2tra/Russian/tra/rec_utf8.tra`.
  The spell title for Static Charge is verified. Its description still says
  that a «статический разряд» builds up again after the hit.
- The latest local comparison had three IWD2 naming differences left.
  Cure Moderate Wounds has «Исцеление умеренных ран», Undead Ward has
  «Ограждение от нежити», and Alicorn Lance has «Копьё аликорна». The outgoing
  draft explains the user's lowercase `аликорн` and preference for «Ограждение от нежити».
- Reconcile the mechanics dictionary with the verified titles as part of the
  follow-up. Its spell-name rows for Deafness and Pierce Magic still contain
  «Оглушение» and «Пронзание магии».

The local audit scripts are in `/tmp/translate_tra_spell_audit.py`,
`/tmp/translate_tra_spell_uses.py`, `/tmp/translate_tra_expand_spell_fixes.py`,
and `/tmp/translate_tra_compact_spell_fixes.py`. The latest refreshed CSV
snapshot is `/tmp/translate_tra_spell_review_current.csv`. Set a fresh output
path in the compact script before running it. Read the five sibling exports
listed in the [README](README.md#localized-spell-names), since the repository
review CSV predates the latest local fixes.

### Glossary policy and source references

The [mechanics dictionary](mechanics_dict.csv) includes 551 English spell names.
Each spell has one Russian title across games. Priority is BG1EE and BG2EE,
then SoD, IWDEE, and IWD2, with BG1EE breaking ties. Preserve lower-priority
forms in the review CSV when adding titles from the remaining sources.
The dictionary matches English spell names case-sensitively. The prompt and
TRA exporter support Russian «guillemets» around the matched names.

The audit used the local English and Russian TRA exports for all five games.
The BG2EE English export confirms `Remove Magic` at @12145 and
`Dispel Magic` at @12199. The [spell-name review](reference/spell_name_review.csv)
records preferred forms, source variants, and reassigned references.
The [README](README.md#localized-spell-names) lists the source files.

## Mechanics glossary reviewed

The [mechanics glossary collector](collect_mechanics_glossary.py) scanned 981
paired item statistics blocks and 503 paired spell descriptions from BG1EE
and the local `sod_rus` checkout. The [review CSV](reference/mechanics_glossary_review.csv)
contains 268 candidates, including 37 found only in SoD. It keeps longer
expressions separate from their component terms and gives source references,
observed Russian forms, and examples. Eighteen Russian suggestions are blank
because the evidence was tied or missing. The collector reproduced the same
CSV on rerun, and all 283 offline tests passed.

The [row-by-row review](reference/mechanics_glossary_decisions.csv) kept 129
terms in the active [mechanics dictionary](mechanics_dict.csv). It dropped
context-dependent words and one-off effects or shortened them to terms such as
`Anti-magic`. It checked doubtful SoD wording against BG1EE. The
[Sol 6.2 high rerun](experiments/translate_verify/20261210-inkgallery-sol62-high-mechanics/REPORT.md)
verified the initial two entries, `Lore` and `Missile Damage Resistance`.
The other 11 spell messages matched the earlier high-effort run verbatim.

Translate all of InkGallery v1.5 with one-pass `gpt-6.2-sol` at `high` effort,
using both protagonist variants and the existing scene-context CSVs. Use a
fresh target folder for the high-effort draft. Export and audit all 26 TRA
files for coverage of the 595 eligible entries. The three installer-only
entries stay English.

Run the full translation from the repository root.

```bash
venv/bin/python -B -u tra_files_llm_translating/translate_dialogs.py \
  work/InkGallery/english_csv_scene_context \
  --target work/InkGallery/russian_csv_sol62_high \
  --backend codex --model gpt-6.2-sol --effort high --method both \
  --actors work/InkGallery/actors.csv --dictionary tra_files_llm_translating/dict.csv \
  --mechanics-dictionary tra_files_llm_translating/mechanics_dict.csv --resume
```

## Current workflow — one-pass Sol high

Use `--backend codex --model gpt-6.2-sol --effort high --method both` for the
next full-mod translation, with a reviewed glossary, extracted scene context,
and the existing structural checks. The [December InkGallery pilot](experiments/translate_verify/20261210-inkgallery-paired-review/REPORT.md)
ran 108 requests on 75 sampled entries. The exported TRA scored 67/69 for
Sol high, 66/69 for Sol low plus a high-effort audit, and 62/69 for Sol low.
One-pass high used about 30% less summed request time than the two-stage
pipeline. The rubric covered 23 entries from a familiar mod. A held-out mod
comparison with Sol low as the baseline remains open.

InkGallery's complete drafts used Sol 6.1 low once and Sol 6.2 low twice.
The newest complete draft is the [scene-context export](../work/InkGallery/russian_tra_sol62_scene_context),
with 595 eligible entries across 26 TRA files and three installer-only
entries left in English. The [Sol-high TRA exports](experiments/translate_verify/20261210-inkgallery-paired-review/paired/exports)
cover the pilot sample. A full Sol-high draft remains pending. Use the
[translation workflow](README.md#5-translate-csvs-with-codex-as-the-chosen-workflow-default)
with `work/InkGallery/english_csv_scene_context` and a fresh target folder
for that run.

For future benchmarks, keep English sources, reviewed glossary, and extracted
scene context identical across arms. Score the final TRA across repeated calls
for meaning, grammar, terminology, Russian prose, regressions, and cost.
Include correct lines as controls for any reviewer. Reliable glossary checks
and content-keyed reuse of validated translations remain engine proposals.

## Long-term goal — unattended mod translation

Build a reusable engine that takes a previously unseen Infinity Engine mod from
English source files and a prepared glossary to a complete, high-quality Russian
TRA export. After glossary preparation, the run should handle both protagonist
variants without the user editing dialogue, writing scene notes, or approving
individual model fixes.
InkGallery is a test fixture. Its drafts and editorial corrections belong in
evaluation, where they can reveal improvements and regressions in the engine.

Use deterministic code for source extraction, script evidence, structural
validation, and export. Evaluate model translation
and automatic review by how well the final output preserves meaning, roles,
terminology, and natural Russian. Record inputs and settings and reuse accepted
outputs so identical inputs can reproduce the same export. Fresh model calls
may vary.

The source-evidence stage already works. The extractor exports dialogue flow,
speaker and creature gender, D entry and reply conditions, and BAF conditions.
It traces supported dialogue-start actions and literal global flags to their
source blocks. InkGallery's third draft exercised this path. The translator also
uses the existing glossary and paired base-game templates for item statistics
and [spell headers](README.md#spell-header-templates).

Glossary preparation is part of the existing [mod workflow](README.md#complete-mod-routine-and-readiness-audit--2026-11-07).
Before translating a mod, run `collect_english_names.py`, then review, complete,
and manually translate the required names and unusual terms in `dict.csv`.
Add required names missed by the collector during that review. A required term
missing at translation time is a glossary-preparation miss. A wrong rendering
of a term supplied in the prompt is a translation defect.

## InkGallery translation draft completed — 2026-11-11

Environment restored in project venv; 266 offline tests pass after a percentage
token-validator fix and clearer quotation preservation instructions. InkGallery
glossary currently has 18 translated/contextual entries, actors.csv has 42 speakers,
and english_csv has 227 CSVs covering 595 distinct TRA entries (three installer-only
entries deliberately excluded). Older preparation notes below are historical.

User authorized translating until completion or Codex quota/time exhaustion, then
asked to diagnose formatting failures rather than merely correct output. See
[run and diagnosis](reviews/InkGallery/20261111_TRANSLATION_RUN.md). First pass
saved 204 CSVs. Eight recovered offline; 12 more reused on resume. Three new
requests with clarified quote instructions all passed. All 227 CSVs / 595 distinct
entries are translated, and 26 draft Russian TRA files are exported under
`work/InkGallery/russian_tra`. All 598 original IDs and sound metadata survive;
three deliberately excluded installer entries remain English. Coverage and usage:
`work/InkGallery/russian_csv/_completion_audit.json`. No translation job remains
active. 165 model requests completed with no reported quota/time limit. Original
mod/installer unchanged. Editorial review, Russian language registration and
in-game checks remain. Do not claim structural checks establish language quality.

## InkGallery dictionary collection run and verified — 2026-11-07

User requested running the collector for the whole mod and verifying the result.
Ran it on all 26 English TRA files (598 entries), using the repository dict.csv,
blacklist.txt and `--comment InkGallery`. Added 29 untranslated candidates:
dictionary grew from 5,210 to 5,239 rows. Git diff contains exactly 29 added rows,
no removed/modified rows. All existing row values were checked as a multiset;
all new keys are absent from the baseline, unique, have blank translations and
the InkGallery comment. Every saved location resolves to an entry containing the
candidate, and per-term locations contain no duplicates. A second real run added
zero names and left dict.csv byte-for-byte unchanged.

Manual review/translation remains next. Candidates include ordinary low-frequency
words/titles such as Levitating and Viscountess. Kamp was extracted from Aba-Kamp;
Paginae / Sanguinariae / Bhaalensis are separate words of one book title. Do not
assume all candidates are approved standalone glossary entries. Nothing was
removed/translated automatically and the blacklist was not changed. No mod CSV
translation or live LLM inference was run. Before/after snapshots and audit JSON
are in `/tmp/inkgallery-dictionary-run-nz_ev37y` on this machine; the dictionary
diff itself is version-controlled and remains available for review.

## Step 1 skip-existing policy and dictionary bugs fixed — 2026-11-07

User chose to defer alternate-meaning detection: if a term already exists in the
dictionary, do not add it. This is a pragmatic policy, not a uniqueness rule;
revisit if a dictionary-supplied translation causes an actual wrong result.
User also explicitly requested fixing duplicate saved locations on repeat runs
and "New names found" listing terms already present in the dictionary.

Collector saving now retains the existing CSV row list (including duplicates),
skips known keys case-insensitively after stripping key whitespace, and does not
edit translations/context/locations/mod comments, even for untranslated entries.
Existing singular-form suppression remains. Only new rows are added; saved output
is alphabetically sorted and replaced atomically. If there are no additions the
file is not rewritten. Collection returns only names actually added when a
dictionary is provided, fixing misleading CLI reporting. Without a dictionary it
continues to report all extracted candidates. Repeat runs add no duplicate
locations because existing entries are skipped entirely.

README documents the decision and current behavior; step 1 is now marked ready.
All 98 offline tests passed, including 12 collector tests. Tests cover translated
and untranslated existing entries, duplicate-row retention, repeated runs with
different mod comments, existing singular forms, actual-addition reporting and
failed atomic replacement preserving the original. Focused collector tests pass
after the final LF-output adjustment. The real dictionary was not modified.
Later steps' dictionary finder, actor coverage and all-source extraction issues
remain; no full-mod translation or new inference was started.

## TRA parser coverage expanded against WeiDU sources — 2026-11-07

User requested internet verification of TRA syntax and comprehensive parser and
dictionary-collector tests, particularly comments and sounds on both gender
variants. Consulted official WeiDU docs plus upstream dparser.mly and tlexer.in.
There was no dedicated local TRA grammar; added TRA.ebnf documenting the static
subset and TRA_FORMAT.md with source links, behavior, tests and boundaries.

Shared tra_format.py now accepts comments between ID/=, signed IDs and an initial
BOM, and handles CR-only // comments correctly. It retains all existing literal,
concatenation, sound and male/female span-preserving behavior. Optional inspection
mode records reference-only values/forced-reference metadata without executing
WeiDU; default export parsing still rejects runtime-dependent values and duplicate
IDs. Collector opts into inspection and last-definition-wins IDs, scanning only
literal variants and skipping reference metadata. Mixed-case .TrA discovery works.

94 offline tests pass: 15 dedicated TRA parser/replacement tests (including 48
delimiter/line-ending/gender-sound combinations), 8 collector tests and existing
pipeline/backend tests. In-memory parse/replace/reparse of 104 InkGallery TRAs
preserved all 2,392 entries' literal variants and sound metadata (89 gender pairs).
No real dictionary/mod source changes or live inference were performed.
Bare identifier-like strings and arbitrary WeiDU runtime evaluation are not
supported; this is an explicitly documented static parser, not a full interpreter.
Dictionary context-row merging is still the remaining step-1 defect.

## Dictionary collection scans both source variants — 2026-11-07

User clarified that dictionary collection only needs uncommon words/names, not
speaker/gender interpretation, and requested removing the paired-source rejection.
`collect_english_names.py` now reads complete TRA literals with the shared parser
and encoding reader, scanning both male and female variants. Multiline text and
other delimiters/concatenation are supported. Empty variants contribute no names;
identical candidates/file-ID locations are deduplicated. Malformed TRA input
still stops before saving anything. The earlier paired-source error policy is
superseded for dictionary collection; no such restriction was added elsewhere.

Four collector tests cover a CLI dictionary update with different/multiline,
identical and empty variants; deduplicated names/locations; preserved existing
translations; multiline/other literal formats; common-word/blacklist filtering;
and malformed later input leaving the dictionary unchanged. The real dictionary
has not been updated. The remaining step-1 defect is preserving context-specific
rows with the same English key in the legacy save/merge routine.
All 75 offline tests pass in the project virtual environment.

## Environment preparation completed — 2026-11-07

User clarified that missing Python libraries are preparation, not a script issue,
and requested a complete dependency list in README plus installing `wordfreq`.
README.md now has a preparation section for the entire seven-step workflow:
Python 3.10+, chardet, antlr4-python3-runtime==4.9.2 and wordfreq, with environment
setup/verification commands and separate non-Python tool requirements. The root
README links to it and distinguishes optional older utility dependencies.

System Python rejects pip installs as externally managed. The existing ignored
project `venv` lacked pip; bootstrapped it with ensurepip and installed workflow
dependencies there using pip: wordfreq 3.1.1, chardet 7.7.0 and ANTLR runtime 4.9.2,
plus automatically resolved transitive dependencies. Use `source venv/bin/activate`
or `venv/bin/python` for future commands. System Python was not modified.

`pip check`, all workflow imports, wordfreq English lookup and collector `--help`
pass. All 71 offline tests pass in this venv. No dictionary/mod source changes
or live translation were made. The next actual collector fixes are full TRA
parsing and preserving dictionary context rows, as discussed with the user.

## Seven-step workflow documented; stopped for script fixes — 2026-11-07

User requested auditing all scripts for the complete routine and documenting
steps/examples in README, stopping if scripts are missing or do not work. See
README.md's "Complete mod routine and readiness audit" and the root README link.
No pipeline script was modified or production dictionary/mod output written
during this audit. No LLM inference or dependency installation was performed.

- Dictionary collector cannot start in system Python: missing `wordfreq`.
  Its old line parser misses multiline/other literal forms. A temporary fixture
  confirmed its save routine collapses two context rows with one English key.
  The real dictionary currently has 5,210 rows with no exact duplicate keys.
- Dictionary translation finder is Ollama-only, needs existing parallel Russian
  TRA files and applies to all unresolved dictionary entries with locations.
  It does not provide a Codex/new-English-only workflow for new InkGallery terms.
- Actor extractor ran successfully on InkGallery: 47 actors, 20 MALE, 6 FEMALE,
  4 NEITHER, 17 blank. Base-game actors and L#IGCS2–L#IGCS5 need review/additional
  source facts. Fixed CRE offsets lack version validation; TP2 patterns are limited.
- Fresh extraction gives 65 dialogue CSVs plus catch-all: 417 + 181 = 598 unique
  TRA entries, none missing. BAF/WeiDU usage context and hardcoded text are not
  extracted. Inline D text is not written back to sources by the TRA updater;
  CHAIN-final EXTERN graph gap remains. Catch-all redesign is explicitly deferred.
- All 71 offline tests pass. A full InkGallery mock (Codex backend, `--test`)
  extraction→CSV→TRA round trip preserved all 598 source text variants in 26
  output TRA files. This used default actor facts solely for plumbing, not proof
  of reviewed actor mappings or translation quality.
- User's agreed routine calls for Codex by default, but the implemented bare
  CLI still defaults to Ollama. This mismatch is documented as outstanding;
  use explicit Codex flags in examples. Russian TP2 registration is also missing.

Stop the real cycle before dictionary collection while these fixes are addressed.
Detailed commands and boundaries for all seven steps are in README.md. General
CLAUDE.md routing remains deferred until the full cycle is completed.

## Selectable production Codex backend implemented — 2026-11-07

User accepted the explicit-low verdict and requested documenting it and changing
the scripts so Codex can be used instead of a local LLM, with parameter control.
`translate_dialogs.py --backend codex` now defaults to `gpt-6.1-sol`, explicit
`--effort low`, `--method both`. All are configurable. `--backend ollama` remains
the default for old invocations, retaining Qwen3.5 and two-pass defaults.
Both methods work with either backend and with dialogue/unused-TRA CSVs.

`--codex-bin` selects the executable and `--requests-dir` the request evidence
root, default `TARGET/_requests`. Every real Codex invocation gets a fresh
subdirectory containing run settings and per-request prompts, schemas, raw
replies, events, stderr and timing/token metadata. Existing CSV-to-TRA export
format, full-dialogue context, validation and shared-string behavior remain.
No retries/splitting/fallback provider or automatic corrective pass was added.
Ollama-only options reject with Codex rather than being silently ignored.

Production and the experiment runner share the tested CLI transport and
simultaneous prompt/parser. All 71 offline tests passed, including fake-CLI
round trips through TRA export, failures preserving previous CSVs and exact
prompt/schema matches against saved explicit-low evidence. No new live
inference, mod translation or commit was performed for this implementation.
Read README.md and experiments/CODEX_TRANSLATION.md for commands and decisions.
CLAUDE.md routing remains deferred until the complete translation cycle.

## Explicit-low Sol reproduction completed — 2026-11-07

User requested repeating the Sol comparison with explicit low effort, then chose
one repeat per dialogue. All eight datasets and both methods completed: 16 valid
pairs, 24 CLI requests. Results and all raw evidence are under
`experiments/codex_translation/20261107-sol-low-one-repeat/`; read SUMMARY.md and
MANUAL_REVIEW.md. SIDE_BY_SIDE.csv includes all three historical Sol repeats;
ASSISTANT_REVIEW.csv annotates all 140 new source-row pairs.

- Simultaneous: 338/340, the same aggregate rate as historical 1014/1020.
  Both failed checks are false alarms for neutral `тебя ранили`; no definite
  gender/meaning error found by assistant review in this sample.
- Two-pass: 333/340 versus historical 1002/1020. Four female lines have definite
  third-person/source-contamination errors; two other failed checks concern
  awkward but meaningful dead-magic terminology.
- CLI commands explicitly set `model_reasoning_effort="low"`; runner now exposes
  `--effort`. Inputs, glossary, prompt builders, schemas and evaluator match the
  prior run. CLI changed 0.166.0 → 0.167.0; historical resolved effort remains
  unknown. This does not isolate an effort effect or measure subscription quota.
- 65 offline tests passed; focused six-test suite passed after effort assertions.
  No inference job remains active, no mod translation/export or commit performed.

User added the full InkGallery v1.5 and wants a complete Russian translation cycle
to assess five-hour subscription capacity. Full-mod work has not started. Do not
update CLAUDE.md routing yet: user wants that after the complete cycle.

## Commit snapshot authorized — 2026-10-31

User explicitly requested **document and commit everything** after the full
Codex comparison and subscription-capacity discussion. This overrides the
earlier no-new-commit notes for the current workspace snapshot. All current
project changes, including previous interrupted translation artifacts and root
results/ diagnostics, are included; ignored caches/credentials remain excluded.
No push, production adoption, new inference or quota experiment requested.
User says their next request will be how to read the translations personally
and verify them. Next session should help navigate the saved English/male/female
CSV outputs and assistant notes; do not infer permission for more tests or a
production switch. Sol simultaneous output is the leading review candidate.
See [subscription capacity](experiments/CODEX_SUBSCRIPTION_CAPACITY.md): plan and
actual five-hour allowance were not measured; the 1.7k–18.2k source-word range
is only illustrative arithmetic, not a calibrated capacity estimate.


## Full Codex comparison completed — 2026-10-31

User authorized the whole comparison after the pilot. Completed all **96 pairs /
144 CLI requests**: Luna and Sol, both-genders and two-pass, all eight datasets,
three repeats. Canonical results are under
`experiments/codex_translation/20261031-full-comparison/`:
[summary](experiments/codex_translation/20261031-full-comparison/SUMMARY.md),
[assistant review](experiments/codex_translation/20261031-full-comparison/MANUAL_REVIEW.md),
COMPARISON.json, outputs.csv, ASSISTANT_REVIEW.csv and INTEGRITY.json.

- Sol both: **1014/1020**, 24/24 structurally valid; all six failed checks are
  assistant-adjudicated false alarms (neutral injury phrasing / dead-magic
  paraphrases). Strongest candidate in this suite, human approval pending.
- Sol two-pass: **1002/1020**, 24/24 valid; some female-source and fixed third-
  person errors introduced by female editing.
- Luna both: **876/1020** all attempted; 22/24 valid, two quote rejections.
  Accepted pairs alone: 876/900. Luna two-pass: **986/1020**, 24/24 valid.
  Both Luna methods have real gender/source/meaning errors, including one
  fee reversal and one feminized male third-person narration.
- All **371 distinct raw line pairs** (covering 840 source-row occurrences)
  reviewed by the assistant, including rejected replies. All 144 CLI calls
  completed without tool use; source/runtime hashes unchanged. No retry.
- Initial runner stopped at the second reply's structural rejection. Archived
  one-off continue_unattempted.py completed only the unattempted cases. The
  original results/manifest.json remains historical; COMPARISON.json is final.
- Frozen scores/raw replies/references unchanged. No production switch, new
  local GPU inference or evaluator change. User subsequently authorized the
  documentation/results commit snapshot above. All 65 offline tests passed
  at runner preparation. No Codex comparison job remains active.

User's prior GPU questions and investigation remain documented below. The
working local translation queue remains stopped. Next decision is human review
of Sol simultaneous output before any production adoption.

## Current status — GPU investigation documented, 2026-10-31

Read the [thermal results and decisions](experiments/gpu_thermal/20261031/README.md)
and [ROCm investigation](experiments/gpu_thermal/20261031/ROCM_INVESTIGATION.md).
User requested documenting everything and committing the necessary investigation
artifacts. Translation outputs predating this investigation remain separate.

- Thermal spikes reproduced on both kernels, with Mistral at 131K and 4K,
  and Gemma4 at 4K. Manual 60% fans did not prevent them.
- Default interactive Mistral at 4K completed with all 41 layers on GPU. Peak
  temperature during that interactive request was not recorded. A longer
  synthetic prompt at the same 4K context reached 99°C junction.
- Gemma batch 64 failed model initialization, not a successful cool inference.
  Qwen2.5 14B at 4K / batch 64 completed, peak 87°C junction / 261 W.
- Exact archived successful Mistral request was replayed without JSON changes.
  It failed with ROCm illegal memory access during weight upload, peak only
  44°C; kernel identifies SDMA0 page faults. Same backend build and offload
  layout as earlier success, model SHA256 valid. No root cause proven.
- User wants earlier successful settings and is interested in Mistral fully
  on GPU. Stop synthetic sweeps. Real dialogue at 4K was discussed but **not
  run**; no production context change or full-queue restart performed.
- No drivers/services/tuning changed during the latest audit. Manual fans
  restored to automatic and models unloaded at last check. Do not resume the
  long translation queue automatically. Historic running statements below
  need live verification before any recovery.

## Active power-loss recovery — 2026-10-31 02:11 UTC

User requested **commit everything, find the stopping point, and continue tests**.
Commit `6b42b6e` preserves all then-uncommitted work (90 files). After host reboot,
no inference client or loaded model remained. All 59 offline tests pass; frozen
input/runtime hashes and both model digests match.

The 22:06 continuation completed ambiguous_addressees, multiple_npcs,
original_female_variants and reused_strings (three successful verifier replies each).
Beholder's first male request failed transport and its female pass was skipped.
No other real-set translation or planted control was saved. See that run's STOPPED.md.
Together with original InkGallery, **five datasets are complete; do not repeat them**.

New continuation: `tra_files_llm_translating/experiments/translate_verify/20261031-021108-continuation`.
Driver: `experiments/translate_verify/POWER_LOSS_CONTINUATION_2026-10-30.py`.
Live execution session at launch: `63431`; check queue/process before any inference.
It runs Beholder, Moon Sisters and Sewers under `remaining-translations/` (27 calls),
then all seven complete-reference datasets under `planted-controls/` (54 calls),
then ten pending Sewers A/B requests. These are separate stage manifests.
Native contexts, uncapped generation, three repeats, no automatic retry/resume.
Do not relaunch the earlier seven-dataset driver: that would repeat completed work.
Manual review and final combined report remain pending; no production change approved.
The prior active-status sections below are historical.

## Active continuation — 2026-10-30 22:06 UTC

The user requested conflict resolution and continued testing. Rebase completed at
`3eaee4f`; both the remote stop note and local connection-failure evidence were
preserved. All 59 offline tests passed. Frozen input/runtime hashes and both model
digests match the original run.

**Continuation is running** in
`experiments/translate_verify/20261030-220610-continuation/` under
`experiments/translate_verify/CONTINUATION_LAUNCH_2026-10-30.py`.
Check `experiments/VERIFY_QUEUE_2026-10-29.json` and live process status before
starting any inference. It runs the seven remaining datasets plus planted controls,
then launches the ten pending Sewers A/B requests sequentially. Native contexts,
uncapped generation, three repeats; no automatic retries/resume. InkGallery is
reused from the completed original dataset. Manual review/report consolidation is
still pending after inference. No production change is approved.

Local artifacts clarify the original stop: ambiguous_addressees has six saved
translation replies and one failed verifier request (`Remote end closed connection
without response`), followed by connection refusal. There is no successful verifier
reply for it. The other PC's five-reply snapshot is historical; the fresh rerun
remains appropriate. Existing untracked raw outputs were preserved.

## Previous stopped state — 2026-10-30

**No job is running.** The translate + verify run `experiments/translate_verify/20261030-095325/`
stopped after InkGallery (complete) and 5 of 6 ambiguous_addressees translations; the
queued Sewers A/B continuation never started. Both queue files now say so. The user
agreed to **finish the translate + verify test before deciding** anything. To continue
on another machine follow
[experiments/translate_verify/CONTINUATION_2026-10-30.md](experiments/translate_verify/CONTINUATION_2026-10-30.md):
a new run folder for the remaining seven datasets and the planted stage, same settings,
then the 10 Sewers A/B requests, then review. Interim InkGallery result: 264→268/270,
6 real fixes, 1 harmful edit, a non-standard `приключенница` in all 3 repeats
([STOPPED.md](experiments/translate_verify/20261030-095325/STOPPED.md)). Process IDs
and "running" statements below are history.

## Earlier status

The user explicitly authorized **commit everything** on 2026-10-30. The current
commit is an in-progress experiment snapshot; see
`experiments/COMMIT_SNAPSHOT_2026-10-30.md`. At its pre-commit check six InkGallery
translation replies and one verifier reply are saved. The third translation pair
and that verifier reply still need review. Existing jobs continue; do not start
duplicates. Earlier no-commit notes describe the prerequisite now satisfied by
the explicit request. This authorization does not promote a production prompt/model.

Latest review (2026-10-30, user requested review of finished dialogue): see
`experiments/review/20261029/FINISHED_DIALOGUE_REVIEW_2026-10-30.md` and
`ASSISTANT_REVIEW_2026-10-30.csv` in the same directory. All saved translation
replies at its hashed snapshot are annotated: 89 logical records / 767 cells,
43 distinct full-line editorial proposals. Human approval remains pending;
proposals are separate from raw replies/references and were not fed to the
verifier. Two completed InkGallery translation pairs from the active verifier
run are reviewed in that run's MANUAL_REVIEW.md; no Gemma result is claimed.
Metadata confirms the dated source-log scope. Continue existing inference queues;
do not duplicate them or commit. See later status sections for process IDs.

Documentation check after that review: six InkGallery translation replies are
now saved in the active verification run; the last pair arrived after the dated
four-reply review snapshot and still needs manual review. No verifier/planted
JSONL results existed at this check. Main README, experiment README, review index
and A/B results summary now distinguish completed encounters from the serving
interruption and queued continuation. Treat older timestamped status notes as history.

Read [README.md](README.md) for the full workflow, experiment history, commands,
limitations and code review. This handoff records the latest decisions so the next
session does not restart abandoned experiments.

## Experiment decisions confirmed — 2026-10-29

The user confirmed both decisions after reviewing the latest commit:

- **No imposed context limit for now.** Use each model's native context, discovered
  from Ollama, for the prompt A/B translator and both translate + verify models.
  Do not impose the prepared runners' 8192-token translator context. Native context
  is the model's finite capacity, not an unlimited window. This decision concerns
  context; it does not approve the verifier's separate generation-token cap.
- **Verifier corrections must be complete lines.** Keep the error category and
  explanation, but ask the LLM for the whole corrected line and validate/apply that
  line. Do not splice proposed fragments into text with Python. The LLM must handle
  all related noun, adjective, verb and pronoun agreement together. Continue measuring
  false alarms, damaging edits and unrelated rewrites.

The user subsequently authorized rescoring, both experiments, manual review and
saving all artifacts, **without committing**. Do not commit until the user has
reviewed everything and explicitly asks. This overrides earlier requests in these
documents to commit experiment results automatically.

The runners now default to native context. The verifier returns complete corrected
lines (one issue per line/column), and Python validates and applies whole lines.
Uncapped generation (`num_predict=-1`) follows the standing instruction below;
no smaller context, generation cap, client timeout, retry or splitting is introduced.
New results will be recorded below once the authorized runs finish.

The user subsequently authorized assistant reference review, requested fresh text
from the same mod (InkGallery), and offered to review translations afterwards.
Three complete encounters (sewers, beholder, Moon Sisters; 36 rows) are now in
`experiments/real_set/`, with references/checks written before inference and source
snapshots/hashes. Human review is pending; do not call this independent human gold
data. Keep the current five-dataset A/B batch frozen and run a three-fixture A/B
extension separately. Translate + verify will include all eight datasets.


## Runtime decision reaffirmed after slowdown

The user explicitly chose **keep native context and continue uncapped** after a
normal 390-token Mistral reply took 3733.93 seconds. The following request was
also slow; read-only diagnostics showed memory pressure and substantial disk I/O.
Do not reduce context, switch translators, impose time/token limits, or restart
requests to improve timings. Preserve the slow observations. The job continues
under the same authorized protocol. Evidence and the decision are in
`experiments/prompt_ab/20261029-220151-recovered/RUNTIME_DIAGNOSTICS.json`.
Current active unified session: 5879; client PID 59881 (verify liveness before any
recovery). The original 60-request five-dataset run is finished; do not repeat it.

## Authorized evaluation status — 2026-10-29

- v3 rescoring complete: [report](experiments/RESCORED_V3_RESULTS_2026-10-29.md)
  and three portable CSVs next to the old reports.
- Five-dataset prompt A/B complete: production 703/717, nouns 704/717; 60 valid
  replies, zero unrelated-edit flags. All outputs reviewed by the assistant.
  Neither variant fixes either address noun in any repeat. Do not adopt the rule
  on this evidence. [Results](experiments/PROMPT_AB_RESULTS_2026-10-29.md).
- Three fresh InkGallery fixtures ready (36 rows); assistant references validated
  before inference. The separate real-set A/B extension is running under
  `experiments/prompt_ab/20261029-220151-recovered/` (session 5879).
- The daemon restart ended the first extension client after one male reply was
  saved. Original partial run `20261029-220151/` is preserved. A one-off documented
  recovery in `20261029-220151-recovered/` reuses that successful male reply (exact
  prompt/schema/options checked) and issues only the remaining 35 requests. The
  lost in-flight female output is unavailable and unscored. Recovery driver and
  metadata are archived; normal runners gain no automatic resume/retry behavior.
- Translate + verify is actively queued after A/B via a one-off sequential launcher.
  Unified session 94364; queue PID 64134. Check
  `experiments/VERIFY_QUEUE_2026-10-29.json` before launching anything: **do not start
  a second verifier run**. Once A/B reports finished, it starts all eight datasets
  (up to 72 stage-1 and 54 planted/clean requests), native contexts, uncapped.
  The launcher checks frozen inputs/runtime and exits on interruption or drift;
  it adds no inference retry/resume behavior. Source is archived under
  `experiments/translate_verify/SEQUENTIAL_LAUNCH_2026-10-29.py`.
- 59 offline tests pass with system Python. The stale venv lacks chardet; no
  environment changes needed. The experiment runners need no extra packages.
- Source-selection finding: L#IGCS6 CHAIN-final EXTERN continuations are split by
  the current parser. Those candidates were excluded; the selected sewers,
  beholder and Moon Sisters graphs were checked through EXIT against their D files.
  No parser behavior changed. See `experiments/real_set_source/20261029/README.md`.
- [Review index](experiments/REVIEW_2026-10-29.md). User review pending; no commit.

## Fixes and two experiments prepared — 2026-10-29 (historical preparation)


The user agreed thinking adds little value for translation. Work done on a
machine without Ollama. Everything below is tested offline (57 unit tests), and no
model has been run.

Production (`translate_dialogs.py`):
- A line whose original female text is explicitly empty is no longer sent to the
  female pass; it is exported empty. Every model had failed these lines by copying
  the male translation.
- A string shared by speakers of different genders, or of unknown gender, gets a
  `note` asking for neutral wording, and is listed after export in
  `<name>.shared_strings_review.txt` for a person to check.

Evaluation:
- [Evaluation v3](experiments/EVALUATION.md#evaluation-v3-2026-10-29): checks now
  catch the errors found in manual reviews and accept the valid wording they rejected.
  Old totals are not comparable. **On the experiment machine, run `rescore.py` on
  the three 2026-10-28 result folders and commit the `rescored.csv` files.**
- [Real-mod set](experiments/real_set/README.md) scaffolding plus
  `make_real_fixture.py`. **Empty: the user needs to add and review real dialogues.**

Experiments prepared, **not run**:
- [Prompt A/B](experiments/PROMPT_AB_PLAN.md) (`run_prompt_ab.py`): female-pass noun
  rule vs production prompt, Mistral by default. Production prompt unchanged until
  measured.
- [Translate + verify](experiments/TRANSLATE_VERIFY_PLAN.md) (`run_translate_verify.py`):
  Mistral Small3.2 translates without thinking; Gemma4 verifies with thinking (both
  configurable), plus a planted-error test of the verifier.

**The actual results of both experiments (translations, verifier issues, reports,
manual review) must be committed to the repo**, under `experiments/prompt_ab/` and
`experiments/translate_verify/`, not left in the ignored `results/` folder. The raw
outputs of earlier experiments exist only on the machine that ran them, so they
could not be reviewed from another checkout.

Test environment note: the tests need `chardet` and `antlr4-python3-runtime==4.9.2`
(the generated parser requires exactly 4.9.2). On Windows, run them with
`PYTHONUTF8=1`.

## Native-context thinking comparison completed — 2026-10-28

The user requested Qwen3.5 thinking at native context, then the same suite for
all other already downloaded thinking models. All five scheduled suites finished.
No batch process remains active. See the [full comparison](experiments/THINKING_NATIVE_RESULTS_2026-10-28.md),
its JSON companion, the [pre-run plan](experiments/THINKING_NATIVE_PLAN_2026-10-28.md)
and the [Qwen3.5 three-way report](experiments/QWEN35_THINKING_NATIVE_2026-10-28.md).

- Qwen3.5 9B: 587/660, 12/15 complete pairs, 4358.28 request seconds.
- Gemma4 12B: 592/660, 12/15 pairs, 1027.74 seconds.
- Qwen3 14B: 534/660, 12/15 pairs, 1002.91 seconds.
- Huihui Qwen3.5 abliterated 9B: 460/660, 8/15 pairs, 10629.27 seconds.
- Huihui Qwen3 abliterated 14B: 0/660 due to malformed JSON/channel contamination;
  all 15 male replies reject and all female passes skip. This is a protocol
  failure in the installed serving configuration, not zero linguistic ability.

Same five datasets, production prompt, full dialogue graphs, model-default
sampling, three repeats, thinking enabled and `num_predict=-1`. Native contexts:
262144 for Qwen3.5/Gemma4/Huihui Qwen3.5; 40960 for Qwen3/Huihui Qwen3. All 25
observed placements were 100% GPU. No downloads, imposed timeouts, token caps,
retries, splitting, repairs, production changes or automatic promotion.

There are 150 records, 133 actual calls and 17 skipped female passes. Frozen
runtime/input hashes and identical male prompts/schema across all five models
were verified. Standard-model digests match their non-thinking baselines. All
returned translation texts, including rejected answer portions, were manually
read. Missing/skipped female translations cannot be assessed. No new unit tests
were needed for this inference-only run; production and evaluator code unchanged.

Qwen3.5's native run avoids all length failures, unlike the old 8192 thinking run.
Huihui Qwen3.5 addressees repeat 1 female exhausts even 262144 after 6438.77 s:
870 prompt + 261274 generated; empty content; two reasoning lines repeated over
6500 times each. Raw reasoning and serving logs are preserved. The optional user
choice to stop that model was unanswered, so the authorized suite finished
without intervention. No stop decision remains pending for this completed batch.

Gender and meaning errors persist: Gemma4 retains masculine address nouns;
Qwen3.5 female passes sometimes change narrated him to her. All four models that
reach female source-variant requests fill the deliberately empty source and
reject. Shared mixed-gender readiness strings remain wrong; Qwen3 sometimes
passes the check by changing I to we. Frozen checks have documented blind spots.
No model is approved for unattended export. Improvements versus thinking off
also change context, so they do not isolate thinking. No native-context off
control or new compatibility repair is authorized.

Git-ignored raw roots:
`experiments/results/thinking-native-20261028-094842/` and
`experiments/results/thinking-native-remaining-20261028-214626/`. Both retain final
comparison/metrics, manifests, exact settings, snapshots, driver copies, raw
requests/replies, summaries and manual reviews. Do not repeat completed suites
blindly. The temporary summarizer is archived in the remaining-model root.
The user explicitly requested committing all completed reports, plan and handoff
updates on 2026-10-29. Raw Git-ignored experiment artifacts remain local.

## Completed seven-model comparison — 2026-10-28

All seven models finished; no batch process remains active. Final results and
manual review: [comparison](experiments/NON_THINKING_RESULTS_2026-10-28.md).
In approved model order: Gemma3 570/660, T-lite 523/660, Aya 427/660,
Vikhr 490/660, Mistral 592/660, Gemma4 564/660, Qwen3 503/660.
None is approved for unattended export. Production settings remain unchanged.

T-lite’s initial metadata-only exclusion was wrong. Actual probes found no
reasoning; default non-streaming sometimes put translation JSON in the thinking
field. Its digest-pinned explicit-off suite completed all 30 requests. The final
manifest/report includes this backfill; prior attempts and main manifest are
archived. Aya finished before the backfill; the order exception is documented.
See [runtime evidence](experiments/TLITE_RUNTIME_VALIDATION_2026-10-28.md).

Raw root: `experiments/results/non-thinking-20261028-013515/` (Git-ignored).
Portable metrics, exact model digests and frozen hashes are in the comparison’s
JSON companion. All outputs/repeats were manually read. Frozen inputs, settings,
and identical male prompts were verified; no scored response contains thinking.
All 45 tests passed after the final runner change. No further commit was requested.

Potential next work needs agreement: improve evaluation blind spots and shared/
empty-string handling, then compare shortlisted drafts on independent real
examples. No new thinking phase or production model change is authorized.

## Historical decisions (superseded where completion above says otherwise)

## Ordered non-thinking batch authorized — 2026-10-27

The user approved the seven-model order proposed after the thinking baseline:
Gemma3 12B, T-lite 2.1, Aya Expanse 8B, Vikhr-Nemo 12B, Mistral Small3.2 24B,
Gemma4 12B thinking off, Qwen3 14B thinking off. They explicitly requested
**document everything before proceeding**, then download one model, test it,
advance to the next. The pre-run plan is
[experiments/NON_THINKING_PLAN_2026-10-27.md](experiments/NON_THINKING_PLAN_2026-10-27.md).
Five tags are from the Ollama library; T-lite and Vikhr weights come from Hugging
Face through Ollama's `hf.co` support. All inference stays in Ollama. Models are
retained, no automatic deletion. This step does not authorize commits.

The dedicated `experiments/run_non_thinking.py` reuses the pull client and frozen
evaluator, implements per-model sequencing across all five dialogues, saves
incremental manifest/report/CSV and snapshots, and checks thinking is off. It was
documented and tested before the first download. Default settings match the
previous non-thinking comparison: production/full/default sampling/3 repeats/8192
context, no inference cap/timeout/retry. Exact tags and failure handling are in the
plan. See the eventual linked report for actual outcomes; no production model is
changed automatically based on scores.

## Uncapped thinking baseline completed — 2026-10-27

The user explicitly requested thinking on with no added limit, to establish a
baseline. Qwen3.5 ran the same five datasets, production prompt, default sampling,
full dialogues, 3 repeats and the prior 8192 context. Actual options were
`num_ctx=8192`, `num_predict=-1`, `think=true`; no thinking budget, brief-reasoning
instruction, timeout or retry. Runtime code/inputs/checks match the earlier
thinking-off snapshot. No production code or settings were changed.

Result: 19 actual requests, 14 empty answers at `done_reason=length`, 11 female
passes skipped after male failure. Only 1/15 complete pairs, 65/660 checks
(9.85%), versus thinking off 11/15 pairs and 523/660 (79.24%). Request wall time
2232 seconds (37m 12s), versus 91.43 seconds off; 131,929 generated tokens.
Every length failure has prompt + generated tokens exactly 8192. The few returned
translations were good but are a selected subset; the context exhaustion prevents
an assessment of most intended outputs. This is not evidence against thinking
at all context sizes. Larger/native context and budgeted thinking remain separate,
unperformed experiments and require an explicit decision.

Details, manual review and reproduction:
[experiments/THINKING_BASELINE_2026-10-27.md](experiments/THINKING_BASELINE_2026-10-27.md).
Local ignored artifacts: `experiments/results/thinking-on-20261027-223158/`,
including raw thinking/replies, manifests, hashes, input/code snapshots, metrics,
per-request CSV, driver and analysis script. Changes remain uncommitted.

## Installed-model comparison completed — 2026-10-27

The user next requested the comparison of `qwen3.5:9b` and `qwen2.5:14b`. Both
were run on InkGallery v2 and all four synthetic fixtures: production prompt,
full dialogues, default sampling, 3 repeats, context 8192, thinking off for
Qwen3.5 and default for non-thinking Qwen2.5. Sixty actual requests; no retries,
model downloads, production model change or new commit. Checks were frozen.

Qwen2.5: 541/660 checks (81.97%), 3/30 structurally rejected replies.
Qwen3.5: 523/660 (79.24%), 4/30 rejected. Qwen2.5 copies unchanged female-pass
wording more consistently but remains unreliable; both fail the shared-gender
string and all three explicit-empty female cases. All valid outputs and seven
rejected replies were read. Full results, examples, evaluation blind spots and
reproducibility notes are in
[experiments/MODEL_COMPARISON_2026-10-27.md](experiments/MODEL_COMPARISON_2026-10-27.md).
Raw local logs, code/input snapshots, SHA-256 values, model metadata and commands:
`experiments/results/comparison-20261027-221323/` (Git-ignored).

The proposed Qwen3.5 thinking-on experiment was subsequently completed with the
same frozen suite/settings; see the latest section above. Do not silently change regexes or salvage rejected lines when
comparing to these scores. Genuine unseen mod text and independent Russian review
remain desirable before deployment.

## Latest evaluation work — 2026-10-27

The user approved improving the checks and adding unseen fixtures, with full
documentation. See [experiments/EVALUATION.md](experiments/EVALUATION.md) for the
implementation, limits, validation and next steps. The original pilot is preserved
in [experiments/PILOT_2026-10-27.md](experiments/PILOT_2026-10-27.md): 53 actual
requests, production/default 127/138 on the original checks, with serious errors
outside the checks. The raw local pilot logs remain in the ignored results folder.

InkGallery v2 now scores all 12 lines, flags leftover Latin text and incorrect
names/locations, and accepts more idiom variants. Separate male/female wording
flags appear in `pair_reviews.csv`; they do not rewrite text or affect winner
selection. Four synthetic fixtures (22 rows, 20 TRA strings) cover multiple NPCs,
ambiguous listeners, reuse and original female source variants. They are new to
the pilot, not independently curated or human-approved gold data. At fixture creation no live LLM
fixture translation or model comparison had been run; the subsequent comparison
is recorded above.

The harness now honors female source variants for all experimental prompts and
uses the same shared-string merge helper as production. Production's existing
merge block was extracted to `translation_common.merge_dialogue_rows`; production
instructions/settings are unchanged. References are only for tests/manual review,
never included in model requests. Use fresh result folders: old scores are not
comparable to v2. Test validation: 39 tests pass, including all-fixture/all-prompt/
both-scope reference-reply round trips without Ollama. Current evaluation changes
have not been committed; the user's earlier commit instruction applied to the
review fixes already committed as `f01ac30`.

## User instructions that remain in force

- **Do not commit** unless explicitly instructed. Commit `f01ac30` was explicitly requested and contains the review fixes.
- Agree on **any new approach or mechanism** with the user before implementing it.
  No silent limits, retries, partitioning, fallbacks, model changes or extra QA passes.
- Keep changes minimal. Preserve existing function flow; avoid cosmetic moves or
  refactoring unrelated to a demonstrated defect. Review against the relevant git
  baseline, not just an intermediate assistant version.
- Use complete dialogue graphs in requests. No automatic batching or splitting.
- Use the model's native context to make use of available GPU memory, rather than
  an arbitrary smaller context. No fixed generation cap (`num_predict=-1`) or
  client time cap. Explicit user overrides are distinct from imposed defaults.
- The LLM must handle complete Russian gender agreement: nouns, adjectives, verbs,
  pronouns and related wording. **The user rejected mechanical word replacement.**
  Do not implement or re-propose a noun/span patch workflow unless the user
  explicitly reopens that idea. The agreed female pass edits full lines with the LLM.
- Give brief progress reports during long-running work. Explain genuine test
  failures instead of silently restarting or changing the experiment.

## Current implementation

`translate_dialogs.py` keeps the original male-first, female-edit sequence:

1. Send the entire source dialogue for male Player1, with actor data and the
   relevant glossary. The model infers addressees from speakers and the graph.
2. Supply original English plus validated male Russian lines to a female-only edit
   request. NPC genders remain fixed. Require complete lines and exact copying of
   unaffected wording.
3. Each model response is JSON: `{"translations":{"1":"Russian text", ...}}`.
   Short request IDs map back to original metadata. Python writes the final CSV
   with original English/metadata plus `Russian_Male,Russian_Female`.
4. Both responses must validate before export. Existing ID/token/format checks are
   structural checks, not a proof of gender agreement, meaning or completeness.

Agreed fixes (2026-10-27): a TRA string reused by several rows of one CSV is sent once
and its translation copied to every row (previously copies could differ and the TRA
export failed); rejected replies are kept as `<name>.<male|female>.rejected.txt`;
capitalised glossary entries match case-sensitively and match English plurals.

Native context is read through `/api/show`. Thinking and sampling use model
settings by default; optional `--think` / `--no-think` and `--num-ctx` are explicit
user choices. No automatic retry, splitting, timeout, checkpoint/resume or repair
mechanism remains in the translator.

The `Addressee` field was removed by user decision: the parser cannot fill it
reliably, and explicit addressees did not prevent the @18 error. The prompt no
longer marks addressees "unknown" or forbids inferring them; the model infers them
from speakers and predecessors, and prefers gender-neutral wording when unclear.
Archived examples predate this change and still include addressee facts.

The shared `tra_format.py` and `translation_common.py` contain necessary literal
parsing, validation and atomic CSV writing. They are required runtime files.
TRA fixes preserve original female literals, both sounds, comments and literal
surroundings, reject conflicts, handle filename case, and avoid overwriting source
with failed/empty translations. See README for remaining parser boundaries.

Last automated verification (2026-10-27, Windows machine, after the review
fixes): 27 tests ran and 25 pass. The 2 grammar subprocess tests fail only because `chardet` is not
installed there. Re-run when code changes justify it:

```bash
python3 -m unittest discover -s tra_files_llm_translating/tests -v
```

## Live tests already performed

Do not repeat them blindly. Exact inputs, actor facts, prompts, raw replies,
Python-written CSVs, metrics and annotated Russian-first reviews are archived.

### Qwen3.5 9B — production JSON two-pass client

[Review](examples/inkgallery-json-two-pass/RUSSIAN_REVIEW.md)

- Same 12 InkGallery lines, explicit speaker/addressee facts, existing glossary.
- Native context 262144, approximately 14 GB, 100% GPU; no fixed output cap or split.
- Male 156.02 s / 9085 tokens; female 175.82 s / 10405 tokens.
- All structural checks passed. Earlier female @16 sentence omission did not recur;
  Cormyr became Кормира and seen stayed видел/видела.
- Still wrong: male @18 addressed female Velcealle with masculine verbs despite
  correct input metadata; female @16 retained путник; @48 produced как я делаю.
- Six identical strings and six variants are not equivalent to six correct shared
  translations. This output is **not approved**.

### Installed Qwen2.5 14B — same production test

[Side-by-side review](examples/inkgallery-qwen25-json-two-pass/RUSSIAN_REVIEW.md)

- User explicitly requested this comparison. Installed tag `qwen2.5:14b`, digest
  prefix `7cdf5a0187d5`.
- Same system prompt, English, roles, graph and glossary. Female input naturally
  contains this model's own male translation.
- This installed model reports native context **32768**; it was not a new imposed
  budget. Approximately 15 GB, 100% GPU; no fixed output cap, retry or splitting.
- Male 21.58 s / 374 tokens; female 10.86 s / 375 tokens. About 32 seconds total.
- Both @16 sentences preserved; путешественник/путешественница, понял/поняла,
  хотел/хотела and the idiom как у меня дела were handled better in this sample.
- Major remaining problem: systematic **вы/вас** for a singular addressee, contrary
  to the explicit **ты** instruction. Plural/formal agreement hides gender, so
  identical lines do not prove it understood Velcealle's or Player1's gender.
- Колпаковые Маги for Cowled Wizards needs terminology review.
- Eight identical lines/four variants. Output is **not approved**; the production
  default model remains `qwen3.5:9b`. Do not silently switch it based on this test.

Latest discussion: Qwen2.5 finished faster mainly because it generated **749**
tokens versus Qwen3.5's **19,490 including reasoning**. Measured decode rates were
about **44 vs 60 tokens/s**, respectively: Qwen2.5 was not decoding faster; it did
far less generation. Model defaults and native context differ, so this is not an
isolated architecture, parameter-count or decoding-speed benchmark.

### Earlier experiments

[Direct-CSV two-pass review](examples/inkgallery-two-pass/RUSSIAN_REVIEW.md)

The English input was valid. The model's male CSV had **five wrong-width rows**
because Russian commas were unquoted. That raw answer was passed to the female
editor, an avoidable test flaw. Female CSV was structurally valid but omitted the
second sentence of @16. Thus neither valid CSV nor valid JSON proves completeness.
The current JSON workflow eliminates that transport flaw; do not describe the
original English input as malformed.

One-request mandatory male/female JSON and shared-or-variants JSON were tried.
Tiny three-line tests succeeded; larger tests misgendered NPCs or labelled
masculine-only text as shared. They are rejected as the default. Do not infer
large-dialogue reliability from the tiny success.

The 34-line L#IGSTA questions/menu trial was stopped after 12 completed lines
because gender quality failed. **There is no completed or approved 34-line result.**
Fixed token caps, 12-row batching, retry feedback and splitting caused wasted
reasoning and were not approved; they were removed. See README for exact history.

Glossary case fix (2026-10-27, after review): every English entry in `dict.csv` is
capitalised, so an entry is treated as a proper noun (case-sensitive) only when its
Russian side is capitalised too. The 292 common nouns (Archmage → архимаг...) match in
any case again.

## 2026-10-27 code review findings — fixed with user approval

1. A reused TRA string with different speakers lists every speaker and gender in the
   prompt, plus a note that one translation must agree with all of them.
2. A string shared by two dialogue CSVs takes the translation already exported in
   the target folder (first file by name; the console names it). An old export
   therefore decides the wording: remove it to re-translate.
3. Glossary plurals are generated per entry (-s/-es/-ies, -f/-fe → -ves, -man → -men
   or -mans). `Rob` no longer matches "Robes".
4. Old `*.rejected.txt` files are removed when a file is processed again. A failure
   to write one no longer hides the validation error.
5. Cleanup: simpler merge bookkeeping; glossary text and actor list come from the
   merged rows already in memory. The user declined the regex speed change, because
   LLM time dominates.

## Remaining work — needs agreement, not automatic action

- **Agreed next step:** run the diagnostic grid in
  [experiments/README.md](experiments/README.md) (`diagnose_translation.py`) on the GPU
  machine to separate model ability, prompt framing, request size, thinking and
  sampling noise. It scores outputs against `experiments/inkgallery_checks.json`.
  Production code is unchanged by it. Change production only after reading its results.
  One command does everything: `python3 experiments/run_all.py` pulls the candidate
  models, runs the staged grid and writes `REPORT.md`. **Not run yet** (this machine
  has no GPU/Ollama); it was only checked against a mock Ollama server.
- Prompt variants agreed for that grid (2026-10-27): `examples` (six worked
  male/female examples) and `markup` (one request; the model writes each line once
  with `{masculine|feminine}` for Player1-dependent words and Python picks a side).
  The user approved `markup` as an **experiment only**. It is not the rejected
  mechanical replacement, because the model writes every word. It must not go into
  production without the user agreeing after seeing the results.
- Idea #3, liked by the user but **not implemented**: a separate read-back check
  where the model reports per line who "я"/"ты" are and their gender, and offers a
  corrected line only on a mismatch. The correction would go to a review column, not
  replace the translation automatically. Decide after the grid shows how often
  gender is still wrong.

- User may choose to test stricter singular-address instructions with Qwen2.5,
  discuss another model, or review/edit the drafts. No such next change is agreed.
- Do not claim omissions, semantic drift or gender are solved. Prompt improvements
  and structural checks help but do not establish reliable automatic translation.
- Agree on canonical terminology before changing the glossary. Cormyr already has
  Кормир in `dict.csv`; Cowled Wizards lacks an exact entry there.
- No additional linguistic reviewer model, sentence/length heuristics, parser-side
  addressee inference, guardrails or new experiment without agreement.

## Workspace and persistence

Original mod `/home/paladin/source/InkGallery-v1.5/` was not modified. Production
code/prompts were not changed during the latest model comparisons.

At handoff, `git status --short` lists README, this handoff, examples, tests,
`tra_format.py` and `translation_common.py` as **untracked**. Preserve these files:
some are required by the tracked scripts. A session restart keeps disk files, but
untracked files are not protected by git history. Do not commit or discard them
without instructions.

As of 2026-10-27 the new `experiments/` folder is untracked, and README, this handoff,
the tests and `translate_dialogs.py` have uncommitted changes. Nothing was committed.

Only extended transient traces/test runners live in `/tmp/translate-tra-inkgallery/`.
The important examples, exact requests/replies and metrics are already copied into
this repository; continuing should not depend solely on `/tmp`.

## Serving observation — 2026-10-30 morning

A/B has completed beholder and Moon Sisters. Sewers production repeat 1 male is
saved (2439.48 s / 497 tokens); its female pass has been pending since 02:18 UTC.
Host service logs show the last backend progress at 02:18:49 UTC saving prompt
cache (1831 tokens, 286.116 MiB), then no generation progress for seven hours.
This appears to be a serving/cache stall rather than active long generation.
Evidence: `prompt_ab/20261029-220151-recovered/SERVING_LOG_2026-10-30.txt`.
A new user choice is pending: restart serving backend and count current pass as
serving failure, or keep waiting. Native context and uncapped generation remain
unchanged either way. **Do not restart without the reply.** All three prior choices
still stand: no caps, whole-line verifier corrections, no commits before review.
Partial sewer male review sheet is under `experiments/review/20261029/`.

## Status after serving restart — 2026-10-30

The user approved restarting serving while preserving native context and uncapped
generation, recording the current pass as serving failure. Before the guarded
recovery script acted, the service restarted and the A/B request state changed,
so the script safely performed no restart. Old sewer female pass ended with
Remote end closed connection (27271.85 s); five subsequent male connections were
refused and females skipped. Preserve those outage records, do not score them as
linguistic ability. The original A/B manifest is finished with infrastructure errors.

Verifier queue is now RUNNING at `tra_files_llm_translating/experiments/translate_verify/20261030-095325`; session 94364,
queue/client PID 64134. It has four translation replies on InkGallery at
this update, no completed verifier/planted records. Native contexts, num_predict=-1.
Do not launch a duplicate verifier. Read current state before any recovery.

A one-off continuation is queued after verification: session 99354, PID
78159, state in `experiments/AB_TRANSPORT_CONTINUATION_QUEUE_2026-10-30.json`.
It issues only production repeats 2/3 and nouns repeats 1/2/3 for Sewers, whose
connections never reached Ollama; it excludes production repeat 1 entirely,
retaining the saved male and the serving-failed female as the user instructed.
No model response is retried. Inputs/options checked against frozen records.
The regular runners gain no automatic retry/resume behavior.

Completed review sheets: REFERENCE_REVIEW.csv, AB_BEHOLDER_REVIEW.csv,
AB_MOON_SISTERS_REVIEW.csv, and partial AB_SEWERS_R1_MALE_REVIEW.csv under
`experiments/review/20261029/`. Human review remains pending. No commits.
