// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDRAK2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDRAK2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70597 /* ~~ */
  IF ~~ THEN REPLY #70598 /* ~~ */ GOTO 7
  IF ~~ THEN REPLY #70599 /* ~~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 7.0
  SAY #70600 /* ~~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #70601 /* ~~ */
  IF ~~ THEN REPLY #70602 /* ~~ */ GOTO 3
  IF ~~ THEN REPLY #70603 /* ~~ */ GOTO 4
  IF ~~ THEN REPLY #70604 /* ~~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #70605 /* ~~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #70606 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #70607 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #70608 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #70609 /* ~~ */
  IF ~~ THEN REPLY #70610 /* ~~ */ GOTO 1
END
