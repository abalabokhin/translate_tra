// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHGHST2.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHGHST2~

IF ~~ THEN BEGIN 0 // from:
  SAY #80986 /* ~You must enter the tomb...~ */
  IF ~~ THEN REPLY #80987 /* ~Why?~ */ GOTO 1
  IF ~~ THEN REPLY #80989 /* ~Uh, aren't we already in the tomb?~ */ GOTO 1
  IF ~~ THEN REPLY #80991 /* ~Living or dead, no one commands <CHARNAME>.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #80993 /* ~Free us!~ */
  IF ~~ THEN EXTERN ~OHHGHST1~ 1
END
