// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBJARN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBJARN~

IF ~  Global("bd_bjarn_plot","locals",0)
~ THEN BEGIN 0 // from:
  SAY #50402 /* ~Хорошо. Хорошая еда...~ */
  IF ~~ THEN REPLY #50403 /* ~Откуда ты взялся, тролль?~ */ DO ~SetGlobal("bd_bjarn_plot","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #50404 /* ~Хорошая еда? Это картофель и лук, и их ещё даже не приготовили.~ */ DO ~SetGlobal("bd_bjarn_plot","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #50405 /* ~Надеюсь, что тебе понравилась еда, тролль. Она была твоей последней.~ */ DO ~SetGlobal("bd_bjarn_plot","locals",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #50406 /* ~Аааа! Освободители!~ */
  IF ~~ THEN REPLY #50407 /* ~Успокойся, друг. Я не освободитель. Я <CHARNAME>. Кто ты?~ */ GOTO 2
  IF ~~ THEN REPLY #50408 /* ~Освободители? Где? ГДЕ?~ */ GOTO 3
  IF ~~ THEN REPLY #50409 /* ~Ты назвал меня освободителем? Я оторву тебе голову за такое оскорбление!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 4.0
  SAY #50410 /* ~Литлклаб меня звать. Бьярн Литлклаб. Освободительный поход держать меня в клетке, но я свобода. Спрятаться здесь. Очень голод. Очень, очень голод.~ */
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #50411 /* ~Хватай всё, что можешь и уходи, Бьярн. Здесь небезопасно.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #50411 /* ~Хватай всё, что можешь и уходи, Бьярн. Здесь небезопасно.~ */ EXTERN ~BDVICONJ~ 44
  IF ~  !IsValidForPartyDialogue("viconia")
PartyHasItem("bdpotn01")
~ THEN REPLY #50412 /* ~Бери то, что сможешь и убирайся отсюда, тролль. Эта еда вот-вот испортится.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("viconia")
PartyHasItem("bdpotn01")
~ THEN REPLY #50412 /* ~Бери то, что сможешь и убирайся отсюда, тролль. Эта еда вот-вот испортится.~ */ EXTERN ~BDVICONJ~ 44
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #50413 /* ~Пошёл прочь, негодяй. У меня нет времени на твоё нытьё.~ */ GOTO 7
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #50413 /* ~Пошёл прочь, негодяй. У меня нет времени на твоё нытьё.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2
  SAY #50414 /* ~Ты... НЕ освободитель?~ */
  IF ~~ THEN REPLY #50415 /* ~Вовсе нет. Я пришёл посмотреть, как падёт Освободительный поход. Кто ты? Как ты здесь оказался?~ */ GOTO 2
  IF ~~ THEN REPLY #50416 /* ~Чуть-чуть подумай. Если бы я был освободителем в замке, который в руках Освободительного похода и мне посчастливилось столкнуться с троллем, стал бы я пытаться с ним заговорить? Или поднял бы я тревогу?~ */ GOTO 4
  IF ~  CheckStatGT(Player1,17,STR)
~ THEN REPLY #50417 /* ~Я должен убить тебя уже за такое предположение.~ */ GOTO 7
  IF ~  CheckStatLT(Player1,18,STR)
~ THEN REPLY #50417 /* ~Я должен убить тебя уже за такое предположение.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #50418 /* ~...ты бы, вероятно, позвать другие освободители. Если бы ты быть освободитель. Но ты не позвать другие освободители, значит... не освободитель, так...? Хорошо. Это хорошо.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #50420 /* ~Аааа! Убить тебя, освободитель! УБИТЬ ТЕБЯ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0 2.2
  SAY #50423 /* ~Ты хороший мужчина, <PRO_RACE>. Бьярн благодарить тебя. Спасибо тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.4 3.2
  SAY #50424 /* ~Пощады, пощады! Я ухожу, я ухожу...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.5
  SAY #50425 /* ~Размазать? Бьярн тебя размазать!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.3
  SAY #62513 /* ~Освободитель, не освободитель - без разницы! Убью тебя! УБЬЮ ТЕБЯ! Гнаххх!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  GlobalGT("bd_bjarn_plot","locals",0)
~ THEN BEGIN 10 // from:
  SAY #40423 /* ~А-а-а! Освободители!~ */
  IF ~~ THEN REPLY #40424 /* ~Я не из освободителей. Мы это уже проходили.~ */ DO ~IncrementGlobal("bd_bjarn_plot","locals",1)
~ GOTO 11
  IF ~~ THEN REPLY #40425 /* ~Нет. Нет, нет, нет, нет! Мы говорили об этом, помнишь?~ */ DO ~IncrementGlobal("bd_bjarn_plot","locals",1)
~ GOTO 14
  IF ~  Global("bd_bjarn_plot","locals",1)
~ THEN REPLY #40426 /* ~Ты уже во второй раз назвал меня крестоносцем. И он станет последним.~ */ DO ~IncrementGlobal("bd_bjarn_plot","locals",1)
~ GOTO 13
  IF ~  GlobalGT("bd_bjarn_plot","locals",1)
~ THEN REPLY #60192 /* ~Молчать, пёс! Твои крики привлекут ненужное внимание.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0 14.0
  SAY #40427 /* ~Ты не передумал<PRO_HIMHER> не убивать Бьярна?~ */
  IF ~~ THEN REPLY #40428 /* ~Конечно нет.~ */ GOTO 12
  IF ~~ THEN REPLY #40429 /* ~Всё еще обдумываю это.~ */ GOTO 15
  IF ~~ THEN REPLY #40430 /* ~Нет. Я с самого начала решил<PRO_HIMHER> убить тебя, так что готовься.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #40431 /* ~Ох. Это хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2 10.3 11.2
  SAY #40432 /* ~А-а-а-а-а! Убить тебя, УБИТЬ ТЕБЯ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.1
  SAY #40433 /* ~Ой. Ну да.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 15 // from: 11.1
  SAY #40434 /* ~Дай Бьярну знать, что решишь.~ */
  IF ~~ THEN EXIT
END
