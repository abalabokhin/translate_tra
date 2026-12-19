// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPRAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPRAT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17932 /* ~Why should they be concerned about your ancestry? This story seems fanciful.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
