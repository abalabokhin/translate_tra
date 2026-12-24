// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PUMBERL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PUMBERL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #1398 /* ~С какой целью ты являешься в дом Королевы-Стервы?~ */
  IF ~  Global("JALAPPEAR","GLOBAL",0)
~ THEN REPLY #1409 /* ~Я хочу поговорить с верховной жрицей Джалантой Мистмир.~ */ GOTO 1
  IF ~~ THEN REPLY #1410 /* ~Мне хотелось увидеть, как выглядит храм злой богини изнутри. Я из, э-э, Кормира. Хочу на экскурсию, ну, ты понимаешь.~ */ GOTO 2
  IF ~~ THEN REPLY #1411 /* ~Хочу выразить свое почтение Королеве Глубин.~ */ GOTO 3
  IF ~  !Dead("Tenya")
Global("TalkedToTenya","GLOBAL",1)
Global("TENAPPEAR","GLOBAL",0)
Global("TremainQuest","GLOBAL",1)
~ THEN REPLY #1412 /* ~Я хочу видеть жрицу Тению.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1399 /* ~У верховной жрицы нет времени встречаться с простым народом. Почему я должна позволить тебе тратить ее время?~ */
  IF ~~ THEN REPLY #1413 /* ~Может быть, небольшое пожертвование храму? 25 золотых будет достаточно?~ */ GOTO 5
  IF ~  PartyGoldGT(49)
~ THEN REPLY #1414 /* ~Пожертвование в 50 золотых даст мне возможность войти?~ */ DO ~TakePartyGold(50)
~ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1400 /* ~Ты попусту тратишь мое время. Пожалуйста, уходи.~ */
  IF ~~ THEN DO ~Wait(10)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1401 /* ~Тебе нельзя заходить сюда. Я не изменю своего решения относительно тебя или любого из твоих слабоумных друзей. Приходи, когда у тебя будет более веская причина поговорить со мной.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1402 /* ~Я сказала тебе следовать за мной. Второй раз я предупреждать не буду.~ */
  IF ~~ THEN DO ~Wait(10)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #1403 /* ~Это ничтожное подношение. Если хочешь видеть верховную жрицу, пожертвуй не менее 100 золотых.~ */
  IF ~~ THEN REPLY #1416 /* ~100 золотых?! Я не могу себе этого позволить. Поищи других невежд, на которых сможешь нажиться.~ */ EXIT
  IF ~  PartyGoldGT(99)
~ THEN REPLY #1417 /* ~Хорошо, вот твои 100 золотых.~ */ DO ~TakePartyGold(100)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.1 5.1
  SAY #1404 /* ~Это подходящее предложение. Подожди здесь, я вернусь вместе с верховной жрицей.~ */
  IF ~~ THEN DO ~SetGlobal("JALAPPEAR","GLOBAL",1)
CreateCreature("JALANT",[459.531],S)
ActionOverride("Jalantha",Dialog([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3
  SAY #1405 /* ~Ты хочешь видеть Тению? Подожди здесь, я приведу ее.~ */
  IF ~~ THEN DO ~SetGlobal("TENAPPEAR","GLOBAL",1)
CreateCreature("TENYA2",[536.648],S)
ActionOverride("Tenya2",Dialog([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #1406 /* ~Итак, ты снова здесь. У тебя есть книга для Джаланты?~ */
  IF ~~ THEN REPLY #1418 /* ~Нет, пока у меня ее нет.~ */ GOTO 9
  IF ~~ THEN REPLY #1419 /* ~Да, она у меня.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #1407 /* ~Тогда возвращайся, когда раздобудешь книгу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #1408 /* ~Подожди здесь, я вернусь вместе с Джалантой.~ */
  IF ~~ THEN DO ~CreateCreature("JALANT",[216.677],S)
ActionOverride("Jalantha",Dialog([PC]))
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 11 // from:
  SAY #6366 /* ~Можешь купаться в лучах славы Амберли столько, сколько пожелаешь, <BROTHERSISTER>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9106 /* ~Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
