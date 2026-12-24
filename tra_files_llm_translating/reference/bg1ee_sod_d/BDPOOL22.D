// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL22.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL22~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #55886 /* ~Что это был за шум?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #55887 /* ~Мы видели дым. Что на этот раз Освободительный поход замышляет?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #55888 /* ~Неужели может быть хуже?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #55889 /* ~Освободительный поход не несёт ничего, кроме разрушений. Ты ДОЛЖЕН остановить это.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #55890 /* ~Прошу прощения, в данный момент я не в настроении общаться.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #55891 /* ~Проклятая преисподняя, что на этот раз проклятый Освободительный поход проклято замышляет?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #55892 /* ~Мне кажется, что у тебя есть дела и поважнее, чем общаться со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #55893 /* ~Освободительный поход забрал почти всё, а остальное сжёг. И как, интересно, мы сможем начать всё с начала?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #55894 /* ~Куда мы теперь пойдём?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #55895 /* ~Возможно, нам СТОИТ присоединиться к Освободительному походу. Они говорят, что будут кормить и одевать любого, кто сражается за них.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #55896 /* ~Кто-то должен остановить Освободительный поход и их ведьму-лидера.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #55897 /* ~Кто-то положит конец безумию Каэлар. Остальным из нас просто нужно держаться, пока это не произойдёт.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #55898 /* ~Однажды, я уронил зажжённую масляную лампу. Это было уже ужасно. Однако, что произошло на переправе... ну, хорошо, что я не был ближе, чем находился.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #55899 /* ~Кто-нибудь примет меня. Не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #55900 /* ~Такое разрушение и потеря. Но всё равно мы как-то продолжаем.~ */
  IF ~~ THEN EXIT
END
