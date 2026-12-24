// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL30.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL30~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63000 /* ~Как дела у защитников форта?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63001 /* ~Извините меня. Я обещал Фрэйру Тажику помочь постирать бинты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63002 /* ~Эта осада когда-нибудь закончится? Хотя - какая разница. Всё моё имущество осталось за пределами форта, когда на нас обрушились освободители.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63003 /* ~Я помогаю защитникам всем, чем могу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63004 /* ~Приятно познакомиться, <PRO_SIRMAAM>. Сколько ещё мы будем сидеть в этой ловушке?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63005 /* ~Я знаю тебя. Я из Врат Балдура. Там поговаривают, что ты несешь неудачу, куда бы не отправился.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63006 /* ~У тебя должно быть есть дела поважнее, чем болтовня со мной. Я знаю, знаю.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63007 /* ~Недавно мимо пробежала собака. Надеюсь, с моей собакой всё в порядке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63008 /* ~Я не понимаю, почему солдаты получают кровати, а МЫ должны спать на полу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63009 /* ~Когда я выберусь отсюда, первое, что я сделаю, это приготовлю вкусного кролика.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63010 /* ~Люди в форме заставляют меня нервничать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63011 /* ~Здесь всё равно лучше, чем на дороге. Конечно, я сплю в канавах.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63012 /* ~Нам нужен бард, который сложит песню о храбрых защитниках Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63013 /* ~Мы достаточно хорошо снабжены и вооружены. Но боевой дух падает с каждым днем.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63014 /* ~Если бы не старая травма, полученная при метании диска, я бы защищал форт.~ */
  IF ~~ THEN EXIT
END
