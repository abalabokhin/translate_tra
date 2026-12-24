// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK06~

IF ~~ THEN BEGIN 0 // from:
  SAY #28912 /* ~Молчи, червь! Вы не смогли даже пересечь соловьиную поляну, не разбудив охранника. Хозяйка Ночи оценила ваше темное предназначение и признала вас недостойными.~ [RSH103] */
  IF ~~ THEN EXTERN ~RSDAPP02~ 0
END

IF ~~ THEN BEGIN 1 // from: 2.0
  SAY #28913 /* ~Убить их во имя Шар!~ [RSH110] */
  IF ~~ THEN DO ~SetGlobal("CLOUD_PEAK","OH3000",2)
Shout(999)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28911 /* ~Смотрите, братья мои. Незваные гости!~ [RSH109] */
  IF ~~ THEN GOTO 1
END
