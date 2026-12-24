// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SLAVE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SLAVE4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #4420 /* ~От этого горна так жарко. Пожалуйста, ты ведь здесь, чтобы спасти нас?~ */
  IF ~~ THEN REPLY #4421 /* ~Нет, а теперь возвращайся к работе!~ */ GOTO 1
  IF ~~ THEN REPLY #4422 /* ~Да, ты свободен.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4423 /* ~Да, <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4424 /* ~Во имя всех богов! Спасибо, спасибо тебе!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6400 /* ~Я ничего не знаю, я просто раб.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9078 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
