// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHCRYPT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHCRYPT~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #35892 /* ~You too will die for disturbing my rest.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
