// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEAD3.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEAD3~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #63905 /* ~~ */
  IF ~False()~ THEN REPLY #63906 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63907 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63908 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63909 /* ~~ */ GOTO 1
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut204d")~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #63920 /* ~~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut204d")~ EXIT
END
