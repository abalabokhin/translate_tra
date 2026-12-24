// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOBGOD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOBGOD~

IF ~~ THEN BEGIN 0 // from:
  SAY #3372 /* ~Гар! Ток-Ла!~ */
  IF ~~ THEN EXTERN ~KROTAN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3374 /* ~Гар! Ток-Ла!~ */
  IF ~~ THEN EXTERN ~KROTAN~ 8
END
