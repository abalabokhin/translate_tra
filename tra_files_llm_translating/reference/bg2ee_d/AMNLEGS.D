// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNLEGS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNLEGS~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #27545 /* ~You there! Find an inn or leave the city! I'll have no vagrants sleeping on the streets!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
