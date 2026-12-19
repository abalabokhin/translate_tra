// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAEL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAEL01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #57214 /* ~Who are these intruders? How did they get past the wards?! Bah! They must be assassins... let us deal with them!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
