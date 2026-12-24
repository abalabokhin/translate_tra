// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWATER1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWATER1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #65558 /* ~Замок пал - сегодня наш день!~ */
  IF ~~ THEN EXTERN ~BDDELANC~ 84
END
