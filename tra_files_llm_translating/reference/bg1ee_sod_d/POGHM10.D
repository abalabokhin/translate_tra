// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POGHM10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POGHM10~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  RandomNum(7,1)
~ THEN BEGIN 0 // from:
  SAY #20508 /* ~Думаю, тебе удалось узнать что-нибудь стоящее за пределами этих стен, да, <CHARNAME>? Я знал, что ты прибежишь обратно еще до первого снега.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(7,2)
~ THEN BEGIN 1 // from:
  SAY #20509 /* ~Мы слышали о Горионе... Добро пожаловать домой, <CHARNAME>. Долгое же время пришлось тебе скорбеть.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(7,3)
~ THEN BEGIN 2 // from:
  SAY #20510 /* ~Здесь, в этих стенах, находятся представители Железного Трона, и пока мы говорим, они нарушают святость нашей драгоценной библиотеки! Алаундо не потерпел бы такого богохульства в священной гробнице Огмы! Держись подальше от них, дитя, дабы не заразили они тебя своими умыслами.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(7,4)
~ THEN BEGIN 3 // from:
  SAY #20511 /* ~Один из жрецов в последнее время повадился расчленять животных. Он утверждает, что делает это во имя знаний, но меня гложут сомнения. В его глазах виден неудержимый голод, когда он занимается этим...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(7,5)
~ THEN BEGIN 4 // from:
  SAY #20512 /* ~Нашу библиотеку посетил юноша по имени Коверас. Говорят, он знает наизусть все тексты великого Алаундо... На твоем месте, <CHARNAME>, я бы кое-чему у него поучился.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(7,7)
~ THEN BEGIN 5 // from:
  SAY #20514 /* ~Пожалуйста, не нарушай мою созерцательную прогулку.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(7,6)
~ THEN BEGIN 6 // from:
  SAY #20516 /* ~Ставишь левую ногу, поднимаешь обратно, ставишь левую ногу и трясешь ногой изрядно... Ох! Я, хм, не заметил тебя... Мудрость Огмы проявляется, хм, множеством способов... Пожалуй, я пойду.~ */
  IF ~~ THEN EXIT
END
