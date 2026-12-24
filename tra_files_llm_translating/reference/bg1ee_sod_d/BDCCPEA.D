// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCPEA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCPEA~

IF ~~ THEN BEGIN 0 // from:
  SAY #67288 /* ~Ты мог бы спасти меня. Ты мог бы, если бы попытался, но ты не сделал этого. Моя кровь на твоих руках.~ */
  IF ~~ THEN EXTERN ~BDCCGIRL~ 0
END
