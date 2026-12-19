// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDRAK4.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDRAK4~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70727 /* ~~ */
  IF ~~ THEN REPLY #70728 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70729 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70730 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #70731 /* ~~ */
  IF ~~ THEN REPLY #70732 /* ~~ */ GOTO 3
  IF ~~ THEN REPLY #70733 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70734 /* ~~ */
  IF ~~ THEN REPLY #70735 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70736 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #70737 /* ~~ */
  IF ~~ THEN REPLY #70738 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.1 2.1 3.0
  SAY #70739 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END
