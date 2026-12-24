// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ZORL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ZORL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1277 /* ~Приветствую, я никогда раньше не видел тебя. Я Зорл, а ты, стало быть, <GIRLBOY> из детства Алдета?~ */
  IF ~~ THEN REPLY #1297 /* ~Да, мы дружим с самого детства.~ */ DO ~SetGlobal("TalkedToZorlIrenl","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #1298 /* ~Разумеется, но у меня нет времени болтать. Мне еще многое нужно обсудить с Алдетом.~ */ DO ~SetGlobal("TalkedToZorlIrenl","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.2
  SAY #1278 /* ~Быть может, мы поговорим в другое, более удобное время.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #1279 /* ~Так вы с Даброном тоже хорошие друзья?~ */
  IF ~~ THEN REPLY #1299 /* ~С Даброном?~ */ GOTO 3
  IF ~~ THEN REPLY #1300 /* ~Ах да, с Даброном. Конечно же.~ */ EXIT
  IF ~~ THEN REPLY #1301 /* ~Вообще-то, мне бы хотелось поговорить о былых временах с моим добрым другом. Увидимся позже.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #1280 /* ~Ты не помнишь брата Алдета? Очень любопытно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1281 /* ~Мне не нравится, когда всякие сопливые обезьяны лезут в нашу работу, Джасед! Только прикажи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1282 /* ~У тебя какой-то нездоровый интерес к прогулкам по залам нашего консорциума. Думаю, тебе лучше вернуться в свою комнату.~ */
  IF ~~ THEN REPLY #1302 /* ~Алдет разрешил мне свободно ходить повсюду.~ */ GOTO 13
  IF ~~ THEN REPLY #1303 /* ~Конечно, мне не нужны неприятности.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1283 /* ~Похоже, Алдет, у тебя худо с памятью. Ты, кажется, забываешь и даже выдумываешь элементы своего прошлого. Например, «друзей детства». Очень глупая ложь, мясо.~ */
  IF ~~ THEN EXTERN ~IRLENT~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #1284 /* ~Прежде чем ты умрешь, обезьяна, я должен передать тебе сообщение от нашего нанимателя, Риелтара. Он хочет, чтобы тебе стало известно, что ему очень понравилось мериться с тобой умом.~ */
  IF ~~ THEN EXTERN ~ALDETH~ 30
END

IF ~~ THEN BEGIN 8 // from:
  SAY #1285 /* ~Ты куда-то собираешься? Думаем тебе лучше остаться на празднестве. Почему бы тебе не пойти туда, где тебя ждут?~ */
  IF ~~ THEN REPLY #1304 /* ~Ты прав, я вернусь на вечеринку.~ */ EXIT
  IF ~~ THEN REPLY #1305 /* ~Мне жаль, но я не могу этого сделать.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #1286 /* ~Нет, это мне жаль.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #1287 /* ~Есть ли причина для этого вторжения?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #1288 /* ~Итак, тебе удалось узнать правду, обезьяна. Тебе же хуже. Приготовься к смерти!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #6604 /* ~Это было так великодушно со стороны Алдета.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 5.0
  SAY #7265 /* ~Мне плевать, что тебе сказал Алдет! Не соизволишь ли ты покинуть это место? Иначе тебе... не поздоровится, если ты этого не сделаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 14 // from:
  SAY #11812 /* ~Я занятой человек, мне надо управлять компанией. Пожалуйста, не беспокой меня.~ */
  IF ~~ THEN EXIT
END
