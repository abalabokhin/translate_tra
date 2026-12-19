// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMVAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMVAI~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #19474 /* ~I can carry no more. I must drop what you gave upon the ground.~ [KELDOR39] */
  IF ~~ THEN EXIT
END
