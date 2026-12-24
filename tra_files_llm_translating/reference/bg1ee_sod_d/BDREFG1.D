// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDREFG1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDREFG1~

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #52889 /* ~Я потерял всё... всё.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #52890 /* ~Трактир сгорел несколько дней назад, и теперь в дороге у нас даже нет крыши над головой.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #52891 /* ~Освободительный поход забрал мой провиант и оставил меня умирать. Я направляюсь на юг и что же вижу? Ещё больше бедствий.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #52892 /* ~Я не могу найти свою сестру с тех пор, как прошёл освободительный поход. С ней всё будет в порядке, правда?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #52893 /* ~Пятьдесят лет моя семья владела этой фермой. Теперь всё пропало, благодаря этой Сияющей Ведьме.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #52894 /* ~Хотелось бы, чтобы трактир всё ещё стоял, но освободители сожгли его дотла. Не очень благородный поступок.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #52903 /* ~Освободители сконцентрировались на мосту. Теперь никто не может перебраться через Извилистую Реку.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #52895 /* ~Я молился Хелму, чтобы он защитил, но освободители всё равно сожгли мой дом. Неужели и правда боги на стороне Каэлар?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #52896 /* ~Так или иначе, я собирался переезжать.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #52897 /* ~Наёмники Каэлар могли оставить хотя бы трактир, чтобы нам было где остановиться на ночлег.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #52898 /* ~У меня почти закончилась еда. Думаю, что мне предстоят голодные времена.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #52899 /* ~Чего освободительный поход надеется добиться? Они захватили мост, и теперь мы даже не можем двинуться на север.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #52900 /* ~Я видел тебя раньше. Недавно во Вратах Балдура... ведь это ты убил<PRO_HIMHER> Саревока. Ты можешь нам помочь!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #52901 /* ~Уверен, что у тебя есть дела и поважнее, чем болтать со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",156)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #52902 /* ~Рад видеть вас, <PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,1)
~ THEN BEGIN 15 // from:
  SAY #55886 /* ~Что это был за шум?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,2)
~ THEN BEGIN 16 // from:
  SAY #55887 /* ~Мы видели дым. Что на этот раз Освободительный поход замышляет?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,3)
~ THEN BEGIN 17 // from:
  SAY #55888 /* ~Неужели может быть хуже?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,4)
~ THEN BEGIN 18 // from:
  SAY #55889 /* ~Освободительный поход не несёт ничего, кроме разрушений. Ты ДОЛЖЕН остановить это.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,5)
~ THEN BEGIN 19 // from:
  SAY #55890 /* ~Прошу прощения, в данный момент я не в настроении общаться.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,6)
~ THEN BEGIN 20 // from:
  SAY #55891 /* ~Проклятая преисподняя, что на этот раз проклятый Освободительный поход проклято замышляет?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,7)
~ THEN BEGIN 21 // from:
  SAY #55892 /* ~Мне кажется, что у тебя есть дела и поважнее, чем общаться со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,8)
~ THEN BEGIN 22 // from:
  SAY #55893 /* ~Освободительный поход забрал почти всё, а остальное сжёг. И как, интересно, мы сможем начать всё с начала?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,9)
~ THEN BEGIN 23 // from:
  SAY #55894 /* ~Куда мы теперь пойдём?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,10)
~ THEN BEGIN 24 // from:
  SAY #55895 /* ~Возможно, нам СТОИТ присоединиться к Освободительному походу. Они говорят, что будут кормить и одевать любого, кто сражается за них.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,11)
~ THEN BEGIN 25 // from:
  SAY #55896 /* ~Кто-то должен остановить Освободительный поход и их ведьму-лидера.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,12)
~ THEN BEGIN 26 // from:
  SAY #55897 /* ~Кто-то положит конец безумию Каэлар. Остальным из нас просто нужно держаться, пока это не произойдёт.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,13)
~ THEN BEGIN 27 // from:
  SAY #55898 /* ~Однажды, я уронил зажжённую масляную лампу. Это было уже ужасно. Однако, что произошло на переправе... ну, хорошо, что я не был ближе, чем находился.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,14)
~ THEN BEGIN 28 // from:
  SAY #55899 /* ~Кто-нибудь примет меня. Не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",155)
RandomNum(15,15)
~ THEN BEGIN 29 // from:
  SAY #55900 /* ~Такое разрушение и потеря. Но всё равно мы как-то продолжаем.~ */
  IF ~~ THEN EXIT
END
