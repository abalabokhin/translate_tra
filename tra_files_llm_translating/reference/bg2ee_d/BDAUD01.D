// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDAUD01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDAUD01~

IF ~~ THEN BEGIN 0 // from:
  SAY #42031 /* ~(Why is he clapping? The play was... was... horrendous!)~ */
  IF ~~ THEN EXTERN ~BDAUD02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42034 /* ~(Well... it was all right, I suppose.) *clap* *clap*~ */
  IF ~~ THEN EXTERN ~BDAUD02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #42037 /* ~(I've... never seen the Turmish play done better!) Bravo! Encore!~ */
  IF ~~ THEN EXTERN ~BDAUD02~ 2
END
