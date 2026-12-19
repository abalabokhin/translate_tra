// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SBUTLER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SBUTLER~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25546 /* ~By Ilmater! Intruders! INTRUDERS!~ */
  IF ~~ THEN DO ~SetGlobalTimer("SaerkGuards","GLOBAL",1)
Enemy()
~ EXIT
END
