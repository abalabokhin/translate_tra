// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEAD4.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEAD4~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #63927 /* ~~ */
  IF ~False()~ THEN REPLY #63928 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63929 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63930 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63940 /* ~~ */ GOTO 1
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut204e")~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #63932 /* ~~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut204e")~ EXIT
END
