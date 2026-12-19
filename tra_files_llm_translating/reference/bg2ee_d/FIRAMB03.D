// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRAMB03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRAMB03~

IF ~~ THEN BEGIN 0 // from:
  SAY #49391 /* ~Please don't hits me, doggie! It hurts! It hurts!~ */
  IF ~~ THEN EXTERN ~FIRAMB01~ 1
END

IF ~  Global("SPRITE_IS_DEADFIRAMB01","GLOBAL",2)
Dead("firamb02")
~ THEN BEGIN 1 // from:
  SAY #49397 /* ~I'se go backs to the mound. No master for me!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
