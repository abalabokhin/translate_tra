// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL5~

IF ~~ THEN BEGIN 0 // from:
  SAY #27296 /* ~Rrrnooo...~ */
  IF ~~ THEN EXTERN ~SWSFOLL6~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27304 /* ~RRAGH!~ */
  IF ~~ THEN EXTERN ~SWSFOLL4~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #27320 /* ~Grrrr... rrwha?~ */
  IF ~~ THEN EXTERN ~SWSHAMAN~ 7
END
