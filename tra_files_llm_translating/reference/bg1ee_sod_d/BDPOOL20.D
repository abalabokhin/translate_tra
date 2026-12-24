// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL20.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL20~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62733 /* ~Как думаешь, сколько мы будем стоять лагерем? Каэлар продвигается - нам стоит делать то же.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62734 /* ~Следующая задача — достичь моста Прибрежного Пути раньше освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62735 /* ~Мы разберемся здесь, пока вы разведаете дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62736 /* ~Даже у моих мозолей уже есть мозоли. Хочешь увидеть их? Вот, смотри. Смотри на мои мозоли.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62737 /* ~Надеюсь, освободителям нравится вкус пылающих кулаков. Они на очереди получить их полное лицо.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62738 /* ~Столб черного дыма поднимается на северо-востоке? Интересно, что там происходит.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62739 /* ~Извиняюсь, не могу говорить, долг зовет меня вон за то дерево.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62740 /* ~Я думал выпить в Таверне Прибрежного Пути сегодня, но ее сожгли. Боги! Почему моя жизнь так сложна?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62741 /* ~Они говорят, что армия марширует желудком, но я марширую новыми ботинками, купленными мамочкой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62742 /* ~У нас здесь много достойных людей. Жителям Вотердипа и Даггерфорда лучше ничем не уступать - я не хочу нести наших «друзей»~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62743 /* ~Я не могу дождаться встречи с этим так называемым Освободительным походом. Мы устроим им страшную порку.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62744 /* ~Приветствую. Рад видеть героя Врат Балдура на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62745 /* ~Не хочу, чтобы меня видели с тобой. Без обид, но но мы все слышали слухи, а мне еще с этими людьми работать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62746 /* ~Накройте припасы парусиной на случай дождя. Погода здесь непредсказуема.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62747 /* ~Если Освободительный поход думает удержать торговый путь, пусть подумает еще раз.~ */
  IF ~~ THEN EXIT
END
