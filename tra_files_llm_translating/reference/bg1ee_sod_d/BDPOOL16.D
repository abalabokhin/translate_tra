// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL16.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL16~

IF ~  RandomNum(11,1)
~ THEN BEGIN 0 // from:
  SAY #62876 /* ~Я просто хочу выспаться в постели.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,2)
~ THEN BEGIN 1 // from:
  SAY #62877 /* ~Мы не можем быть на улице всю ночь. Совет хочет, чтобы мы спали булыжниках?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,3)
~ THEN BEGIN 2 // from:
  SAY #62878 /* ~По крайней мере пару часов назад пришел монах и дал нам немного хлеба.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,4)
~ THEN BEGIN 3 // from:
  SAY #62879 /* ~Я готов упасть, настолько устали мои ноги.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,5)
~ THEN BEGIN 4 // from:
  SAY #62880 /* ~Освободительный поход забрал у нас наши дома и родственников. Теперь нам даже голову преклонить негде.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,6)
~ THEN BEGIN 5 // from:
  SAY #62881 /* ~Впустите нас! Люди внутри достаточно отдохнули, теперь наш черед!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,7)
~ THEN BEGIN 6 // from:
  SAY #62883 /* ~Разве никто не может поговорить с людьми внутри, чтобы нас впустили?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,8)
~ THEN BEGIN 7 // from:
  SAY #62884 /* ~Полагаю, мы должны быть благодарны, что сейчас не середина зимы. Тем не менее, они могли бы дать нам несколько одеял.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,9)
~ THEN BEGIN 8 // from:
  SAY #62885 /* ~«Вы найдёте убежище во Вратах Балдура». Конское дерьмо, вот что это.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,10)
~ THEN BEGIN 9 // from:
  SAY #62886 /* ~Все бы отдал за ночь в собственном доме. Наемники Каэлар сожгли его дотла.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,11)
IsGabber(Player1)
~ THEN BEGIN 10 // from:
  SAY #62888 /* ~Эй ты! Да ты, герой Врат Балдура. Видишь, что Освободительный поход сотворил с нами? Что ты собираешься с этим делать?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,11)
!IsGabber(Player1)
~ THEN BEGIN 11 // from:
  SAY #62887 /* ~Впустите нас! Нельзя так обращаться с людьми!~ */
  IF ~~ THEN EXIT
END
