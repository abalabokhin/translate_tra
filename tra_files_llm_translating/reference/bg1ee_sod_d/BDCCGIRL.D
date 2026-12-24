// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCGIRL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCGIRL~

IF ~~ THEN BEGIN 0 // from:
  SAY #67289 /* ~Моя мама ушла.~ */
  IF ~~ THEN EXTERN ~BDCCWOM~ 1
END
