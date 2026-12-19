// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLMETW01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLMETW01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #37078 /* ~I'm just an adviser to the baron. You talk to him if you want anything, not to me.~ */
  IF ~~ THEN EXIT
END
