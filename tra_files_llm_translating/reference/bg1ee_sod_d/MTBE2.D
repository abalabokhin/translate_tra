// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE2~

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 0 // from:
  SAY #8057 /* ~Из того, что я знаю, тебя могут заинтересовать разве что слухи о заброшенной школе волшебства, к востоку отсюда. Не могу сказать точно, где она находится, но считается, что там должно быть полно магических сокровищ.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27279 /* ~Школа волшебников
Под воздействием очарования мужчина по имени Берден рассказал мне, что к востоку от города находится заброшенная школа волшебников и там можно найти множество сокровищ.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #8046 /* ~Ворюга! Объяснись, что ты здесь делаешь, пока стража не лишила тебя жизни!~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #8052 /* ~Незачем звать стражу, мне просто хотелось увидеть, как выглядит этот прекрасный дом изнутри.~ */ GOTO 6
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #8053 /* ~Незачем звать стражу, мне просто хотелось увидеть, как выглядит этот прекрасный дом изнутри.~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #8054 /* ~Если позовешь стражников, ты не доживешь до их прибытия!~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #8055 /* ~Если позовешь стражников, ты не доживешь до их прибытия!~ */ GOTO 4
  IF ~~ THEN REPLY #8056 /* ~Я никому не желаю зла! Я сейчас же уйду!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #8048 /* ~Ты издеваешься надо мной! Это же видно, что ты прощелыга в овечьей шкуре! Уходи немедленно, или мне придется натравить на тебя стражу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #8049 /* ~Так и быть! Я пойду на это, лишь бы мое заработанное тяжким трудом имущество не попало в руки бандюги, типа тебя! Если убьешь меня, стража всё равно разберется с тобой. Беги, пока еще можешь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.3
  SAY #8050 /* ~Может показаться, что я в невыгодном положении, но знай, если я когда-нибудь увижу тебя снова, я без малейшего колебания позову стражу, и ты будешь долго страдать, не видя солнечного света, и это еще в лучшем случае!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.4
  SAY #8051 /* ~Так-то лучше! Вон из моего дома!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0
  SAY #8047 /* ~Не знаю, дурачишься ты или лжешь, но тебе повезло, что я никак не могу это понять. У тебя есть шанс убраться отсюда, пока я не позвал стражников. И лучше бы тебе хорошенько обдумать свой следующий шаг.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9053 /* ~Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
