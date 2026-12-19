// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WOMAND.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WOMAND~

IF ~~ THEN BEGIN 0 // from:
  SAY #9288 /* ~Lehtinan~ */
  IF ~~ THEN EXTERN ~VOICE~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9289 /* ~Lehtinan~ */
  IF ~~ THEN EXTERN ~VOICE~ 25
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9290 /* ~Delon~ */
  IF ~~ THEN EXTERN ~VOICE~ 26
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9291 /* ~Delon~ */
  IF ~~ THEN EXTERN ~VOICE~ 27
END
