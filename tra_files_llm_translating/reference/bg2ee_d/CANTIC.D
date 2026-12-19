// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CANTIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CANTIC~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18758 /* ~Don't hurt me! Those horrible... peasants... have done enough!~ */
  IF ~~ THEN EXIT
END
