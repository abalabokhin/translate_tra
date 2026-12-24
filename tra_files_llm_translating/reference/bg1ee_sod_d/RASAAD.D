// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RASAAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RASAAD~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #29019 /* ~Как убывает и исчезает полная луна, так и наш союз подошел к концу. Молюсь, чтобы настал тот день, когда мы снова вместе будем путешествовать по королевствам. Я вернусь в Нашкель, и если ты когда-нибудь захочешь узнать больше про Орден Солнечной Души, прошу, обращайся ко мне не стесняясь.~ [RSADD1] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 30 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
AreaCheck("AR4800")
~ THEN BEGIN 1 // from:
  SAY #28625 /* ~Видишь? Подобные трюки легко выполнять, когда научишься концентрировать свою энергию, обратившись к сиянию Селуне.~ [RSA101] */
  IF ~~ THEN REPLY #28626 /* ~Что именно ты тут делаешь?~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",1)
SetGlobal("RASAAD_FIRST_MEETING","LOCALS",1)
~ GOTO 2
  IF ~~ THEN REPLY #28627 /* ~Ты какой-то цирковой артист?~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",1)
SetGlobal("RASAAD_FIRST_MEETING","LOCALS",1)
~ GOTO 3
  IF ~~ THEN REPLY #28628 /* ~Могу поспорить, ты не сможешь сделать это, одновременно жонглируя топором, миской супа и ежом.~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",1)
SetGlobal("RASAAD_FIRST_MEETING","LOCALS",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 30.0
  SAY #28629 /* ~Благодарю за проявленный интерес. Меня зовут Расаад. Я всего лишь демонстрирую некоторые способы, которыми мы, монахи Солнечной Души, отражаем свое духовное просвещение посредством физической активности.~ [RSA102] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #28630 /* ~Нет, но я понимаю, почему тебе пришла такая мысль. Меня зовут Расаад. Я всего лишь демонстрирую некоторые способы, которыми мы, монахи Солнечной Души, отражаем свое духовное просвещение посредством физической активности.~ [RSA103] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #28631 /* ~Пожалуй, пока нет, но продолжив совершенствовать физические и умственные способности, направляя свое внутреннее восприятие наружу, я смогу делать такие трюки. Меня зовут Расаад, я всего лишь скромный монах Ордена Солнечной Души.~ [RSA104] */
  IF ~~ THEN GOTO 5
END

IF WEIGHT #2 /* Triggers after states #: 30 even though they appear after this state */
~  Global("RASAAD_FIRST_MEETING","LOCALS",1)
~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #28632 /* ~Могу я рассказать тебе больше об Ордене Солнечной Души?~ [RSA105] */
  IF ~~ THEN REPLY #21151 /* ~Да, давай.~ */ DO ~SetGlobal("RASAAD_FIRST_MEETING","LOCALS",2)
~ GOTO 6
  IF ~  PartyGoldGT(1)
~ THEN REPLY #28633 /* ~Послушай, если тебе просто нужны деньги, вот возьми несколько золотых. Только не трать все сразу же.~ */ DO ~SetGlobal("RASAAD_FIRST_MEETING","LOCALS",2)
~ GOTO 7
  IF ~~ THEN REPLY #28634 /* ~Нет, у меня нет на это времени.~ */ DO ~SetGlobal("RASAAD_FIRST_MEETING","LOCALS",2)
~ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #28635 /* ~Орден Солнечной Души был основан во времена...~ [RSA106] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 0
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #28636 /* ~Хоть я и благодарен тебе за монеты, я был бы рад предложить тебе кое-что в...~ [RSA107] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 0
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #28637 /* ~Понимаю. Пусть Селуне благословит тебя в твоих странс...~ [RSA108] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 0
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28638 /* ~Я пришел не драться, а показать несколько...~ [RSA110] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 1
END

IF ~~ THEN BEGIN 10 // from:
  SAY #28639 /* ~Я не боюсь защищаться, но и не ищу бесцельных конфликтов. Наоборот, я хочу поделиться озарением Лунной Девы.~ [RSA112] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 2
END

IF ~~ THEN BEGIN 11 // from:
  SAY #28640 /* ~Монахи Солнечной Души в равной мере использует ум, тело и дух, но не для того, чтобы доказать свое превосходство в бою. Они, скорее, стремятся улучшить жизнь окружающих.~ [RSA114] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 3
END

IF ~~ THEN BEGIN 12 // from: 14.0
  SAY #28641 /* ~Спасибо. Это не всегда легко. Честно говоря, я не против хорошей драки, если это улучшит мои навыки или защитит правое дело. Драка с этим мужчиной никому не принесла бы пользы.~ [RSA116] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 13 // from: 14.1
  SAY #28642 /* ~Да, твоя правда. Многих интересуют лишь физические воздействия. Чтобы достичь истинного просветления, нужно совместить физическое с умственным и духовным.~ [RSA117] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 14 // from:
  SAY #28643 /* ~Может показаться и так, но правда в том, что я использую свои боевые навыки только, когда они необходимы, а не ради чьей-то потехи.~ [RSA118] */
  IF ~~ THEN REPLY #28644 /* ~Ладно. Поверю тебе на слово.~ */ DO ~ActionOverride("RSCOMN01",EscapeArea())
~ GOTO 12
  IF ~~ THEN REPLY #28645 /* ~Эй, а мне казалось, я выскажу общее мнение, упомянув, что хорошая драка была бы интереснее.~ */ DO ~ActionOverride("RSCOMN01",EscapeArea())
~ GOTO 13
  IF ~  PartyGoldGT(9)
~ THEN REPLY #28646 /* ~Я не куплюсь на это. Вот 10 золотых. Они твои, если сможешь побить этого здоровяка. Иначе, их получит он.~ */ EXTERN ~RSCOMN01~ 4
END

IF ~~ THEN BEGIN 15 // from:
  SAY #28647 /* ~Этот конфликт был вовсе не обязателен.~ [RSA220] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("CUTRS1A")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #28648 /* ~Держи руку, давай помогу встать.~ [RSA222] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #28649 /* ~С тобой всё будет в порядке. Просто иди домой и отдохни немного.~ [RSA224] */
  IF ~~ THEN EXTERN ~RSCOMN01~ 7
END

IF ~~ THEN BEGIN 18 // from:
  SAY #28650 /* ~Жаль, что так вышло, но возможно он усвоит урок, к чему приводит необоснованное насилие. А уж золоту я найду хорошее применение.~ [RSA226] */
  IF ~~ THEN REPLY #28651 /* ~Мне тоже удалось кое-что усвоить. Ты более умелый, чем кажешься на первый взгляд.~ */ GOTO 19
  IF ~~ THEN REPLY #28652 /* ~Ты и меня мог бы кое-чему научить... в смысле, не только драться.~ */ GOTO 19
  IF ~~ THEN REPLY #28653 /* ~А мне казалось, что монахи только разъясняют манускрипты и варят пиво.~ */ GOTO 19
END

IF WEIGHT #3 /* Triggers after states #: 30 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 19 // from: 12.0 13.0 18.0 18.1 18.2
  SAY #28654 /* ~Похоже, тебе были бы понятны догматы моего ордена. Могу я рассказать тебе больше о Селуне и монахах Солнечной Души?~ [RSB101] */
  IF ~~ THEN REPLY #28655 /* ~Расскажи, почему вы поклоняетесь Селуне.~ */ GOTO 21
  IF ~~ THEN REPLY #28656 /* ~Расскажи побольше об Ордене Солнечной Души.~ */ GOTO 23
  IF ~~ THEN REPLY #28657 /* ~Вообще-то, я хочу, чтобы ты присоединился ко мне.~ */ GOTO 28
  IF ~~ THEN REPLY #28658 /* ~Не сейчас. Всего хорошего.~ */ DO ~AddJournalEntry(30772,USER)
~ GOTO 29
END

IF ~~ THEN BEGIN 20 // from: 22.0 22.1 22.2 25.0 27.0
  SAY #28659 /* ~Что еще тебе хотелось бы узнать?~ [RSB102] */
  IF ~~ THEN REPLY #28655 /* ~Расскажи, почему вы поклоняетесь Селуне.~ */ GOTO 21
  IF ~~ THEN REPLY #28656 /* ~Расскажи побольше об Ордене Солнечной Души.~ */ GOTO 23
  IF ~~ THEN REPLY #28660 /* ~Вообще-то, я хочу попросить тебя присоединиться ко мне.~ */ GOTO 28
  IF ~~ THEN REPLY #28661 /* ~Пока что хватит. Всего хорошего.~ */ GOTO 29
END

IF ~~ THEN BEGIN 21 // from: 19.0 20.0
  SAY #28662 /* ~Среди тех, кто унаследовал силу Амаунатора, Селуне самая яростная противница духовной тьмы. Ведь она — яркая противоположность Шар, Хозяйки Ночи.~ [RSB103] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #28663 /* ~Отраженное сияние Лунной Девы вдохновляет нас, чтобы озарять всех нуждающихся своим внутренним светом. Среди лжи, мы предлагаем правду. Среди ненависти, мы предлагаем сострадание.~ [RSB104] */
  IF ~~ THEN REPLY #28664 /* ~Это походит на обоснованную философию.~ */ GOTO 20
  IF ~~ THEN REPLY #28665 /* ~Надеюсь, ты не ходишь по домам, рассказывая это.~ */ GOTO 20
  IF ~~ THEN REPLY #28666 /* ~Пока твои убеждения не мешают моим поискам, можешь верить во что угодно.~ */ GOTO 20
END

IF ~~ THEN BEGIN 23 // from: 19.1 20.1
  SAY #28667 /* ~Орден Солнечной Души был основан еще во времена древнего Нетерила. Тогда он назывался Братством Солнца, а его члены посвящали себя богу солнца Амаунатору.~ [RSB105] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #28668 /* ~После падения Нетерила, Амаунатор исчез. Некоторые верят, что теперь его сила пребывает в других богах. Различные фракции моего Ордена обратили свое служение к этим богам: большинство к Латандеру, некоторые к Селуне и еще меньше к Суни.~ [RSB106] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #28669 /* ~Мое подразделение Ордена почитает Селуне, Лунную Деву.~ [RSB107] */
  IF ~~ THEN GOTO 20
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 6
END

IF ~~ THEN BEGIN 26 // from:
  SAY #28670 /* ~Осмелюсь не согласиться с тобой, женщина. Поскольку ты дроу, я понимаю, почему ты так привязана к теням. Хотя ты всё еще можешь найти свой путь к свету.~ [RSB108] */
  IF ~~ THEN EXTERN ~VICONJ~ 7
END

IF ~~ THEN BEGIN 27 // from:
  SAY #28671 /* ~Не думаю, что мы скоро придем к единому мнению, но я рад твоей попытке испытать мою веру. Можешь не сомневаться, она крепка.~ [RSB111] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 28 // from: 19.2 20.2
  SAY #28672 /* ~С тех пор, как я прибыл в Нашкель, мне трудно сводить концы с концами. Я с радостью присоединюсь к тебе, если это позволит мне помочь другим обрести просвещение внутри себя.~ [RSB112] */
  IF ~~ THEN DO ~SetGlobal("RASAAD_SPAWN_STOP","GLOBAL",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",1)
SetGlobalTimer("RASAAD_CDEV1_TIMER","GLOBAL",ONE_DAY)
AddJournalEntry(30771,INFO)
ActionOverride("RSCOMN01",EscapeArea())
ActionOverride("RSCOMN02",EscapeArea())
ActionOverride("RSCOMN03",EscapeArea())
ActionOverride("RSCOMN04",EscapeArea())
JoinParty()
~ EXIT
  IF ~  InParty("KHALID")
~ THEN DO ~SetGlobal("RASAAD_SPAWN_STOP","GLOBAL",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",1)
SetGlobalTimer("RASAAD_CDEV1_TIMER","GLOBAL",ONE_DAY)
AddJournalEntry(30771,INFO)
ActionOverride("RSCOMN01",EscapeArea())
ActionOverride("RSCOMN02",EscapeArea())
ActionOverride("RSCOMN03",EscapeArea())
ActionOverride("RSCOMN04",EscapeArea())
JoinParty()
~ EXTERN ~KHALIJ~ 7
  IF ~  InParty("VICONIA")
~ THEN DO ~SetGlobal("RASAAD_SPAWN_STOP","GLOBAL",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",1)
SetGlobalTimer("RASAAD_CDEV1_TIMER","GLOBAL",ONE_DAY)
AddJournalEntry(30771,INFO)
ActionOverride("RSCOMN01",EscapeArea())
ActionOverride("RSCOMN02",EscapeArea())
ActionOverride("RSCOMN03",EscapeArea())
ActionOverride("RSCOMN04",EscapeArea())
JoinParty()
~ EXTERN ~VICONJ~ 8
  IF ~  InParty("MINSC")
~ THEN DO ~SetGlobal("RASAAD_SPAWN_STOP","GLOBAL",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",1)
SetGlobalTimer("RASAAD_CDEV1_TIMER","GLOBAL",ONE_DAY)
AddJournalEntry(30771,INFO)
ActionOverride("RSCOMN01",EscapeArea())
ActionOverride("RSCOMN02",EscapeArea())
ActionOverride("RSCOMN03",EscapeArea())
ActionOverride("RSCOMN04",EscapeArea())
JoinParty()
~ EXTERN ~MINSCJ~ 10
END

IF ~~ THEN BEGIN 29 // from: 19.3 20.3
  SAY #28673 /* ~Прощай. Пусть луна освещает твой путь, пока мы не встретимся снова.~ [RSB116] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
OR(2)
Dead("NEIRA")
Dead("NIMBUL")
AreaCheck("AR4800")
Global("RASAADFIGHT","AR4800",1)
~ THEN BEGIN 30 // from:
  SAY #32135 /* ~Не стоит тебе привыкать ко всяким уличным дракам, <BROTHERSISTER>. Будь осторожнее, не навлекай неприятности на свою голову, ведь слишком уж быстро их можно нажить.~ */
  IF ~~ THEN REPLY #32137 /* ~А кто ты такой?~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #32136 /* ~Извини, у меня сейчас нет времени обмениваться напутствиями.~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",1)
~ EXIT
END
