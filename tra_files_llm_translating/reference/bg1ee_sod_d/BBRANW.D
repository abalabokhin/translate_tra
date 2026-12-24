// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BBRANW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BBRANW~

IF ~  InteractingWith("Sharteel")
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #14409 /* ~Похоже, у Шар-Тил хребет крепче, чем у большинства мужчин.~ [BRANW27] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Sharteel")
~ THEN BEGIN 1 // from:
  SAY #14410 /* ~Ты доблестная воительница, Шар-Тил. Жаль, что твоя душа сбилась с пути.~ [BRANW28] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Tiax")
RandomNum(10,1)
~ THEN BEGIN 2 // from:
  SAY #14411 /* ~Держись от меня подальше, сквернословный еретик!~ [BRANW29] */
  IF ~~ THEN EXTERN ~BTIAX~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14412 /* ~Если позволишь, Темпус укажет путь твоей заблудшей душе.~ [BRANW30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14413 /* ~Да укажет тебе Темпус на твои ошибки.~ [BRANW31] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Tiax")
~ THEN BEGIN 5 // from:
  SAY #14515 /* ~Держись от меня подальше, сквернословный еретик!~ [BRANW29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14628 /* ~Да укажет тебе Темпус на твои ошибки.~ [BRANW31] */
  IF ~~ THEN EXTERN ~BTIAX~ 13
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14629 /* ~Держись от меня подальше, сквернословный еретик!~ [BRANW29] */
  IF ~~ THEN EXIT
END
