// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAMUEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAMUEL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5153 /* ~*кашляет* Кто ты? Где Лена? *кашляет* Уф-ф-ф...~ */
  IF ~~ THEN REPLY #6375 /* ~Успокойся, я тебе не враг.~ */ GOTO 1
  IF ~~ THEN REPLY #6376 /* ~Я тут разбойничаю. Давай сюда свои деньги!~ */ GOTO 1
END

IF ~  True()
~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #6377 /* ~Ух...~ */
  IF ~~ THEN EXIT
END
