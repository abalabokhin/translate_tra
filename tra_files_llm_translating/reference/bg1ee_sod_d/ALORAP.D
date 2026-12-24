// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ALORAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ALORAP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 5 4 3 2 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15421 /* ~Это снова ты! Ох, я знала, что ты объявишься. Мы так хорошо ладили. Отправимся вновь на поиски приключений?~ */
  IF ~~ THEN REPLY #15422 /* ~Извини, но я пока не хочу видеть тебя рядом с собой.~ */ GOTO 2
  IF ~~ THEN REPLY #15445 /* ~Разумеется, малышка. Это будет очень весело. Добро пожаловать обратно.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #15446 /* ~Ох, как здорово, отлично, отлично! Пошли!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 2 // from: 0.0
  SAY #15447 /* ~Я не хочу уходить, но если ты настаиваешь на этом, я просто поброжу где-нибудь здесь, пока ты не одумаешься и не вернешься за мной.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #1 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 3 // from:
  SAY #15423 /* ~Если ты этого хочешь, хорошо, я уйду! *шмыгает носом*~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 4 // from:
  SAY #15424 /* ~Я не хочу уходить, но если ты настаиваешь на этом, я просто поброжу где-нибудь здесь, пока ты не одумаешься и не вернешься за мной.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #3 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16629 /* ~Я всего лишь воровка. Прости, но мне особо нечего рассказать.~ */
  IF ~~ THEN EXIT
END
