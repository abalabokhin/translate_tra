// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31713 /* ~Игру можно поставить на паузу в любой момент, нажав на значок с часами в левой нижней части игрового экрана. Снятие с паузы осуществляется точно таким же образом. Пауза очень полезна во время боя, поскольку дает возможность грамотно спланировать дальнейшие действия. В режиме паузы удобнее всего отдавать команды. После ее отключения персонажи начнут выполнять полученные указания. Если не использовать режим паузы, игра может показаться слишком сложной.~ */
  IF ~~ THEN EXIT
END
