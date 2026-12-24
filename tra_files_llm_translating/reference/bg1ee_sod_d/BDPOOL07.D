// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL07.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL07~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62748 /* ~Ничего не давать заключенным. Никаких физических контактов.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62749 /* ~Половина этого отребья беженцы с севера. Ни денег ни манер. Они заслужили посидеть взаперти.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62750 /* ~Держись подальше от проблем, если не хочешь загреметь сюда.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62751 /* ~Доброго дня, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62752 /* ~Заканчивай свои дела и уходи. Здесь тебе не зоопарк.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62753 /* ~Половина Кулака разбросана отсюда до Облачных Пиков в попытке восстановить порядок после железного кризиса. У нас чудовищный недостаток людей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62754 /* ~Этот парень Тиакс рехнулся. Полностью крыша съехала. Терпеть его не могу, но некоторые здесь считают его кем то вроде талисмана.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62755 /* ~Рады видеть вас, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62756 /* ~Я много слышал о тебе. Не только хорошее. Я приглядываю за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62757 /* ~Замки камер невозможно взломать. Сконструировано и изготовлено лично Халбаззером. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62758 /* ~Сообщите мне, если я еще чем-то могу вам помочь, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62759 /* ~Нам не хватит места в камерах, если беженцы продолжат заполонять город. Они в отчаянье, а отчаявшиеся люди совершают отчаянные поступки.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62760 /* ~Мы произвели за этот месяц больше арестов, чем за любой другой, но что мы за это получили? Ничего, вот что.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62761 /* ~Мне жаль некоторых из этих заключенных. Нескольких. Большинство из них там, где должны быть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62762 /* ~Я узнал тебя! Ты убил Саревока. Отличная работа!~ */
  IF ~~ THEN EXIT
END
