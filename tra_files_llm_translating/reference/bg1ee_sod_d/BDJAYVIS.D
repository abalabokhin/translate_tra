// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJAYVIS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJAYVIS~

IF ~~ THEN BEGIN 0 // from:
  SAY #35796 /* ~Простите меня госпожа, умоляю вас!~ */
  IF ~~ THEN EXTERN ~BDCAELAR~ 1
END
