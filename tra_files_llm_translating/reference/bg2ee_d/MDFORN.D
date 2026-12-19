// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDFORN.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDFORN~

IF ~Global("MDFORNARK","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #70921 /* ~~ */
  IF ~~ THEN REPLY #70922 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70923 /* ~~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 3.0
  SAY #70924 /* ~~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70925 /* ~~ */
  IF ~~ THEN REPLY #70926 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70927 /* ~~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #70928 /* ~~ */
  IF ~~ THEN REPLY #70929 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70930 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #70931 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~Global("MDFORNARK","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #70932 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDFORNARK","GLOBAL",2)~ EXIT
END

IF ~Global("MDFORNARK","GLOBAL",2)~ THEN BEGIN 6 // from:
  SAY #70933 /* ~~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
