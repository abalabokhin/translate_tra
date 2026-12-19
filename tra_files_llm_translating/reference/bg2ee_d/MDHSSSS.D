// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDHSSSS.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDHSSSS~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70708 /* ~~ */
  IF ~~ THEN REPLY #70710 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70711 /* ~~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70709 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDTakenHSSSQuest","GLOBAL",1)~ EXIT
END
