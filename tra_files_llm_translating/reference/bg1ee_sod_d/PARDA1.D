// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PARDA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PARDA1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #9708 /* ~<CHARNAME>, у тебя порез над бровью. Что случилось, дитя? По твоим глазам я вижу, что-то здесь не так.~ */
  IF ~~ THEN REPLY #9709 /* ~Ох, Парда! Там был один тип, от него воняло, как от конюшни, и он... и он пытался убить меня. Это было ужасно...~ */ GOTO 1
  IF ~~ THEN REPLY #9710 /* ~Это... это ерунда, Парда. Одной из кошек не понравилось, когда ее гладят. Я в порядке, правда...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9711 /* ~Тогда поспеши, дитя. Закупи в гостинице всё необходимое и беги к Гориону, он около входа в библиотеку... У меня было такое чувство, что нечто подобное может случиться.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9712 /* ~Хм, да, ладно... Тогда закупи в гостинице всё необходимое, Горион уже заждался тебя, вам пора в путь.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  NumInPartyGT(1)
~ THEN BEGIN 3 // from:
  SAY #20641 /* ~Тебе нужно быть осторожнее. Некие странные личности спрашивали о ком-то по имени <CHARNAME>.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
