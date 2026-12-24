// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKORME2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKORME2~

IF ~  GlobalLT("BD_MERC_MACHINE_OT","BD0130",3)
~ THEN BEGIN 0 // from:
  SAY #64149 /* ~Стоять! Нам поручено охранять это устройство, и ты дальше не пройдешь.~ */
  IF ~~ THEN REPLY #64150 /* ~Вы наемники? Возможно, мы сможем договориться.~ */ EXTERN ~BDKORME1~ 3
  IF ~~ THEN REPLY #64151 /* ~Я уже здесь. Ты не сможешь меня остановить.~ */ EXTERN ~BDKORME1~ 6
  IF ~~ THEN REPLY #64152 /* ~Готовься к смерти.~ */ EXTERN ~BDKORME1~ 6
END
