// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLMETG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLMETG01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #37593 /* ~I ain't here to talk. Keeping my blade at the ready in case you tries somethin'.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37598 /* ~I done said it weren't our fault—it's them attacks by the farmers what slowed...~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 2
END
