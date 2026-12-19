// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNG2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #16211 /* ~Stand away, citizen! ~ */
  IF ~~ THEN EXIT
END
