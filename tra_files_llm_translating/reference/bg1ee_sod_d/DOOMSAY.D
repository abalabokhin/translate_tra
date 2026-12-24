// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOOMSAY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOOMSAY~

IF ~  PartyHasItem("MISC48")
~ THEN BEGIN 0 // from:
  SAY #10983 /* ~ИтНал кОР дан оса КОЗАХ! Ррракне далл'а оса КОЗАХ!~ */
  IF ~~ THEN REPLY #10984 /* ~Говори на всеобщем языке, отродье! Я не понимаю твоих слов!~ */ GOTO 2
  IF ~~ THEN REPLY #10985 /* ~Можешь и дальше нести свой бред, тебя ждет один конец. Умри, чудовищная тварь!~ */ GOTO 1
  IF ~~ THEN REPLY #10988 /* ~Что именно ты пытаешься сказать? Попробуй объяснить, и посмотрим, смогу ли я помочь тебе.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #10989 /* ~Бури принес-с-сут тебе погибель... так повелевает идол... Эктах тулн но оса КОЗАХ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  See("Gallor")
~ THEN DO ~Enemy()
ActionOverride("Gallor",ChangeAIScript("WTASIGHT",DEFAULT))
~ EXTERN ~GALLOR~ 19
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #10990 /* ~Тебе не понять... ос-с-стается только умереть... пока у тебя идол... он повелевает... Элтор анСле оса КОЗАХ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  See("Gallor")
~ THEN DO ~Enemy()
ActionOverride("Gallor",ChangeAIScript("WTASIGHT",DEFAULT))
~ EXTERN ~GALLOR~ 19
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10991 /* ~Помощ-щ-щь? Тебе нет помощ-щ-щи... только с-с-сон... вечный с-с-сон в з-з-забвении... с-с-смерть богов... пока у тебя идол... он з-з-заберет тебя... я предрекаю! Оро лан т'ола оса КОЗАХ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  See("Gallor")
~ THEN DO ~Enemy()
ActionOverride("Gallor",ChangeAIScript("WTASIGHT",DEFAULT))
~ EXTERN ~GALLOR~ 19
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #11885 /* ~ИтНал кОР дан оса КОЗАХ! Ррракне далл'а оса КОЗАХ! Идол... найти идола...~ */
  IF ~~ THEN DO ~SetGlobal("doomsayer","GLOBAL",0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #10989 /* ~Бури принес-с-сут тебе погибель... так повелевает идол... Эктах тулн но оса КОЗАХ!~ */
  IF ~~ THEN EXTERN ~GALLOR~ 16
END
