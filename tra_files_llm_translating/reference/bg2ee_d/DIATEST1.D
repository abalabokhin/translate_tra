// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DIATEST1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DIATEST1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #58865 /* ~Hi there, goof.~ */
  IF ~~ THEN DO ~DestroySelf()~ EXIT
END
