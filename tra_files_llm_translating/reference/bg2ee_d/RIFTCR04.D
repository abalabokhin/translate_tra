// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTCR04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTCR04~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #30080 /* ~Hate is here! Here is hate! Attack with anger and feed the hate! The hate!~ */
  IF ~~ THEN DO ~SetGlobal("Avatar","GLOBAL",1)
Enemy()
~ EXIT
END
