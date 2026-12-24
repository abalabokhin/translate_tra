// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KNIGHTSK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KNIGHTSK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11871 /* ~Убей меня... забери доспех...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
