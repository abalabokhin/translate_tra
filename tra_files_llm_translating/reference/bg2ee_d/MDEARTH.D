// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDEARTH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDEARTH~

IF ~Global("MDMETEARTH","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #70611 /* ~~ */
  IF ~~ THEN REPLY #70612 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70613 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70614 /* ~~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70615 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDMETEARTH","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70616 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDEARTHHOSTILE","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #70617 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDMETEARTH","GLOBAL",1)~ EXIT
END

IF ~Global("MDMETEARTH","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #70618 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDEARTHHOSTILE","GLOBAL",1)~ EXIT
END
