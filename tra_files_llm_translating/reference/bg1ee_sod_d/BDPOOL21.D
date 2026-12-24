// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL21.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL21~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #52889 /* ~Я потерял всё... всё.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #52890 /* ~Трактир сгорел несколько дней назад, и теперь в дороге у нас даже нет крыши над головой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #52891 /* ~Освободительный поход забрал мой провиант и оставил меня умирать. Я направляюсь на юг и что же вижу? Ещё больше бедствий.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #52892 /* ~Я не могу найти свою сестру с тех пор, как прошёл освободительный поход. С ней всё будет в порядке, правда?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #52893 /* ~Пятьдесят лет моя семья владела этой фермой. Теперь всё пропало, благодаря этой Сияющей Ведьме.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #52894 /* ~Хотелось бы, чтобы трактир всё ещё стоял, но освободители сожгли его дотла. Не очень благородный поступок.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #52903 /* ~Освободители сконцентрировались на мосту. Теперь никто не может перебраться через Извилистую Реку.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #52895 /* ~Я молился Хелму, чтобы он защитил, но освободители всё равно сожгли мой дом. Неужели и правда боги на стороне Каэлар?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #52896 /* ~Так или иначе, я собирался переезжать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #52897 /* ~Наёмники Каэлар могли оставить хотя бы трактир, чтобы нам было где остановиться на ночлег.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #52898 /* ~У меня почти закончилась еда. Думаю, что мне предстоят голодные времена.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #52899 /* ~Чего освободительный поход надеется добиться? Они захватили мост, и теперь мы даже не можем двинуться на север.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #52900 /* ~Я видел тебя раньше. Недавно во Вратах Балдура... ведь это ты убил<PRO_HIMHER> Саревока. Ты можешь нам помочь!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #52901 /* ~Уверен, что у тебя есть дела и поважнее, чем болтать со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #52902 /* ~Рад видеть вас, <PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END
