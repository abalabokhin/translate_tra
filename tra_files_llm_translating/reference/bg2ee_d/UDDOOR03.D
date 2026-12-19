// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDOOR03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDOOR03~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #61186 /* ~Qilue has no time for you now. Move along.~ */
  IF ~~ THEN EXIT
END
