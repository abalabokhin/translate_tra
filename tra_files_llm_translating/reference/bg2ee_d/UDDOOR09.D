// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDOOR09.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDOOR09~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #62055 /* ~The gates to Ust Natha have been sealed at the matron mother's order. None may enter nor exit unless Matron Mother Ardulace wills it.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
