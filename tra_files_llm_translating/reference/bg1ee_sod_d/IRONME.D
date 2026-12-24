// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRONME.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRONME~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #1490 /* ~Что ты здесь делаешь? Если хочешь договориться о поставках железа для своей компании, то лучше иди куда-нибудь еще. Мы не сотрудничаем с другими организациями.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1491 /* ~Пощади, я расскажу тебе всё, что захочешь.~ */
  IF ~~ THEN REPLY #1496 /* ~Расскажи, где мне найти ваших руководителей.~ */ GOTO 2
  IF ~~ THEN REPLY #1497 /* ~Эй, прекрати ныть и убирайся отсюда!~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #1498 /* ~Ты мертвец, и никакие мольбы этого не изменят.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #1495 /* ~Они все в Кендлкипе, кроме Талдорна, он в своей комнате на одном из верхних этажей. Пожалуйста, не убивай меня.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27175 /* ~Расследование деятельности Железного Трона
Мне удалось узнать, что один из руководителей Железного Трона сейчас находится на четвертом этаже их цитадели.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6271 /* ~Что ж, <GIRLBOY>, если хочешь встретиться с руководителями Железного Трона, тебе нужно в Кендлкип. Именно туда отправились Брунос и Риелтар.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27176 /* ~Расследование деятельности Железного Трона
Один из торговцев сказал мне, что Брунос и Риелтар, двое из руководителей Железного Трона, отправились в Кендлкип.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9207 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END
