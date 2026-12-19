// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCROWD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCROWD1~

IF ~~ THEN BEGIN 0 // from:
  SAY #29902 /* ~Say... that's not the actor they had last time!~ [FFCR0101] */
  IF ~~ THEN EXTERN ~FFACTOR2~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29922 /* ~Boo! BOO, that's awful! Terrible!~ [FFCR0102] */
  IF ~~ THEN EXTERN ~FFBIFF01~ 8
END
