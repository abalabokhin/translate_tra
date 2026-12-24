// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARDENO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARDENO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
!Global("JoinedBandits","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #1897 /* ~Сейчас они явно принимают всех подряд. Держись своей стороны лагеря, если не хочешь расстаться с жизнью. Моим хобгоблинам может понравиться твое мясо~ */
  IF ~~ THEN REPLY #1969 /* ~Да, сэр, я буду держаться в стороне.~ */ GOTO 1
  IF ~~ THEN REPLY #1970 /* ~О, не думаю, что им следует это делать. У меня очень жесткое мясо, они поломают себе все зубы, пытаясь его разжевать.~ */ GOTO 2
  IF ~~ THEN REPLY #1971 /* ~Я тебе башку разобью, если еще раз меня оскорбишь, мерзкий членогоблин.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1898 /* ~У тебя кишка тонка, как и у всех остальных. И что позволило твоей расе удержаться на вершине пищевой цепочки?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1899 /* ~Хм-м! Поверь, они смогут разжевать тебя. Поменьше шути, особенно в присутствии Тазока. Полуогры, как известно, не способны оценить тонкостей юмора других рас.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1900 /* ~Ты смеешь оскорблять меня в моем же собственном лагере?! Ты и вправду тупица! Вызывающие Дрожь, к оружию! Наше имя поливают грязью!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #5758 /* ~Я Арденор Краш, вожак Вызывающих Дрожь. Хотя большинство моих ребят считает, что мы служим Зентариму, на самом деле нам платит Железный Трон. Мои бандиты должны срывать все поставки железа, проходящие через этот регион.~ */
  IF ~~ THEN JOURNAL #26850 /* ~Тазок и бандиты
Оказывается, Вызывающие Дрожь были наняты Тазоком по требованию Железного Трона! Слухи об угрозе со стороны Зентарима выглядят крайне необоснованными в свете данной информации.~ */ EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 5 // from:
  SAY #5761 /* ~Я сейчас очень занят. Не беспокой меня.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8927 /* ~Напав на меня в прошлый раз, ты еще смеешь возвращаться сюда?! Я убью тебя за это!~ */
  IF ~~ THEN EXIT
END
