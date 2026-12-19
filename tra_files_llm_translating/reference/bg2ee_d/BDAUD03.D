// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDAUD03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDAUD03~

IF ~~ THEN BEGIN 0 // from:
  SAY #42033 /* ~(I've never seen such a terrible performance of the Turmish play! These actors are awful!) Boo! Hiss!~ */
  IF ~~ THEN EXTERN ~BDCOUN02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42036 /* ~*clap* *clap* Excellently done!~ */
  IF ~~ THEN EXTERN ~BDCOUN02~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #42039 /* ~Wonderful! Absolutely wonderful! *clap* *clap* *clap*~ */
  IF ~~ THEN EXTERN ~BDCOUN02~ 0
END
