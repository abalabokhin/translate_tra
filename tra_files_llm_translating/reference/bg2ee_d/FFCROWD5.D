// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCROWD5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCROWD5~

IF ~~ THEN BEGIN 0 // from:
  SAY #29919 /* ~Lliira's bane! I refuse to watch this!~ [FFCRO501] */
  IF ~~ THEN EXTERN ~FFCROWD3~ 1
END
