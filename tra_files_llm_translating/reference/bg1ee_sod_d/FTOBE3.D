// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8077 /* ~Как смеешь ты входить в мой дом без приглашения! Во времена моих странствий за такое оскорбление тебе бы меч воткнули в спину! Если бы не общественные устои, я бы задала тебе заслуженную трепку!~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8084 /* ~В этом нет необходимости. Ты, похоже, можешь за себя постоять, так что я и не подумаю нападать на тебя.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8085 /* ~В этом нет необходимости. Ты, похоже, можешь за себя постоять, так что я и не подумаю нападать на тебя.~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8086 /* ~Это, безусловно, была бы драка, которую вы бы проиграли, миледи. Скажите спасибо, что у меня нет желания испытывать вас на прочность. Мне пора идти.~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8087 /* ~Это, безусловно, была бы драка, которую вы бы проиграли, миледи. Скажите спасибо, что у меня нет желания испытывать вас на прочность. Мне пора идти.~ */ GOTO 4
  IF ~~ THEN REPLY #8088 /* ~Пустые слова испуганной девчонки! Я заберу всё, что пожелаю, и тебе лучше не пытаться меня остановить!~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8078 /* ~Те, кто вламывается в чужие дома, обычно имеют только одно полушарие. Лучше бы тебе воспользоваться им и уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8079 /* ~Очевидно, тебе казалось, что ты встретишь здесь какого-нибудь беспомощного забулдыгу, которого легко будет ограбить. Убирайся. Меня тошнит от одного твоего вида.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8080 /* ~Да, ползи обратно в ту дыру, из которой тебя сюда занесло. Надеюсь, ты больше никогда не омрачишь своим присутствием порог моего дома!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8081 /* ~Напускная храбрость и поджатый хвост. Жалкое зрелище. Убирайся из моего дома.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #8082 /* ~Не хотелось бы марать о тебя руки, но если ты посмеешь прикоснуться хотя бы к одной монетке в моих сундуках, стража прибудет сюда так быстро, что ты будешь уже на три плана ближе к глубинам ада, когда поймешь, что твоя жизнь кончена!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  True()
~ THEN BEGIN 6 // from:
  SAY #8083 /* ~Сейчас я не более терпелива, чем в момент твоего предыдущего вторжения. Разворачивайся и уходи, иначе будешь жалеть об этом до конца своей очень короткой жизни!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8089 /* ~Быть может, ты не и размазня, как я подумала сначала, но это ничего не меняет. У меня нет ничего, что могло бы тебя заинтересовать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9065 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
