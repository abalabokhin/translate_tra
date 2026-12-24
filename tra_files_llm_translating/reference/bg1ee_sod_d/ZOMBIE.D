// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ZOMBIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ZOMBIE~

IF ~~ THEN BEGIN 0 // from:
  SAY #93 /* ~Э-э-э...~ [ZOMBI01] */
  IF ~~ THEN EXTERN ~BASSIL~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #95 /* ~Х-х-х-х-х...~ */
  IF ~~ THEN EXTERN ~BASSIL~ 2
END
