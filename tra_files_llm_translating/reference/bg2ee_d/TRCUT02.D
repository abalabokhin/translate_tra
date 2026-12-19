// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRCUT02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRCUT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #43688 /* ~Hear, hear!~ [TRCUT201] */
  IF ~~ THEN EXTERN ~TRCUT01~ 1
END
