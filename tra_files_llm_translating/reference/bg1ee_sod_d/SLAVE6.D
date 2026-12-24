// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SLAVE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SLAVE6~

IF ~~ THEN BEGIN 0 // from:
  SAY #4426 /* ~Мы спасены! Иди и убей этих ублюдков из Железного Трона! Убей их всех!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6402 /* ~Я ничего не знаю, я просто раб.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9076 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
