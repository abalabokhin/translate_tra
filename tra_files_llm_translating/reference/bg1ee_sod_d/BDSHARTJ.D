// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSHARTJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSHARTJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57755 /* ~Существо жалуется на шум, а ты шумишь ещё больше. Ты можешь быть человечнее?~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57762 /* ~Смотри, чтобы ты не «сбилась» с дороги, волшебница. Если я поймаю тебя ещё раз, он будет последним. Иди же.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 11
END
