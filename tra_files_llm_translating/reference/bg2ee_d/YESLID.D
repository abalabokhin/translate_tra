// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YESLID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YESLID~

IF ~~ THEN BEGIN 0 // from:
  SAY #3370 /* ~Circus Worker~ */
  IF ~~ THEN EXTERN ~SHARTD~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3371 /* ~Qilue's Home~ */
  IF ~~ THEN EXTERN ~TIAXD~ 0
END
