// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDRAK5.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDRAK5~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70949 /* ~~ */
  IF ~~ THEN REPLY #70950 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70951 /* ~~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70952 /* ~~ */
  IF ~~ THEN REPLY #70953 /* ~~ */ GOTO 3
  IF ~~ THEN REPLY #70954 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70955 /* ~~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #70956 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.2
  SAY #70957 /* ~~ */
  IF ~~ THEN EXIT
END
