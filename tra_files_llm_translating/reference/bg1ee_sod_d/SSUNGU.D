// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SSUNGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SSUNGU~

IF ~~ THEN BEGIN 0 // from:
  SAY #1000 /* ~Тебе нельзя входить в это здание.~ */
  IF ~~ THEN REPLY #1006 /* ~Я здесь, чтобы встретиться с Джассо.~ */ GOTO 1
  IF ~~ THEN REPLY #1007 /* ~Почему нет?~ */ GOTO 2
  IF ~~ THEN REPLY #1008 /* ~Ладно, увидимся позже.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1001 /* ~В таком случае, пожалуйста, подожди здесь, я сообщу ему о твоем прибытии.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1002 /* ~Потому что это не общественное здание, тупица. Вали отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1003 /* ~Что ты здесь делаешь?! Нарушители, у нас нарушители!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #1004 /* ~Если сдашься, мы мирно выведем тебя из здания.~ */
  IF ~~ THEN REPLY #1009 /* ~Я не сдамся без боя.~ */ EXIT
  IF ~~ THEN REPLY #1010 /* ~Это меня устроит. Я сдаюсь.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1005 /* ~Убить? Но это же противозаконно.~ */
  IF ~~ THEN EXTERN ~DOPPSM~ 6
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6388 /* ~Я всего лишь наемный стражник и за знания мне не платят. Извиняй, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9085 /* ~Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
