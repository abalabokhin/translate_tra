// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGUARD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGUARD~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #32890 /* ~Away with you, unclean one! Sight corrupts!~ */
  IF ~~ THEN EXIT
END
