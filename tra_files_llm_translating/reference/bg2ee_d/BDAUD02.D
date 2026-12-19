// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDAUD02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDAUD02~

IF ~~ THEN BEGIN 0 // from:
  SAY #42032 /* ~Boo! Booo!~ */
  IF ~~ THEN EXTERN ~BDAUD03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42035 /* ~(I saw it done better in Calimport, actually.)~ */
  IF ~~ THEN EXTERN ~BDAUD03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #42038 /* ~A masterpiece! *clap* *clap*~ */
  IF ~~ THEN EXTERN ~BDAUD03~ 2
END
