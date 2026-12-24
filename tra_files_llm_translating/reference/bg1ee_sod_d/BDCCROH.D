// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCROH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCROH~

IF ~~ THEN BEGIN 0 // from:
  SAY #67230 /* ~Она должна отказаться от короны? Почему она не может просто остаться принцессой?~ [BD67230] */
  IF ~~ THEN EXTERN ~BDCCCOR~ 1
END
