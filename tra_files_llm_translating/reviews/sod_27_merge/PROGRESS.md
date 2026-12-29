# SoD 2.7 merge review: progress

Updated 2026-12-28. Replace outdated text here, do not append a log.

**File being corrected:** `/home/paladin/source/sod_rus/sodrus/tra/sod-russian.tra` (English beside it).
Fixes are applied to the working copy only; the user commits.

## Where we are

All 1405 strings that were left (`left.txt`) are reviewed. On 2026-12-27 the user asked to stop the one-by-one
approval: Claude fixes everything, the user checks `git diff` in `sod_rus` and asks questions.
About 4700 entries are changed since `3ae77c8`: merge strings plus lines of the same dialogs.
A second pass (2026-12-27) read the 12,294 lines of the 158 reviewed dialogs that were still unchanged and fixed only
clear errors (wrong meaning, gender, typos, ты/вы, oaths): 1553 entries. Lines outside these dialogs were not read.

**Next:** the user reads the review from **@38000** on (user, 2026-12-28) and asks about single ids. Up to @37000 it is committed in
`sod_rus` as `56235ef`; the fixes of @37009-@37942 (99 lines) are on top of it, and the user commits them.
To see what is left to read: `git diff --word-diff=color -U0 3ae77c8 -- sodrus/tra/sod-russian.tra`. Claude never commits in `sod_rus`.

On 2026-12-28 the user objected to an edit that was only different, not better (@36325). All 4273 reworded lines after @36326 were
read again and 787 of them were restored to the text of `3ae77c8` (ids: `reverted_2026-12-28.txt`). Do not reword these lines again
without a real defect. About 15 real errors found on the way were fixed.

How a question goes: the user names an id (sometimes only its last digits). Show the lines around it in dialog order with
the speaker, say what the English means, then a better wording. A complaint or the user's own wording: apply it at once.
A bare question: propose and ask. After a change look for the same English text elsewhere (`@35858` = `@35866`) and at the
neighbours. Say so when a string is used in no dialog. Answer in the language of the user's message.

**Settled wording**

- Decided by the user (2026-12-27) and applied:
  - Quest "The Cabal": «Клика тёмных магов».
  - Shield "The Suncatcher": «Ловец солнца».
  - "Sharran": «шарранин», feminine «шарранка», plural «шарране», lower case; «шарранцы» only as a contemptuous form
    (Si1ver's answer, 2026-12-28; also in dict.csv). SoD has only @47195 and @59105, both «шарранка».
  - "Deva": «дева» (ангельская дева) in all games, not «дэв». "recruit": «завербовать», not «нанять».
  - "I don't answer to you": «я перед тобой не отчитываюсь» / «не подчиняюсь», not «не отвечаю тебе». «Не собираюсь тебе отвечать» is fine
    only as a reply to a question. "I am yours to command" said to a commander: «Я в вашем распоряжении» even where they are on ты (@37522).
  - Minsc's "butt-kicking": «надирать задницы», as in BG1EE and BG2EE. Gods «существовали», not «жили»; gods «благоволят» someone.
  - Months: the BG2EE forms are the canon for all games and mods: «Чез», «Альтуриак» (user, 2026-12-28; also in dict.csv).
    SoD has no month names.
  - "Wight": «пожиратель», as in BG2EE and IWDEE (also in dict.csv); Imbued Wight «Кровавый пожиратель», Cold Wight «Холодный пожиратель».
  - "Bloom-Sac": «споровый мешок» in the item, dialogs and journal.
  - "Vigilant": «вигилант» stays for now.
  - @35841 (Caelar) deliberately ends with the text of @35842, which the game never shows: the player's replies
    @35844-@35846 answer it. The voice file does not contain it (user, 2026-12-27).
  - Quest "The Uncommon Cold": mold is «плесень», «заплесневелая кора», not «мох».
  - ты is the standard between the player and NPCs; вы only for dukes, kings and other important persons. General
    Stonehand and Alyth Elendara (who says ты in BG1EE too): ты.
    All SoD dialogs were checked (about 270 lines moved to ты). «вы» to one person stays on purpose for: the player to the dukes,
    to the nobles (Delend, Araya, Therton, Dushvik) and to Lieutenant Kharm and Captain Dreon (disguise, «сэр»); palace
    servants to the player (BDPOOL02, BDSERV, BDFKSER1); mock politeness: «Ваше Высочество» (@39579, @70083),
    «сэр» to Bence (@35907), Wilch's sigh «Как вам угодно, милорд» (@36006).
    «ты, сэр» sounds wrong to the user: a line with «сэр», «мэм» or «господин» keeps вы, and so do passers-by, soldiers and
    traders who say «милорд» in one or two lines (38 lines went back to вы, Byzon's first questions and all of Kazzrem's among them). A character who
    otherwise says ты keeps ты with «милорд» (Alyth, Pritchard, Waizahb). The tag <PRO_SIRMAAM> is «мой друг», so it goes with ты.
    Open: in BG1EE the player says ты to the dukes (Eltan @1451, @11815; Belt @2301; Liia @2280), in SoD вы. The user keeps
    вы in SoD for now and will decide later (2026-12-27).

## How we work

- Fix without asking, following the rules below; the user reviews the diff and commits.
- A female variant is a normal option: if the natural sentence depends on the player's gender, add one instead of
  rephrasing (user, 2026-12-27).
- Do not make a change that is only as good as the current text (user, about @35125).
- Rules: «мы по-русски так не говорим»; `TRANSLATION_RULES` in `translate_dialogs.py` (no чёрт, «люди» only for humans,
  ты for one person). Exception: the player says «вы» to the dukes, as the whole file does.

## Wording the user has settled

- жрец Цирика (Tiax), not священник; «которого держат в штаб-квартире Пламенного Кулака», not «содержащийся».
- путешественники из Рашемена, not «путешественники рашеми». таверна Эльфийская Песня (not «Эльфийской Песни»). Эльтан.
- капитан Корвин: lowercase inside a sentence. зазывала (Робель), not глашатай.
- Not a bare «Пошли.» in Corwin's lines: «Пошли уже» / «Пошли скорее». Corwin ending a talk: «Давай двигаться дальше»; the player: «Пойдём дальше», «Пойдём, у нас дела».
- «Хорошо», without a needless «Ну». «обитатель», not «житель», for Coran.
- «ты льстишь себе» is fine. «все, кого мы знаем» is not the same as «знакомые».
- "call it a night" -> «пора закругляться», not «пора отдыхать». Corwin: «наши отношения» «деловые», not «профессиональные».
- No bare «ещё раз - и...» («ещё раз такое повторится - и...»), no «опасновато», «людей» -> «тех, кого» / «бойцов» / «новобранцев».
- A reply must pick up the word it answers (a joke, an echo): change the pair of lines, not one of them.
- Shorter and livelier beats literal: «с Сафаной не соскучишься», «Интересно - не то слово».

## Tools (run with `python3`)

- `show.py ID...`: EN, current RU, RU before the review (`3ae77c8`), RU before the merge, and the dialogs that use the string.
- `ctx.py DIALOG FROM TO`: dialog states with EN and current RU, line numbers. Example: `ctx.py BDSCHAEL 79 88`.
- `fix.py ID COUNT OLD NEW`: exact replacement inside one @ID line; stops if OLD does not occur COUNT times. One-line entries only.
