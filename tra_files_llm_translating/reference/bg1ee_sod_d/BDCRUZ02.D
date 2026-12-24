// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUZ02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUZ02~

IF ~~ THEN BEGIN 0 // from:
  SAY #56778 /* ~Ты убил его, не так ли? Ты убил Белбена!!~ */
  IF ~~ THEN EXTERN ~BDCRUZ01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56783 /* ~Если ты не знаешь кто такой Белбен, значит у тебя не должно быть причин, чтобы шариться тут.~ */
  IF ~~ THEN EXTERN ~BDCRUZ01~ 1
END
