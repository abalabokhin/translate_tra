// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGFX1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGFX1~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #58098 /* ~Держись подальше. Я слышал, что случилось на Боарескирском мосту.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #58099 /* ~Ты герой Врат Балдура, да? Я думал, что ты ушёл на задание.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #58100 /* ~Ищешь генерала Стоунхэнд? Она здесь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #58101 /* ~Я здесь, а моя проклятая жена вернулась в Даггерфорд с моим проклятым братом, будь проклята Каэлар с её проклятым Освободительным походом. Будь проклято всё, вот что.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #58102 /* ~Подкрепление Пламенного Кулака прибыло, но мы всё ещё стоим без дела. О чём думает этот напыщенный дурак Де Ленси?~ */
  IF ~~ THEN EXIT
END
