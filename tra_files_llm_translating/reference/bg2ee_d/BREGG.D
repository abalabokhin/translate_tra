// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BREGG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BREGG~

IF ~~ THEN BEGIN 0 // from:
  SAY #29841 /* ~Calm down, Cohrvale. Mr. F. don't like ye killin' people in the streets.~ [BREGG01] */
  IF ~~ THEN EXTERN ~COHRVALE~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29852 /* ~Now ye've done it, blasted fool! Couldn't ye see <PRO_HESHE> was armed?~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
