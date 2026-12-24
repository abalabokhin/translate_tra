// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LUCKY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LUCKY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11701 /* ~Привет, <GIRLBOY>. Добро пожаловать к Счастливчику Аэлло, у которого цены настолько низки, что, кажется, будто их неправильно написали. Никто не продает дешевле меня, потому что дешевле никто не покупает. Если найдешь по эту сторону Калимшана цены ниже, скорее всего, то, что ты купишь, просто убьет тебя. Чем могу быть полезен?~ */
  IF ~~ THEN REPLY #11705 /* ~Значит, у тебя самый дешевый товар в округе? Дай-ка взглянуть.~ */ DO ~StartStore("stocheap",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #11706 /* ~Нет, спасибо. Как заплатишь, то и получишь.~ */ EXIT
END
