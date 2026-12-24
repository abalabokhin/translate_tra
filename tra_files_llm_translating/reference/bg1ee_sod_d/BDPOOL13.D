// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL13.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL13~

IF ~  RandomNum(9,1)
~ THEN BEGIN 0 // from:
  SAY #62838 /* ~Интересуешься компанией на вечер?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,2)
~ THEN BEGIN 1 // from:
  SAY #62839 /* ~Прости, милашка, я занят.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,3)
~ THEN BEGIN 2 // from:
  SAY #62840 /* ~Я хочу видеть золото, просто чтобы ты знал.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,4)
~ THEN BEGIN 3 // from:
  SAY #62841 /* ~Красота сильнее меча.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,5)
~ THEN BEGIN 4 // from:
  SAY #62842 /* ~Может я и куртизанка, но я заслуживаю уважения.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,6)
~ THEN BEGIN 5 // from:
  SAY #62843 /* ~Я устанавливаю цену и место. Не нравится - проходи мимо.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,7)
~ THEN BEGIN 6 // from:
  SAY #62844 /* ~Все, что стоит делать, делается медленно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,8)
~ THEN BEGIN 7 // from:
  SAY #62845 /* ~Нравится то, что видишь, дорогуша? У тебя дорогие вкусы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,9)
~ THEN BEGIN 8 // from:
  SAY #62846 /* ~Сейчас тяжело, со всеми этими беженцами в городе. У большинства нет денег, и только одна вещь для продажи...~ */
  IF ~~ THEN EXIT
END
