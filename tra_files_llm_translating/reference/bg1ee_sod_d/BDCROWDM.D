// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCROWDM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCROWDM~

IF ~  Global("bd_plot","global",60)
~ THEN BEGIN 0 // from:
  SAY #35558 /* ~Это правда, <CHARNAME>? Ты дитя Баала?~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 267
END
