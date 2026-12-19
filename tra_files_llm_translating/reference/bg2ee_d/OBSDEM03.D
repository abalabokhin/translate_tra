// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OBSDEM03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OBSDEM03~

IF ~See("obsgol01")~ THEN BEGIN 0 // from:
  SAY #37366 /* ~(A voice sounds within your head.)

Wizard! Your sphere is not a fitting grave. Your golem be damned, I shall escape!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~!See("obsgol01")~ THEN BEGIN 1 // from:
  SAY #37831 /* ~(A voice sounds within your head.)

Mortals come to feed my hunger. Your deaths await you.~ */
  IF ~~ THEN EXIT
END
