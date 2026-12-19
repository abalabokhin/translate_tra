// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHARTD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHARTD~

IF ~~ THEN BEGIN 0 // from:
  SAY #3367 /* ~Elder Brain Blood~ */
  IF ~~ THEN EXTERN ~SATOS~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3368 /* ~This is the blood of an elder brain. Squishy brain matter floats in the dark bloody substance.

STATISTICS:

Weight: 5~ */
  IF ~~ THEN EXTERN ~YESLID~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3369 /* ~Circus Worker~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3312 /* ~If you prefer to play the game in Turn-Based Style, go to the
Auto-pause section of the Gameplay Options.~ */
  IF ~~ THEN EXTERN ~AJANTD~ 7
END
