// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRCUT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRCUT01~

IF ~~ THEN BEGIN 0 // from:
  SAY #43687 /* ~Bravo! BRAVO!~ [TRCUT101] */
  IF ~~ THEN EXTERN ~TRCUT02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43689 /* ~You have saved us all!~ [TRCUT102] */
  IF ~~ THEN EXTERN ~TRCUT05~ 0
END
