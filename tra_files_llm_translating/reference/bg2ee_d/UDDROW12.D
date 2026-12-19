// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW12.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW12~

IF ~~ THEN BEGIN 0 // from:
  SAY #52793 /* ~Free us! Let us out of here!~ */
  IF ~~ THEN EXTERN ~UDDROW14~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52803 /* ~Insolent bastards! This could just as easily be you, fools! Darkness take you both!~ */
  IF ~~ THEN EXTERN ~UDDROW15~ 2
END

IF ~True()~ THEN BEGIN 2 // from:
  SAY #52821 /* ~Look upon us refugees of House DeVir, <MALEFEMALE>, and know that this too could one day be your fate if Lolth is unkind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #52825 /* ~No! Malafein! No!~ */
  IF ~~ THEN EXIT
END
