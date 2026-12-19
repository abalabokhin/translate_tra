// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBTHASS.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBTHASS~

IF ~~ THEN BEGIN 0 // from:
  SAY #90424 /* ~Out of my way! I saw <PRO_HIMHER> first!~ */
  IF ~~ THEN EXTERN ~OHBBANNO~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #90447 /* ~Do what you want, Dormamus! Just don't let another target escape!~ */
  IF ~~ THEN EXTERN ~OHBPOL~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #90450 /* ~What's that supposed to mean?~ */
  IF ~~ THEN EXTERN ~OHBJOKER~ 3
END
