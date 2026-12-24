// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL19.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL19~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #65799 /* ~Подайте монетку потерявшему всё из-за Каэлар Аргент!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #65800 /* ~Если бы я мог позволить себе выпить в «Эльфийской песне»! Хотел бы услышать голос кого-то несчастнее, чем я.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #65801 /* ~Я не был богат до того, как освободители забрали мой дом, но хоть спать на булыжниках не приходилось.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #65802 /* ~Меня выгнали из Железного Трона. Этот пучеглазый трус сказал, что я хулиган. МНЕ! Хулиган! Я ему покажу, кто хулиган! Да я...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #65803 /* ~У нас нет денег, чтобы заплатить за ночлег. Что мы будем делать?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #65804 /* ~Я пришёл сюда десять дней назад, и с тех ни разу нормально не спал.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #65805 /* ~Я скучаю по своей козе. Надеюсь, старушка Виши в порядке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #65806 /* ~У меня ничего нет и никому до этого нет дела.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #65807 /* ~Если я не найду места для ночлега, придется кого-нибудь ограбить, просто чтобы на ночь получить теплую постель. Отчаянные времена.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #65808 /* ~Я потерял свой дом, свою семью и почти всё золото из-за Освободительного похода. Теперь всё, что я хочу - это выпить.~ */
  IF ~~ THEN EXIT
END
