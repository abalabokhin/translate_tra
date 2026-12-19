// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGAAL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGAAL01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #31413 /* ~The slayer of Gaal has come! Destroy all who stand against the Unseeing Eye!~ */
  IF ~~ THEN DO ~SetGlobal("UnseeingEye","GLOBAL",1)
Enemy()~ EXIT
END
