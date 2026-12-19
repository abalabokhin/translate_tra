// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCROWD4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCROWD4~

IF ~~ THEN BEGIN 0 // from:
  SAY #29913 /* ~Oh, terrible! Get him off the stage!~ [FFCRO401] */
  IF ~~ THEN EXTERN ~FFBIFF01~ 5
END
