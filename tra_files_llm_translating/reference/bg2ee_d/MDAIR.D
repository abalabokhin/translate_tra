// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDAIR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDAIR~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70702 /* ~~ */
  IF ~~ THEN REPLY #70703 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70704 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70705 /* ~~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #70706 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70707 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDAIRHOSTILE","GLOBAL",1)~ EXIT
END
