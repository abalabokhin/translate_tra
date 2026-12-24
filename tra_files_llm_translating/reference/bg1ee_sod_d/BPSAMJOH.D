// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPSAMJOH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPSAMJOH~

IF ~~ THEN BEGIN 0 // from:
  SAY #29831 /* ~Не надо меня упрекать. Откуда мне было знать, что в некоторых местах резня запрещена?~ [BP_29831] */
  IF ~~ THEN REPLY #29832 /* ~Простая ошибка. Там должен быть намек.~ */ GOTO 1
  IF ~~ THEN REPLY #29833 /* ~Здравый смысл.~ */ EXTERN ~BPWYLLIA~ 1
  IF ~~ THEN REPLY #29712 /* ~Я лучше пойду.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #29834 /* ~Точно! Намек — это здравый смысл.~ [BP_29834] */
  IF ~~ THEN EXTERN ~BPKRANCO~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #29835 /* ~Обожаю резать гоблинов.~ [BP_29835] */
  IF ~~ THEN EXIT
END
