// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDAIR2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDAIR2~

IF ~~ THEN BEGIN 0 // from:
  SAY #70724 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #70725 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDAIRHOSTILE2","GLOBAL",1)~ EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #70726 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("MDAIRHOSTILE2","GLOBAL",1)~ EXIT
END
