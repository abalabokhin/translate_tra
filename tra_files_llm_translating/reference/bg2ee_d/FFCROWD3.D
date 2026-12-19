// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCROWD3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCROWD3~

IF ~~ THEN BEGIN 0 // from:
  SAY #29907 /* ~This is terrible! Awful!~ [FFCRO301] */
  IF ~~ THEN EXTERN ~FFACTOR1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29921 /* ~I agree—boo! Boo!~ [FFCRO302] */
  IF ~~ THEN EXTERN ~FFCROWD1~ 1
END
