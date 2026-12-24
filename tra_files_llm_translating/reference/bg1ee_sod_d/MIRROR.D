// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MIRROR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MIRROR~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #23343 /* ~Зеркало накрыто тряпкой.~ */
  IF ~~ THEN REPLY #23344 /* ~Снять тряпку.~ */ EXTERN ~DEATH2~ 11
  IF ~~ THEN REPLY #23345 /* ~Не трогать.~ */ EXIT
END
