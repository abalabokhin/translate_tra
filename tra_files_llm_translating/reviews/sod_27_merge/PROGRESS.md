# SoD 2.7 merge review: progress

Updated 2026-12-27. Replace outdated text here, do not append a log.

**File being corrected:** `/home/paladin/source/sod_rus/sodrus/tra/sod-russian.tra` (English beside it).
Fixes are applied to the working copy only; the user commits.

## Where we are

| | Strings |
|---|---|
| Changed by the merge (`55a674c`) after @34935 | 1473 |
| Reviewed with the user | 68 |
| Left | 1405 (982 in dialogs, 423 in no D file) |
| of them @35068-@35331: already read, drafts below | 53 |
| of them after @35331: not read yet | 1352 |

191 strings are edited so far, counting unchanged neighbours in the same dialogs.
Full list of what is left, by dialog: `left.txt`.

**Next: item 96, @57353 (25853), @57355, @57356**, Corwin and player at the Iron Throne building, BDSCHAEL states 101-102. Shown to the user on 2026-12-27 but not answered yet: show again, not applied. Then @57358-@57366 (states 104-106). Items 1-95 are closed.

Then: the rest of BDSCHAEL (Corwin) after state 106, the other Corwin drafts, Skie, Entar, Imoen, then `left.txt` from @35332.

## How we work

- ONE item per message: @id (line), who -> whom, previous line (EN + RU), EN, now, fix, short why. The user says "ok" or writes the wording.
- A related line (the previous one, the reply) may be offered in the same message. If the user does not mention it, it is approved.
- Re-check later drafts against wording already accepted, since the lines answer each other.
- Scope: changed strings, plus unchanged ones in the same dialogs that need fixing. Cut strings: judge how they sound.
- Do not propose a change that is only as good as the current text; there must be a real benefit (user, about @35125).
- If a line only needs wording the user has already approved and raises no other question, fix it without asking, then report it (user, 2026-12-27).
- Obvious format bugs: fix without asking, then report.
- Rules: «мы по-русски так не говорим»; `TRANSLATION_RULES` in `translate_dialogs.py` (no чёрт, «люди» only for humans, ты for one person).

## Wording the user has settled

- жрец Цирика (Tiax), not священник; «которого держат в штаб-квартире Пламенного Кулака», not «содержащийся».
- путешественники из Рашемена, not «путешественники рашеми». таверна Эльфийская Песня (not «Эльфийской Песни»). Эльтан.
- капитан Корвин: lowercase inside a sentence. зазывала (Робель), not глашатай.
- Not a bare «Пошли.» in Corwin's lines: «Пошли уже» / «Пошли скорее». Corwin ending a talk: «Давай двигаться дальше»; the player: «Пойдём дальше», «Пойдём, у нас дела».
- «Хорошо», without a needless «Ну». «обитатель», not «житель», for Coran.
- «ты льстишь себе» is fine. «все, кого мы знаем» is not the same as «знакомые».
- "call it a night" -> «пора закругляться», not «пора отдыхать». Corwin: «наши отношения» «деловые», not «профессиональные».
- Shorter and livelier beats literal: «с Сафаной не соскучишься», «Интересно - не то слово».

## Tools (run with `python3`)

- `ctx.py DIALOG FROM TO`: dialog states with EN and current RU, line numbers. Example: `ctx.py BDSCHAEL 79 88`.
- `fix.py ID COUNT OLD NEW`: exact replacement inside one @ID line; stops if OLD does not occur COUNT times. One-line entries only.

## Drafts not shown yet

Check each against the English and the accepted wording before showing.

**Corwin (BDSCHAEL and others)**
- @57353 Какие у меня могут быть дела в бывшем оплоте Саревока? (now a case error: «в средоточие»)
- @57355 После битвы с Саревоком я тут впервые... и заходить внутрь мне не очень-то хочется. («сразился» has no female variant)
- @57356 «После того, как ты покончил с Саревоком,» -> «После твоей победы над Саревоком» (same reason; the rest unchanged)
- @67286 (BDSCHAEL state 0): Corwin is female: «Я уверена, что...»; and «освободят комнату для героя» (one entry, two variants) / @64609 "your friend" is singular (Имоен), now «твои друзья»
- @52832 Не думаю, что Бу понравится не спать тем способом, который они имеют в виду. / @52833 У меня перед глазами одни задницы... Злые задницы, которым мы надаём пинков! / @52834 И то, чему мы можем помешать.
- To check: 57358, 57361, 57363, 57364, 57366 («Вау»), 60943 (mistranslated), 60961, 60978 and 60997 (Corwin is female), 60970, 60994, 62538, 39876, 39878-39890, 44525 (case), 44537, 52830, 52839

**Skie and the servant**
- @35182 Если ты здесь, чтобы убить меня, то выходит у тебя неважно. А если чтобы позлить - поздравляю, справляешься на славу.
- @35211 Нет, послушай, я правда записалась! Под вымышленным именем - папа бы ни за что не разрешил, - но меня приняли. Завтра я отправляюсь на север вместе с тобой! / @35213 ...Но меня приняли.
- @35218, @35221 спи дальше... Ой, тебе, похоже, спать уже некогда. Скоро увидимся.
- @35223 Нет, правда. Честно!
- @35228 ...Чего мы только вместе не вытворяли! Мы с ним занимались любовью под луной и тянули золото из папочки, а потом Элдот бросил меня ради какой-то потаскухи.
- @35241 ...и не знал, как поскорее избавиться от меня, свинья.
- @35249 Простите, милорд/миледи. Не буду вам мешать.

**Entar**
- @35269, @35295 ...пойти мне наперекор... Уверяю тебя, меня это тоже не радует.
- @35275 begins: Осталось ещё кое-что.
- @35278 И ещё кое-что. Мало кто из твоих спутников будет знать, кто такая Скай на самом деле. И никаких поблажек от Пламенного Кулака она получать не должна.
- @35294 В этом городе о ней и не такое говорят.
- @35296 Жаловаться ей будет некому. Приказ ясен: обращаться с ней как с любым другим бойцом Кулака. ...

**Imoen**
- @35313 Не-а, не готова. Не надо нам идти на север и связываться с этим Освободительным походом, <CHARNAME>. Это... это плохая затея.
- @35318 Я иду на поправку, но и тебе нужно исцелиться. И не только от ран, полученных в бою с Саревоком, - это всего лишь порезы да шрамы. Тебе нужно примириться с... ну, ты понимаешь. С тем, кто ты есть. Пусть "Сияющей Леди" займётся кто-нибудь другой. Пожалуйста.
- @35320 Я бы и рад/рада, но Каэлар не оставила мне выбора.
- @35322 Нельзя допустить, чтобы Каэлар и её Освободительный поход снова на нас напали.
- @35348 consider «Плетение»
- @35350 Мне казалось, ты покрепче, Имоен. Раз ты так настроена, лучше тебе с нами не ходить. Обуза мне не нужна.
