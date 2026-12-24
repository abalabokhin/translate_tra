// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHALME.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHALME~

IF ~~ THEN BEGIN 0 // from:
  SAY #69918 /* ~Ты хочешь, чтобы я сражался с <PRO_HIMHER>? Нет, сэр, я не буду этого делать. Прощай, лорд Душвик. Возможно, Тимора неплохо смотрится рядом с тобой - как никто другой не смотрелся бы.~ */
  IF ~~ THEN EXTERN ~BDLORDDU~ 2
END
