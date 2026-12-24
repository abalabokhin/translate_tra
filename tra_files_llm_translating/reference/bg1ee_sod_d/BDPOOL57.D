// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL57.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL57~

IF ~  RandomNum(11,1)
~ THEN BEGIN 0 // from:
  SAY #63345 /* ~Что это было?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,2)
~ THEN BEGIN 1 // from:
  SAY #63346 /* ~Я слышал шум наверху. Все в порядке?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,3)
~ THEN BEGIN 2 // from:
  SAY #63347 /* ~Приготовьтесь к бою - думаю нас атакуют!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,4)
~ THEN BEGIN 3 // from:
  SAY #63348 /* ~Здесь посторонние? Нам нужно защитить туннели.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,5)
~ THEN BEGIN 4 // from:
  SAY #63349 /* ~Вам разрешено здесь находиться?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,6)
~ THEN BEGIN 5 // from:
  SAY #63350 /* ~Только уполномоченный персонал может пройти дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,7)
~ THEN BEGIN 6 // from:
  SAY #63351 /* ~В этих пещерах много опасных существ. Будь осторожнее.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,8)
~ THEN BEGIN 7 // from:
  SAY #63352 /* ~Слава Освободительной армии! Победа Каэлар!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,9)
~ THEN BEGIN 8 // from:
  SAY #63353 /* ~Что-то происходит сверху, но я не знаю что.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,10)
~ THEN BEGIN 9 // from:
  SAY #63354 /* ~Я буду сидеть тихо и помалкивать, пока не получу приказы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,11)
~ THEN BEGIN 10 // from:
  SAY #63355 /* ~Я жду, пока кто-нибудь расскажет мне, что произошло наверху. Это был ужасный переполох.~ */
  IF ~~ THEN EXIT
END
