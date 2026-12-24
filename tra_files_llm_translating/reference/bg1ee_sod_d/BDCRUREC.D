// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUREC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUREC~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #51300 /* ~Всё в порядке, <PRO_SIRMAAM>!~ */
  IF ~~ THEN EXIT
END
