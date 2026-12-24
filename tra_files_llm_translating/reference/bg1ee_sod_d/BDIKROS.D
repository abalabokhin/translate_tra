// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIKROS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIKROS~

IF ~~ THEN BEGIN 0 // from:
  SAY #42980 /* ~И-изабелла, пожалуйста, он<PRO_HIMHER> явно жив<PRO_HIMHER>.~ [BD42980] */
  IF ~~ THEN EXTERN ~BDISABEL~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42988 /* ~Серьезно, Изабелла. Не нужно быть грубой.~ */
  IF ~  Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #66961 /* ~Это вампир, на которого ты охотишься? Был один в соседней пещере, и я всадил в него кол. Он мёртв.~ */ EXTERN ~BDISABEL~ 8
  IF ~  !Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #42989 /* ~На какое существо вы охотитесь?~ */ EXTERN ~BDISABEL~ 5
  IF ~  !Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #42990 /* ~Если твоя миссия настолько опасна, возможно, тебе пригодится помощь? За определенную плату, конечно.~ */ EXTERN ~BDISABEL~ 6
  IF ~  !Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #42991 /* ~С виду твоя экипировка плохо подходит для опасного сражения.~ */ EXTERN ~BDISABEL~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43007 /* ~В насилии нет нужды, Изабелла. Наш враг — вампир.~ */
  IF ~~ THEN REPLY #43008 /* ~Если я помогу тебе убить вампира, ты отдашь мне этот щит?~ */ EXTERN ~BDISABEL~ 18
  IF ~~ THEN REPLY #43009 /* ~Этот щит не принадлежит тебе.~ */ EXTERN ~BDISABEL~ 19
  IF ~~ THEN REPLY #43010 /* ~Отдай мне этот щит, или я отберу его у тебя.~ */ EXTERN ~BDISABEL~ 19
END

IF ~~ THEN BEGIN 3 // from:
  SAY #43013 /* ~Прошу прощения, но моя спутница весьма вспыльчивая. Она не склонна бросать слова на ветер, так что... на твоем месте, я бы поостерегся.~ */
  IF ~~ THEN REPLY #43014 /* ~Если я помогу убить вампира, ты отдашь мне этот щит?~ */ EXTERN ~BDISABEL~ 18
  IF ~~ THEN REPLY #43015 /* ~Так или иначе, я забираю этот щит.~ */ EXTERN ~BDISABEL~ 20
END

IF ~  Global("bd_123_status","global",0)
!Global("bd_123_first_talk","myarea",0)
~ THEN BEGIN 4 // from:
  SAY #51890 /* ~Ты вернулась. Изабелла? Мы не одни...~ [BD51890] */
  IF ~~ THEN EXTERN ~BDISABEL~ 22
END

IF ~~ THEN BEGIN 5 // from:
  SAY #49311 /* ~Нет необходимости в насилии, Изабелла. Наш враг - вампир.~ */
  IF ~~ THEN REPLY #49312 /* ~Если я помогу тебе убить вампира, ты дашь мне этот щит?~ */ EXTERN ~BDISABEL~ 30
  IF ~~ THEN REPLY #49313 /* ~Этот щит не принадлежит тебе.~ */ EXTERN ~BDISABEL~ 31
  IF ~~ THEN REPLY #49314 /* ~Дай мне щит или заберу его у тебя.~ */ EXTERN ~BDISABEL~ 31
END

IF ~~ THEN BEGIN 6 // from:
  SAY #49317 /* ~Я прошу прощения. Моя спутница может быть довольно вспыльчивой. Однако, она не бросает слов на ветер. На твоём месте я бы отступил.~ */
  IF ~~ THEN REPLY #49312 /* ~Если я помогу тебе убить вампира, ты дашь мне этот щит?~ */ EXTERN ~BDISABEL~ 30
  IF ~~ THEN REPLY #49318 /* ~Я не уйду без этого щита.~ */ EXTERN ~BDISABEL~ 32
END

IF ~  Global("bd_123_status","global",1)
~ THEN BEGIN 7 // from:
  SAY #51891 /* ~Эй? Кажется, я что-то слышал.~ [BD51891] */
  IF ~~ THEN EXTERN ~BDISABEL~ 34
END

IF ~~ THEN BEGIN 8 // from:
  SAY #43022 /* ~Ха-ха-ха... вообще-то, немного забавно.~ */
  IF ~~ THEN GOTO 9
  IF ~  !TimeOfDay(NIGHT)
~ THEN EXTERN ~BDISABEL~ 36
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #43024 /* ~Ты вовремя. Смотри! Там на деревьях!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc123a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #43042 /* ~Я доверяю решению Изабеллы. Даже если нет, я не настолько глуп, чтобы перечить ей.~ */
  IF ~~ THEN REPLY #43043 /* ~Очень хорошо. Умри, вампир!~ */ EXTERN ~BDTSOLAK~ 4
  IF ~~ THEN REPLY #43044 /* ~Я не стану убивать кого-то только по ее приказу. Дадим возможность вампиру высказаться.~ */ EXTERN ~BDISABEL~ 40
END

IF ~  Global("bd_123_status","global",2)
Global("bd_123_tsolak_defeated","global",1)
~ THEN BEGIN 11 // from:
  SAY #57251 /* ~Нет... НЕТ! Монстр снова скрылся от меня!~ [BD57251] */
  IF ~~ THEN REPLY #57252 /* ~Подумай, Икрос. Куда он мог пойти?~ */ GOTO 12
  IF ~~ THEN REPLY #57253 /* ~Найти его будет не сложно. Нам просто нужно искать покалеченную и злую тучку.~ */ GOTO 12
  IF ~~ THEN REPLY #57254 /* ~Какого Девятого Пекла мне никто не сказал, что вампир может обратиться в туман?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #57255 /* ~Он ушел куда-то по тропе, видимо вернулся к своей могиле. Мы не знаем где он... но там могут быть ловушки. Поторопись, пока он не восстановился. Вот, возьми кол. Когда найдешь Цолака, проткни его чёрное сердце.~ */
  IF ~~ THEN DO ~AddJournalEntry(61713,QUEST)
GiveItemCreate("bdstake",LastTalkedToBy,0,0,0)
SetGlobal("bd_123_status","global",3)
~ EXIT
END

IF ~  Global("bd_123_status","global",3)
!Global("bd_123_tsolak_dead","global",1)
!Dead("bdisabel")
~ THEN BEGIN 13 // from:
  SAY #49247 /* ~Изабелла? Наш друг всё ещё тут...~ [BD49247] */
  IF ~~ THEN EXTERN ~BDISABEL~ 44
END

IF ~  Global("bd_123_status","global",3)
!Global("bd_123_tsolak_dead","global",1)
Dead("bdisabel")
Global("bd_123_say_once","locals",0)
~ THEN BEGIN 14 // from:
  SAY #49254 /* ~Изабелла... мой дорогой компаньон. Я не успокоюсь, пока не верну тебя к жизни!~ [BD49254] */
  IF ~~ THEN DO ~SetGlobal("bd_123_say_once","locals",1)
~ GOTO 15
END

IF ~  Global("bd_123_status","global",3)
!Global("bd_123_tsolak_dead","global",1)
Dead("bdisabel")
Global("bd_123_say_once","locals",1)
~ THEN BEGIN 15 // from: 14.0
  SAY #49255 /* ~В чём дело? Что тебе нужно?~ */
  IF ~~ THEN REPLY #49256 /* ~Я потерял свой кол. У тебя есть ещё?~ */ GOTO 16
  IF ~~ THEN REPLY #49257 /* ~Я обезвредил ловушки на пути в логово вампира.~ */ GOTO 17
  IF ~~ THEN REPLY #49258 /* ~Я вернусь, когда вампир будет уничтожен.~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #49259 /* ~Мне кажется, один находится в... кармане Изабеллы. Я принесу его тебе.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdstake",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #49260 /* ~Я не хочу оставлять тело Изабеллы. Пожалуйста, просто найди труп вампира и воткни ему кол.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.2
  SAY #49261 /* ~Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_123_status","global",3)
Global("bd_123_tsolak_dead","global",1)
!Dead("bdisabel")
~ THEN BEGIN 19 // from:
  SAY #49262 /* ~И снова здравствуй! Надеюсь, твоё путешествие проходит хорошо.~ */
  IF ~~ THEN EXTERN ~BDISABEL~ 48
END

IF ~  Global("bd_123_status","global",4)
!Dead("bdisabel")
~ THEN BEGIN 20 // from:
  SAY #49262 /* ~И снова здравствуй! Надеюсь, твоё путешествие проходит хорошо.~ */
  IF ~~ THEN EXTERN ~BDISABEL~ 53
END

IF ~  GlobalGT("bd_123_status","global",2)
Global("bd_123_tsolak_dead","global",1)
Dead("bdisabel")
~ THEN BEGIN 21 // from:
  SAY #49268 /* ~О... привет.~ [BD49268] */
  IF ~~ THEN REPLY #49269 /* ~Как держишься, Икрос?~ */ GOTO 29
  IF ~  GlobalLT("bd_123_status","global",4)
~ THEN REPLY #57257 /* ~Я проткнул сердце Цолака колом. Больше никто не умрёт от его руки.~ */ GOTO 22
  IF ~  GlobalLT("bd_123_status","global",4)
~ THEN REPLY #43087 /* ~Мне бы хотелось поблагодарить тебя за помощь в убийстве Цолака. Хотелось, но я не могу, так как это произошло без твоего участия.~ */ GOTO 22
  IF ~  GlobalLT("bd_123_status","global",4)
!Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 23
  IF ~  GlobalLT("bd_123_status","global",4)
Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 27
  IF ~  GlobalLT("bd_123_status","global",4)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 28
END

IF ~~ THEN BEGIN 22 // from: 21.1 21.2
  SAY #49270 /* ~Это хорошо, я... прошу прощения. Я всё ещё немного в шоке.~ */
  IF ~  !Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #57258 /* ~Прими утешение в осознании, что сегодня в мире стало меньше зла, чем было вчера.~ */ GOTO 23
  IF ~  Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #57258 /* ~Прими утешение в осознании, что сегодня в мире стало меньше зла, чем было вчера.~ */ GOTO 27
  IF ~  !HasItem("bdshld02",Myself)
~ THEN REPLY #57258 /* ~Прими утешение в осознании, что сегодня в мире стало меньше зла, чем было вчера.~ */ GOTO 28
  IF ~  !Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #57259 /* ~Надеюсь, ты не настолько впечатлён, что забыл о вознаграждении.~ */ GOTO 23
  IF ~  Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #57259 /* ~Надеюсь, ты не настолько впечатлён, что забыл о вознаграждении.~ */ GOTO 27
  IF ~  !HasItem("bdshld02",Myself)
~ THEN REPLY #57259 /* ~Надеюсь, ты не настолько впечатлён, что забыл о вознаграждении.~ */ GOTO 28
  IF ~  Global("bd_123_shield_promise","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #49271 /* ~Благодарю. А теперь передай щит, как мы договаривались с Изабеллой.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 21.3 22.0 22.3
  SAY #57260 /* ~Вот, возьми щит. Изабелла украла его у полурослика, гостиница которого сгорела к востоку отсюда. Верни его пожалуйста вместе с моими извинениями. ~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.6
  SAY #43095 /* ~Да, да, конечно. Вот, держи.~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0 27.0
  SAY #57261 /* ~Ещё возьми это золото. Может быть ты найдешь ему более лучшее применение в своём путешествии... так как мне оно не нужно. ~ */
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1 25.2 25.3 25.4 25.5 28.0 28.1 28.2 28.3 28.4 28.5
  SAY #43100 /* ~До новых встреч.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 21.4 22.1 22.4
  SAY #57262 /* ~Вот, держи щит. Этот тот, о котором ты спрашивал, тот самый который Изабелла... позаимствовала у полурослика. Верни его вместе с моими извинениями.~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 25
END

IF ~~ THEN BEGIN 28 // from: 21.5 22.2 22.5
  SAY #57263 /* ~Я воистину ценю содеянное тобой сегодня. Возьми это золото. Надеюсь оно поможет тебе в твоих путешествиях.~ */
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
SetGlobal("bd_123_status","global",4)
~ GOTO 26
END

IF ~~ THEN BEGIN 29 // from: 21.0
  SAY #49272 /* ~Всё ещё немного в шоке. Я не могу... я не могу поверить, что её нет... Прости меня, пожалуйста. Мне нужно время. Прости меня.~ [BD49272] */
  IF ~~ THEN EXIT
END
