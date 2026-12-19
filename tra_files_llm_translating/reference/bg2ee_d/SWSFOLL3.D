// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL3~

IF ~~ THEN BEGIN 0 // from:
  SAY #27288 /* ~Rrraagh!~ */
  IF ~~ THEN EXTERN ~SWSFOLL4~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27312 /* ~Grrr!~ */
  IF ~~ THEN EXTERN ~SWSFOLL2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #27328 /* ~Reaagh... wha?!~ */
  IF ~~ THEN EXTERN ~SWSFOLL2~ 2
END
