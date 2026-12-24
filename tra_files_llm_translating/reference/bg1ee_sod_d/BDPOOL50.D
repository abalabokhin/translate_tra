// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL50.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL50~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #63229 /* ~Нет времени болтать, <PRO_SIRMAAM>. У меня есть обязанности.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #63230 /* ~Здесь внизу так темно. Темно и страшно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #63231 /* ~Здесь внизу много странных созданий. Будь осторожен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #63232 /* ~Высматривай нарушителей. Не позволяй никому, кроме освободителей, ходить по туннелям.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #63233 /* ~Думаю я слышал крики в стенах. Может это призрак...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #63234 /* ~Смотри куда ступаешь. Здесь скользко.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #63235 /* ~Мы работаем, чтобы прославить Каэлар, а не себя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #63236 /* ~Здесь внизу хорошо и прохладно. Мне нравится.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #63237 /* ~Как думаешь, сколько мы здесь пробудем?Не думаю, что битва начнется в ближайшее время.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #63238 /* ~Ты почему-то кажешься знакомым. Мы встречались?~ */
  IF ~~ THEN EXIT
END
