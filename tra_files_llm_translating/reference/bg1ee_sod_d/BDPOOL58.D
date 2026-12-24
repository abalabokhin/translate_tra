// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL58.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL58~

IF ~  RandomNum(11,1)
~ THEN BEGIN 0 // from:
  SAY #63356 /* ~Кто-то проник в лагерь? Невероятно!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,2)
~ THEN BEGIN 1 // from:
  SAY #63357 /* ~Не видели никокого подозрительного? Я слышал, что нарушитель нарушил цепь поставок.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,3)
~ THEN BEGIN 2 // from:
  SAY #63358 /* ~Я слышал кто-то просочился на склад и саботировал наше снабжение.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,4)
~ THEN BEGIN 3 // from:
  SAY #63359 /* ~Немедленно докладывать о подозрительных людях!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,5)
~ THEN BEGIN 4 // from:
  SAY #63360 /* ~Это работа Вотердипцев, их и их лакеев. Не богу дождаться, когда мы сокрушим их.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,6)
~ THEN BEGIN 5 // from:
  SAY #63361 /* ~Мы должны ответить - уничтожить припасы Вотердипцев!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,7)
~ THEN BEGIN 6 // from:
  SAY #63362 /* ~Здесь так темно, что я собственных рук не вижу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,8)
~ THEN BEGIN 7 // from:
  SAY #63363 /* ~Кто-нибудь слышал, сколько ущерба нанесено? Я слышал, что кто-то вломился на склад и устроил хаос.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,9)
~ THEN BEGIN 8 // from:
  SAY #63364 /* ~У меня ОТЛИЧНАЯ интуиция. Я узнаю диверсантов, как только увижу их. Ты в порядке?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,10)
~ THEN BEGIN 9 // from:
  SAY #63365 /* ~Праведники не дрогнут, независимо от провокаций.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,11)
~ THEN BEGIN 10 // from:
  SAY #63366 /* ~Каэлар приказывает, я подчиняюсь!~ */
  IF ~~ THEN EXIT
END
