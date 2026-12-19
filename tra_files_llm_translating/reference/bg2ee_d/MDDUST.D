// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDDUST.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDDUST~

IF ~Global("MDJOINEDMEP","MYAREA",0)~ THEN BEGIN 0 // from:
  SAY #70712 /* ~~ */
  IF ~~ THEN REPLY #70713 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70714 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70715 /* ~~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70716 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDDustHostile","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70717 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDJOINEDMEP","MYAREA",1)~ EXIT
END

IF ~Global("MDJOINEDMEP","MYAREA",1)~ THEN BEGIN 3 // from:
  SAY #70718 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~Global("MDJOINEDMEP","MYAREA",2)~ THEN BEGIN 4 // from:
  SAY #70720 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~Global("MDJOINEDMEP","MYAREA",3)~ THEN BEGIN 5 // from:
  SAY #70722 /* ~~ */
  IF ~~ THEN EXIT
END
