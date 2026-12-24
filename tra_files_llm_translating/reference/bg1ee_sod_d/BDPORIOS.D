// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPORIOS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPORIOS~

IF ~  Global("BD_SPEAKER_THREAT","BD0120",1)
~ THEN BEGIN 0 // from:
  SAY #63953 /* ~Ты опоздал. Он уже исчез.~ [BD63953] */
  IF ~~ THEN REPLY #63954 /* ~О чём ты говоришь?~ */ DO ~SetGlobal("BD_SAREVOK_SWORD","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #63955 /* ~Кто исчез? Что ты там бормочешь?~ */ DO ~SetGlobal("BD_SAREVOK_SWORD","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #63956 /* ~Ты тратишь последние минуты жизни на болтовню. Я иду за тобой.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #65042 /* ~Разве ты здесь не за его мечом? Я думал...~ [BD65042] */
  IF ~~ THEN REPLY #65043 /* ~Я пришел за Корлаз. Если она сдастся, я позабочусь, чтобы Пламенный Кулак с вами обошёлся справедливо.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #65044 /* ~Расскажи подробнее об этом мече. Зачем мне он нужен и где он?~ */ EXTERN ~BDKHALIJ~ 6
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #65044 /* ~Расскажи подробнее об этом мече. Зачем мне он нужен и где он?~ */ GOTO 2
  IF ~~ THEN REPLY #65045 /* ~Не думай. Ты явно не привык к этому.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #65047 /* ~Я и так сказал слишком много. Всё, что тебе нужно знать — что тебя тут ждёт смерть. Возвращайся, пока не поздно.~ [BD65047] */
  IF ~~ THEN DO ~SetGlobal("BD_SPEAKER_THREAT","BD0120",2)
ActionOverride("BDCUTSP6",DestroySelf())
MoveToPointNoInterrupt([1305.705])
JumpToPoint([846.534])
Face(SE)
~ EXIT
  IF ~  Global("BD_SAREVOK_SWORD","GLOBAL",1)
~ THEN DO ~AddJournalEntry(66955,QUEST)
SetGlobal("BD_SPEAKER_THREAT","BD0120",2)
ActionOverride("BDCUTSP6",DestroySelf())
MoveToPointNoInterrupt([1305.705])
JumpToPoint([846.534])
Face(SE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 1.3
  SAY #63957 /* ~Ну Тимора с тобой. Если ты настолько глуп, чтобы встать на пути Корлаз, тебе потребуется вся удача, какая возможна.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPEAKER_THREAT","BD0120",2)
ActionOverride("BDCUTSP6",DestroySelf())
MoveToPointNoInterrupt([1305.705])
JumpToPoint([846.534])
Face(SE)
~ EXIT
  IF ~  Global("BD_SAREVOK_SWORD","GLOBAL",1)
~ THEN DO ~AddJournalEntry(66955,QUEST)
SetGlobal("BD_SPEAKER_THREAT","BD0120",2)
ActionOverride("BDCUTSP6",DestroySelf())
MoveToPointNoInterrupt([1305.705])
JumpToPoint([846.534])
Face(SE)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #45998 /* ~Отступи, <CHARNAME>. Отступи, и ты сможешь пережить это.~ [BD45998] */
  IF ~  False()
Dead("BDKORLAS")
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #64803 /* ~Корлаз мертва. У вас не осталось командира. Сдавайтесь, и я сохраню ваши жизни.~ */ GOTO 15
  IF ~  False()
Dead("BDKORLAS")
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #64803 /* ~Корлаз мертва. У вас не осталось командира. Сдавайтесь, и я сохраню ваши жизни.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #45999 /* ~Опусти свое оружие. Я не хочу навредить тебе.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #45999 /* ~Опусти свое оружие. Я не хочу навредить тебе.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #46000 /* ~Так сказал последний из ваших... ну, мог бы сказать, не убей я его до этого.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #46000 /* ~Так сказал последний из ваших... ну, мог бы сказать, не убей я его до этого.~ */ GOTO 11
  IF ~  OR(4)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Kit(Player1,BARBARIAN)
~ THEN REPLY #46001 /* ~Нападёшь на меня и умрёшь. Это неминуемо как восход солнца по утру.~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #46002 /* ~Хочешь, чтобы я отступил<PRO_HIMHER>? Ты верно шутишь.~ */ EXTERN ~BDDORNJ~ 0
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #46002 /* ~Хочешь, чтобы я отступил<PRO_HIMHER>? Ты верно шутишь.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46003 /* ~Ты убил наших друзей? Пришло время заплатить!~ */
  IF ~~ THEN DO ~AddJournalEntry(56382,QUEST)
SetGlobal("bd_porios_plot","bd0120",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46004 /* ~...Я слушаю.~ */
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #46005 /* ~Я убил Саревока - он не оставил мне выбора. Тебя так мало заботит твоя жизнь, что хочешь закончить так же?~ */ GOTO 8
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #46005 /* ~Я убил Саревока - он не оставил мне выбора. Тебя так мало заботит твоя жизнь, что хочешь закончить так же?~ */ GOTO 11
  IF ~  Class(Player1,BARD)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #46006 /* ~Посмотри на себя - живешь как крыса в этом доме мёртвых. Ты служишь Саревоку, и это твоя награда? Нет. Ты и так уже отдал своему кровожадному хозяину слишком много. Не жертвуй из-за него долгой и продуктивной жизнью.~ */ GOTO 8
  IF ~  Class(Player1,BARD)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #46006 /* ~Посмотри на себя - живешь как крыса в этом доме мёртвых. Ты служишь Саревоку, и это твоя награда? Нет. Ты и так уже отдал своему кровожадному хозяину слишком много. Не жертвуй из-за него долгой и продуктивной жизнью.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,15,CHR)
OR(2)
Class(Player1,PALADIN)
Class(Player1,CLERIC)
OR(3)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
Alignment(Player1,LAWFUL_GOOD)
~ THEN REPLY #46007 /* ~Саревок мёртв - ты ничего не получишь, служа ему, зато потерять можешь очень многое. Прошу, сдавайся. Покончи с этим безумием.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,16,CHR)
OR(2)
Class(Player1,PALADIN)
Class(Player1,CLERIC)
OR(3)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
Alignment(Player1,LAWFUL_GOOD)
~ THEN REPLY #46007 /* ~Саревок мёртв - ты ничего не получишь, служа ему, зато потерять можешь очень многое. Прошу, сдавайся. Покончи с этим безумием.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #46008 /* ~Хорошее начало. Теперь опусти своё оружие, и я, клянусь честью, позволю тебе жить, чтобы увидеть ещё один рассвет.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #46008 /* ~Хорошее начало. Теперь опусти своё оружие, и я, клянусь честью, позволю тебе жить, чтобы увидеть ещё один рассвет.~ */ GOTO 11
  IF ~~ THEN REPLY #46009 /* ~Я не хочу тебя слушать, идиот. Я желаю, чтобы ты умер.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.8 6.8
  SAY #46010 /* ~Если мы должны умереть, то не будем делать это в одиночку!~ */
  IF ~~ THEN DO ~AddJournalEntry(66638,QUEST)
SetGlobal("bd_porios_plot","bd0120",2)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 0
END

IF ~~ THEN BEGIN 8 // from: 4.2 4.4 4.6 6.0 6.2 6.4 6.6
  SAY #46012 /* ~Саревок хорошо заплатил нам за услугу, но теперь он мертв, и я не желаю присоединиться к нему. Всем опустить оружие.~ */
  IF ~  GlobalGT("BD_SAREVOK_SWORD","GLOBAL",0)
~ THEN REPLY #65056 /* ~Я видел тебя раньше, кричащим над пропастью. Ты упоминал меч, который, кажется, искал. Какой меч?~ */ DO ~SetGlobal("BD_SAREVOK_SWORD_JOURNAL","LOCALS",1)
~ GOTO 9
  IF ~~ THEN REPLY #46017 /* ~Пламенный Кулак ждёт снаружи. Сдайтесь им.~ */ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 8.0 15.0
  SAY #65057 /* ~Меч Саревока. Мы украли лезвие из Дворца Герцогов. Но ты же его убил – я думал, ты считаешь этот меч своим.~ [BD65057] */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #65058 /* ~Зачем ты украл меч?~ */ EXTERN ~BDSAFANJ~ 0
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #65058 /* ~Зачем ты украл меч?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #65059 /* ~И я имею на это право. Я покончил<PRO_HIMHER> с Саревоком... его клинок теперь мой. Но зачем он ТЕБЕ?~ */ EXTERN ~BDSAFANJ~ 0
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #65059 /* ~И я имею на это право. Я покончил<PRO_HIMHER> с Саревоком... его клинок теперь мой. Но зачем он ТЕБЕ?~ */ GOTO 10
  IF ~~ THEN REPLY #65060 /* ~Хватит болтать. Пламенный Кулак ждёт снаружи. Сдайтесь им.~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.3
  SAY #65061 /* ~Корлаз нам приказала. У нее был покупатель, который предложил кучу денег. Хватило бы, чтобы вытащить нас всех из города. Это всё, что я знаю.~ */
  IF ~~ THEN REPLY #65062 /* ~Ладно. Пламенный Кулак ждёт снаружи. Сдайтесь им.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 4.1 4.3 4.5 6.1 6.3 6.5 6.7
  SAY #46013 /* ~Я оставлю свой клинок в твоих потрохах, дворняга!~ [BD46013] */
  IF ~~ THEN DO ~AddJournalEntry(66638,QUEST)
SetGlobal("bd_porios_plot","bd0120",2)
Enemy()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 12 // from:
  SAY #46015 /* ~Саревока больше нет, парень! Мертвец не может платить из могилы, и я не хочу, чтобы ты присоединился к нему. Брось свое оружие!~ */
  IF ~~ THEN GOTO 13
END

IF ~  False()
~ THEN BEGIN 13 // from: 12.0
  SAY #46016 /* ~Дверь гробницы заперта, но у меня есть ключ. Вот, держи. И что же нам теперь делать?~ */
  IF ~~ THEN REPLY #46017 /* ~Пламенный Кулак ждёт снаружи. Сдайтесь им.~ */ GOTO 14
  IF ~~ THEN REPLY #46018 /* ~Убирайтесь отсюда.~ */ GOTO 14
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #60685 /* ~На твоём месте я бы улепётывал со всех ног, если бы на хвосте у меня висели демоны. И опять же на твоём месте, я бы сомневался, что смогу уйти далеко. И если чувствуешь, что тебе не повезёт, а я бы чувствовал именно так, то иди и сдайся офицерам Пламенного Кулака, которые ждут у входа в склеп.~ */ GOTO 14
  IF ~  Class(Player1,PALADIN_ALL)
~ THEN REPLY #60686 /* ~Молись своим богам, чтобы Совет Четверых оказался благосклонней, чем твой хозяин Саревок.~ */ GOTO 14
  IF ~~ THEN REPLY #46019 /* ~Мне всё равно. Просто держитесь от меня подальше.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 8.1 9.4 10.0 13.0 13.1 13.2 13.3 13.4
  SAY #46020 /* ~Мы сделаем, как ты говоришь. Вот, возьми ключ. Тебе нужно пройти на нижний уровень склепа, там находится Корлаз.~ */
  IF ~~ THEN DO ~SetGlobal("bd_porios_plot","bd0120",1)
GiveItem("BDKEY05",Player1)
SetGlobal("BD_PORIOS_SURRENDER","GLOBAL",1)
AddJournalEntry(66638,QUEST)
~ EXIT
  IF ~  Global("BD_SAREVOK_SWORD_JOURNAL","LOCALS",1)
~ THEN DO ~SetGlobal("bd_porios_plot","bd0120",1)
GiveItem("BDKEY05",Player1)
SetGlobal("BD_PORIOS_SURRENDER","GLOBAL",1)
AddJournalEntry(66637,QUEST)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 15 // from: 4.0
  SAY #64804 /* ~Корлаз мертва? Должно быть ты не меньше опасен, чем распевают барды. Всем сложить оружие! Нет смысла нам умирать тоже.~ [BD64804] */
  IF ~  GlobalGT("BD_SAREVOK_SWORD","GLOBAL",0)
~ THEN REPLY #65056 /* ~Я видел тебя раньше, кричащим над пропастью. Ты упоминал меч, который, кажется, искал. Какой меч?~ */ GOTO 9
  IF ~~ THEN REPLY #64806 /* ~Пламенный Кулак ждёт снаружи. Следуйте к ним для ареста.~ */ GOTO 16
END

IF ~  False()
~ THEN BEGIN 16 // from: 15.1
  SAY #64805 /* ~Мы сделаем, как ты скажешь.~ [BD64805] */
  IF ~~ THEN DO ~SetGlobal("bd_porios_plot","bd0120",1)
SetGlobal("BD_PORIOS_SURRENDER","GLOBAL",1)
AddJournalEntry(56381,QUEST)
~ EXIT
END
