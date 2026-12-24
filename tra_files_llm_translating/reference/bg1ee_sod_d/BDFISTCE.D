// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTCE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTCE~

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
~ THEN BEGIN 0 // from:
  SAY #69841 /* ~Я думал, что ты не другой Саревок. Думаю, я ошибался..~ [BD69841] */
  IF ~~ THEN EXIT
END
