// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : THUG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~THUG~

IF ~~ THEN BEGIN 0 // from:
  SAY #21764 /* ~Ну, если по твоим словам эта безделушка настоящая, так что же ты сам туда не спустишься?~ */
  IF ~~ THEN EXTERN ~GALKEN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #21765 /* ~Ты дурак, Галкен.~ */
  IF ~~ THEN EXIT
END
