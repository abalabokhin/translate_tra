// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK05~

IF ~  Global("CLOUD_PEAK","OH3000",1)
~ THEN BEGIN 0 // from:
  SAY #28910 /* ~...самые достойные, кто уже начал свое обучение в вышестоящем храме. А значит, вы, ничтожные твари, слабые, немощные, глупые и непокорные.~ [RSH101] */
  IF ~~ THEN EXTERN ~RSDAPP01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28911 /* ~Смотрите, братья мои. Незваные гости!~ [RSH109] */
  IF ~~ THEN EXTERN ~RSDMNK06~ 1
END
