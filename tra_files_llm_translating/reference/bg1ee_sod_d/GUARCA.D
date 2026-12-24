// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GUARCA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GUARCA~

IF ~~ THEN BEGIN 0 // from:
  SAY #2380 /* ~Нечего тебе тут делать! Убирайся!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6957 /* ~Я просто стражник, что я могу знать?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9030 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
