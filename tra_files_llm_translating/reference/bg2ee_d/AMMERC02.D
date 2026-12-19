// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMERC02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMERC02~

IF ~~ THEN BEGIN 0 // from:
  SAY #66566 /* ~Or should we just call you Saemon? We know all about your shady reputation, Saemon Havarian!~ [2AMERC07] */
  IF ~~ THEN EXTERN ~AMSAEMON~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66569 /* ~We've been waiting for you... Hand over our stuff, Saemon, or we'll slit your lying, cheating throat.~ [2AMERC08] */
  IF ~~ THEN EXTERN ~AMSAEMON~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66580 /* ~This doesn't concern you. This is between us and Saemon—just keep walking!~ [2AMERC09] */
  IF ~~ THEN EXTERN ~AMSAEMON~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66586 /* ~And those boots look just like the ones I'm missing! You've got our stuff!~ */
  IF ~~ THEN REPLY #66587 /* ~This is ridiculous! All boots look alike!~ */ EXTERN ~AMSAEMON~ 6
  IF ~~ THEN REPLY #66588 /* ~Saemon's playing you guys for fools!~ */ EXTERN ~AMSAEMON~ 6
  IF ~~ THEN REPLY #66589 /* ~Back off, pal. You don't want to start something you can't finish.~ */ EXTERN ~AMSAEMON~ 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66600 /* ~We'll teach you to steal our stuff!~ [2AMERC11] */
  IF ~~ THEN EXTERN ~AMSAEMON~ 7
END
