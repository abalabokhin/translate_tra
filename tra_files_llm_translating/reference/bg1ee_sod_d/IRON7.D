// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #4262 /* ~И кто же ты, <GIRLBOY>? Собираешься купить немного железа или еще чего-нибудь? Послушай, раз уж ты тут, может, дашь мне пару советов. Моя жена последнее время постоянно жалуется на нашу постельную жизнь. Видишь ли, со всеми этими проблемами и стрессами у моего жеребца энергии поубавилось, если понимаешь, о чём я.~ */
  IF ~~ THEN REPLY #4292 /* ~Зачем, во имя Девяти Кругов Ада, ты задаешь мне такой вопрос?~ */ GOTO 1
  IF ~~ THEN REPLY #4294 /* ~Эм, извини, мне нечего тебе посоветовать.~ */ GOTO 1
  IF ~~ THEN REPLY #4297 /* ~Ну, тебе надо чаще дышать свежим воздухом, возможно, это из-за испарений, которых полно в шахтах.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #4299 /* ~Эй, подожди-ка секунду! Теперь я тебя узнаю. Это из-за тебя, <GIRLBOY>, у нас в последнее время куча неприятностей. Сдавайся сейчас же!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7035 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9213 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
