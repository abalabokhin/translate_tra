// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKORLAS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKORLAS~

IF ~  Global("BD_KORLASZ_SURRENDER","GLOBAL",1)
!AreaCheck("BD0116")
~ THEN BEGIN 0 // from:
  SAY #64141 /* ~Мне нечего тебе сказать. Меня схватили, для меня всё кончено. Больше не приставай.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #46082 /* ~Не рассказывай мне об этом, кретин! Убей их!~ */
  IF ~~ THEN REPLY #46083 /* ~Легче сказать, чем сделать, моя леди.~ */ GOTO 2
  IF ~~ THEN REPLY #46084 /* ~Сдавайся, Корлаз! Тебе не обязательно умирать.~ */ GOTO 3
  IF ~~ THEN REPLY #46085 /* ~Сам Саревок пал передо мной. Ты и вправду думаешь, что у этого сброда есть шанс?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #46086 /* ~Посмотрим. Убейте их!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #46087 /* ~Но это же <CHARNAME>. Уничтожьте <PRO_HIMHER>! Убейте убийцу Саревока!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
AreaCheck("BD0130")
~ THEN BEGIN 4 // from:
  SAY #46126 /* ~Будь ты проклят, <CHARNAME>! Будь ты проклят, и всё, что ты защищаешь!~ [BD46126] */
  IF ~  IsValidForPartyDialogue("Faldorn")
~ THEN REPLY #46127 /* ~Это конец, Корлаз. Сдавайся и распускай своё войско нежити.~ */ DO ~SetGlobal("bd_plot","global",25)
~ EXTERN ~BDFALDOJ~ 2
  IF ~  !IsValidForPartyDialogue("Faldorn")
~ THEN REPLY #46127 /* ~Это конец, Корлаз. Сдавайся и распускай своё войско нежити.~ */ DO ~SetGlobal("bd_plot","global",25)
~ GOTO 5
  IF ~~ THEN REPLY #46128 /* ~Ты сдашься? Это твой единственный шанс. Пусть твои сообщники тоже сдадутся и избавься от костяных мальчиков.~ */ DO ~SetGlobal("bd_plot","global",25)
~ GOTO 5
  IF ~~ THEN REPLY #46129 /* ~Пусть твоё проклятье сошлёт меня на Нессус, но я с радостью возьму тебя с собой.~ */ DO ~SetGlobal("bd_plot","global",25)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2 4.3
  SAY #55681 /* ~Всё должно было быть по-другому. Саревок собирался изменить мир. Я сделала всё ради его цели, а ТЫ всё разрушил<PRO_HIMHER>.~ [BD55681] */
  IF ~~ THEN DO ~SetGlobal("BD_Korlasz_Fight","BD0130",1)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Xzar")
~ THEN DO ~SetGlobal("BD_Korlasz_Fight","BD0130",1)
Enemy()
~ EXTERN ~BDXZARJ~ 1
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #55682 /* ~Тогда давай вместе отправимся в Девять Кругов Ада - сейчас же!~ */
  IF ~~ THEN DO ~SetGlobal("BD_Korlasz_Fight","BD0130",1)
Enemy()
~ EXIT
END

IF ~  Global("bd_plot","global",25)
~ THEN BEGIN 7 // from:
  SAY #66936 /* ~Я... побеждена. Как и Саревок. Он собирался навсегда изменить Побережье Меча, а я собиралась стать частью этого.~ [BD66936] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #46130 /* ~Всё, что сейчас осталось - это пыль и руины. Я и мои последователи сдаёмся.~ [BD46130] */
  IF ~  OR(2)
IsValidForPartyDialogue("Shar-teel")
IsValidForPartyDialogue("Sharteel")
~ THEN REPLY #60689 /* ~Ты принял мудрое решение. Офицеры Пламенного Кулака ждут снаружи. Ступай же к ним.~ */ DO ~SetGlobal("bd_plot","global",26)
~ EXTERN ~BDSHARTJ~ 1
  IF ~  !IsValidForPartyDialogue("Shar-teel")
!IsValidForPartyDialogue("Sharteel")
~ THEN REPLY #60689 /* ~Ты принял мудрое решение. Офицеры Пламенного Кулака ждут снаружи. Ступай же к ним.~ */ DO ~SetGlobal("bd_plot","global",26)
~ GOTO 11
  IF ~  IsValidForPartyDialogue("Montaron")
~ THEN REPLY #46131 /* ~Бросай все свои вещи и вперёд. Пламенный Кулак сопроводит тебя на новую квартиру.~ */ DO ~SetGlobal("bd_plot","global",26)
~ EXTERN ~BDMONTAJ~ 1
  IF ~  !IsValidForPartyDialogue("Montaron")
~ THEN REPLY #46131 /* ~Бросай все свои вещи и вперёд. Пламенный Кулак сопроводит тебя на новую квартиру.~ */ DO ~SetGlobal("bd_plot","global",26)
~ GOTO 10
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46133 /* ~Корлаз, верная прислужница Саревока, сдаётся? Ну, нет. Есть только один способ тебе покинуть это место без цепей...~ */ DO ~SetGlobal("bd_plot","global",26)
~ EXTERN ~BDKHALIJ~ 9
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46133 /* ~Корлаз, верная прислужница Саревока, сдаётся? Ну, нет. Есть только один способ тебе покинуть это место без цепей...~ */ DO ~SetGlobal("bd_plot","global",26)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.5
  SAY #46135 /* ~Я бы позволила посадить себя в клетку. Но не приму смерть так легко.~ [BD46135] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Branwen")
~ THEN DO ~Enemy()
~ EXTERN ~BDBRANWJ~ 0
END

IF ~~ THEN BEGIN 10 // from: 8.3
  SAY #46136 /* ~Да будет так. Гнить в клетке или в гробнице - не много разницы.~ [BD46136] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",27)
SetGlobal("BD_KORLASZ_SURRENDER","GLOBAL",1)
AddexperienceParty(1000)
AddJournalEntry(59573,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("Xzar")
~ THEN DO ~SetGlobal("bd_plot","global",27)
SetGlobal("BD_KORLASZ_SURRENDER","GLOBAL",1)
AddexperienceParty(1000)
AddJournalEntry(59573,QUEST_DONE)
~ EXTERN ~BDXZARJ~ 2
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #46136 /* ~Да будет так. Гнить в клетке или в гробнице - не много разницы.~ [BD46136] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",27)
SetGlobal("BD_KORLASZ_SURRENDER","GLOBAL",1)
AddexperienceParty(1000)
AddJournalEntry(59573,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("Ajantis")
~ THEN DO ~SetGlobal("bd_plot","global",27)
SetGlobal("BD_KORLASZ_SURRENDER","GLOBAL",1)
AddexperienceParty(1000)
AddJournalEntry(59573,QUEST_DONE)
~ EXTERN ~BDAJANTJ~ 2
END

IF ~  Global("bd_child_plot","bd0120",7)
Range("bdimoedo",15)
!Dead("bdimoedo")
~ THEN BEGIN 12 // from:
  SAY #55681 /* ~Всё должно было быть по-другому. Саревок собирался изменить мир. Я сделала всё ради его цели, а ТЫ всё разрушил<PRO_HIMHER>.~ [BD55681] */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDIMOEDO~ 8
END

IF ~~ THEN BEGIN 13 // from:
  SAY #46204 /* ~Ты меня ранил.~ */
  IF ~~ THEN REPLY #46205 /* ~Ты меня ранила, леди. Я поверил тебе на слово. Ты сказала, что сдашься Кулаку.~ */ GOTO 15
  IF ~~ THEN REPLY #46206 /* ~Имоен, что здесь делаешь?~ */ EXTERN ~BDIMOEDO~ 9
  IF ~~ THEN REPLY #46207 /* ~Я сделаю ещё хуже, если ты не сдашься Кулаку - там за дверью.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #46208 /* ~А ты попробуй.~ */
  IF ~~ THEN EXTERN ~BDIMOEDO~ 8
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #46211 /* ~Я думала, мои силы побеждены. Но когда поступила новая информация, я пересмотрела свою позицию.~ */
  IF ~~ THEN EXTERN ~BDIMOEDO~ 7
  IF ~  IsValidForPartyDialogue("ajantis")
~ THEN EXTERN ~BDAJANTJ~ 5
END

IF ~~ THEN BEGIN 16 // from:
  SAY #46212 /* ~Мы разберёмся с ними быстро, уверяю. Сразу после того, как мы закончим с тобой.~ */
  IF ~~ THEN EXTERN ~BDIMOEDO~ 8
END

IF ~~ THEN BEGIN 17 // from:
  SAY #46218 /* ~Вы сделали то, ради чего пришли. Потратьте время в этом доме мертвых, если хотите. Теперь для меня это неважно.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 26
END

IF ~  GlobalGT("bd_plot","global",28)
AreaCheck("bd0120")
~ THEN BEGIN 18 // from:
  SAY #55700 /* ~Ты уже сделал достаточно для меня этой ночью. Мне ничего не нужно. Оставь меня на произвол судьбы.~ */
  IF ~~ THEN REPLY #55701 /* ~Если таково твоё желание, я уважаю его.~ */ GOTO 19
  IF ~  IsValidForPartyDialogue("montaron")
~ THEN REPLY #55702 /* ~Сделал достаточно? Разве что насыпал соль на твои раны...~ */ EXTERN ~BDMONTAJ~ 4
  IF ~  !IsValidForPartyDialogue("montaron")
~ THEN REPLY #55702 /* ~Сделал достаточно? Разве что насыпал соль на твои раны...~ */ GOTO 20
  IF ~  IsValidForPartyDialogue("quayle")
~ THEN REPLY #55703 /* ~Даже в руках Пламенного Кулака ты пытаешься командовать мной? Я восхищаюсь твоими нервами, если не твоим умом. Ты была дурой, что последовала за Саревоком, дура ты и теперь.~ */ EXTERN ~BDQUAYLJ~ 3
  IF ~  !IsValidForPartyDialogue("quayle")
~ THEN REPLY #55703 /* ~Даже в руках Пламенного Кулака ты пытаешься командовать мной? Я восхищаюсь твоими нервами, если не твоим умом. Ты была дурой, что последовала за Саревоком, дура ты и теперь.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #55704 /* ~Хорошо.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("alora")
~ THEN EXTERN ~BDALORAJ~ 1
END

IF ~~ THEN BEGIN 20 // from: 18.2 18.4
  SAY #55705 /* ~Ты находишь в этом удовольствие? Мучить сломленную и побежденную?~ */
  IF ~  IsValidForPartyDialogue("faldorn")
~ THEN REPLY #55706 /* ~Мне это не доставляет удовольствия. Я просто делаю то, что надо сделать.~ */ EXTERN ~BDFALDOJ~ 4
  IF ~  !IsValidForPartyDialogue("faldorn")
~ THEN REPLY #55706 /* ~Мне это не доставляет удовольствия. Я просто делаю то, что надо сделать.~ */ GOTO 21
  IF ~  IsValidForPartyDialogue("xan")
~ THEN REPLY #55707 /* ~Ты побеждена, Корлаз, но твой голос говорит мне, что ты вовсе не сломлена.~ */ EXTERN ~BDXANJ~ 1
  IF ~  !IsValidForPartyDialogue("xan")
~ THEN REPLY #55707 /* ~Ты побеждена, Корлаз, но твой голос говорит мне, что ты вовсе не сломлена.~ */ GOTO 23
  IF ~  IsValidForPartyDialogue("Xzar")
~ THEN REPLY #55708 /* ~Ты не сломлена, колдунья. Пока ещё нет.~ */ EXTERN ~BDXZARJ~ 3
  IF ~  !IsValidForPartyDialogue("Xzar")
~ THEN REPLY #55708 /* ~Ты не сломлена, колдунья. Пока ещё нет.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #55709 /* ~Тогда ты не достоин ничего, кроме презрения. Как такое жалкое существо, как ты, победил Саревока Анчева - загадка, которую я никогда не разгадаю.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 20.5 21.0
  SAY #55710 /* ~Мне нечего тебе сказать. Уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.3
  SAY #55711 /* ~Я почему-то уверена, что Великие Герцоги исправят это в короткие сроки. Мне больше нечего тебе сказать. Оставь меня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD0116")
~ THEN BEGIN 24 // from:
  SAY #45641 /* ~Ты! Ты тот, кто доставил меня в этот ад!~ [BD45641] */
  IF ~~ THEN REPLY #45642 /* ~Твои собственные преступления привели тебя к этому, Корлаз. Ты сговорилась с Саревоком против города. Ты будешь наказана за это.~ */ GOTO 25
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #45643 /* ~Ад? Твоей последней резиденцией был склеп. Дворец Герцогов выглядит, как шаг вперёд.~ */ EXTERN ~BDSAFANJ~ 21
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #45643 /* ~Ад? Твоей последней резиденцией был склеп. Дворец Герцогов выглядит, как шаг вперёд.~ */ GOTO 26
  IF ~~ THEN REPLY #45644 /* ~Я доставлю тебя в гораздо худшее место в короткие сроки.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #45645 /* ~Как и ты будешь наказан за убийство Саревока!~ [BD45645] */
  IF ~~ THEN GOTO 26
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 23
END

IF ~~ THEN BEGIN 26 // from: 24.2 25.0
  SAY #45646 /* ~Я была удивлена, когда меня забрали во дворец, а не в тюрьму. Теперь я знаю, что это было для того, чтобы герцоги могли мучить меня наедине. Ты думал, со мной будут обращаться справедливо? Справедливо? Я не ожидала никакой пощады, но даже я не ожидала этого... этот ужас.~ [BD45646] */
  IF ~~ THEN REPLY #65771 /* ~Что? Ты утверждаешь, что с тобой плохо обращались... пытали?~ */ GOTO 27
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #65772 /* ~По правде, я не думал о тебе вообще. Мне всё равно, что они с тобой делают.~ */ EXTERN ~BDSAFANJ~ 22
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #65772 /* ~По правде, я не думал о тебе вообще. Мне всё равно, что они с тобой делают.~ */ GOTO 27
  IF ~~ THEN REPLY #65773 /* ~Это не больше, чем ты заслужила.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 24.3 26.0 26.2 26.3
  SAY #45647 /* ~Я не ожидала от тебя большего, <CHARNAME>. Патетика. Теперь давайте закончим это!~ [BD45647] */
  IF ~~ THEN DO ~AddJournalEntry(61626,QUEST)
SetGlobal("BD_SPAWN_KORLASZ","BD0116",2)
Enemy()
~ EXIT
END
