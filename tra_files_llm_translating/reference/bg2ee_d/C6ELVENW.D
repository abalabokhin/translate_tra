// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6ELVENW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6ELVENW~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #54398 /* ~You were warned! Attack not those that would be your friends, forced though the friendship is! ~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
