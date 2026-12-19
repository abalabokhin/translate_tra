// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SCOOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SCOOK~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25545 /* ~Wh...? Oh, by my stars and garters... HEEELLLP! THIEEEEVES!~ */
  IF ~~ THEN DO ~SetGlobalTimer("SaerkGuards","GLOBAL",1)
Enemy()
~ EXIT
END
