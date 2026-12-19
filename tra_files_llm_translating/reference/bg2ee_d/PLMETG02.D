// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLMETG02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLMETG02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #37077 /* ~You talk to Baron Metrich, and you be polite.~ */
  IF ~~ THEN EXIT
END
