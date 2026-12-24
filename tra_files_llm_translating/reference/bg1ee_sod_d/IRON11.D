// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON11~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4427 /* ~Ты здесь, чтобы выразить почтение нашему ужасающему владыке?~ */
  IF ~~ THEN REPLY #4428 /* ~Да, именно.~ */ GOTO 1
  IF ~~ THEN REPLY #4429 /* ~Нет! А теперь сдохни, мерзавец!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4430 /* ~Произнеси громко в молитве имя нашего ужасающего владыки.~ */
  IF ~~ THEN REPLY #4431 /* ~Я не хочу делать это прямо сейчас.~ */ GOTO 2
  IF ~~ THEN REPLY #4432 /* ~Во имя Черной Руки Бейна.~ */ GOTO 4
  IF ~~ THEN REPLY #4433 /* ~Во имя Лезвия Баала.~ */ GOTO 4
  IF ~~ THEN REPLY #4434 /* ~Во имя Черного Солнца Сирика.~ */ GOTO 3
  IF ~~ THEN REPLY #4435 /* ~Во имя неудач Бешабы.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.4
  SAY #4436 /* ~Неверный ответ.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #4437 /* ~Прекрасно! Можешь пройти.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2
  SAY #4438 /* ~Он мертв, тупица. А теперь сдохнешь и ты!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6263 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9223 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
