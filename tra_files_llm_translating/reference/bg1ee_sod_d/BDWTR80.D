// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWTR80.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWTR80~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66915 /* ~От Побережья Меча тебе причитается долг благодарности.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66916 /* ~Освободительный поход не имел никаких шансов против объединенной мощи солдат Вотердипа и героя Врат Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66917 /* ~Хорошо встретились и хорошо исполнили. В этот день ты отлично поработал на Побережье Меча.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66918 /* ~Ты должен прийти в Вотердип. Посмотришь, что такое настоящий город.~ */
  IF ~~ THEN EXIT
END
