// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SKIEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SKIEP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Eldoth")
~ THEN BEGIN 0 // from:
  SAY #16147 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #1 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Eldoth")
~ THEN BEGIN 1 // from:
  SAY #16148 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда? Элдот, ты ведь останешься со мной? Пожалуйста?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Eldoth",ChangeAIScript("",DEFAULT))
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",SetDialogue("EldotP"))
~ EXIT
END

IF WEIGHT #2 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Eldoth")
~ THEN BEGIN 2 // from:
  SAY #16149 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF WEIGHT #3 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Eldoth")
~ THEN BEGIN 3 // from:
  SAY #16150 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать. В любом случае, с Элдотом гораздо лучше, чем с тобой.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Eldoth",ChangeAIScript("",DEFAULT))
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",SetDialogue("EldotP"))
EscapeArea()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Eldoth")
~ THEN BEGIN 4 // from:
  SAY #16151 /* ~Слава богам, ты снова здесь! Сейчас слишком опасно путешествовать по отдельности. Прошу, мы можем опять объединиться?~ */
  IF ~~ THEN REPLY #16156 /* ~Сейчас я не нуждаюсь в тебе. Может быть, позже.~ */ GOTO 6
  IF ~~ THEN REPLY #16158 /* ~Непременно. Мне нужны лишние руки.~ */ GOTO 7
END

IF WEIGHT #6 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Eldoth")
~ THEN BEGIN 5 // from:
  SAY #16152 /* ~Слава богам, ты снова здесь! Сейчас слишком опасно путешествовать по отдельности. Прошу, мы можем опять объединиться?~ */
  IF ~~ THEN REPLY #16157 /* ~Сейчас я не нуждаюсь в тебе. Может быть, позже.~ */ GOTO 6
  IF ~~ THEN REPLY #16159 /* ~Непременно. Мне нужны лишние руки.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #16153 /* ~Если... если ты этого хочешь. Тогда, может, я просто... подожду тебя здесь?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",SetDialogue("EldotP"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #16154 /* ~Спасибо тебе огромное! Мне было так страшно! Это совсем не похоже на жизнь в городе.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Eldoth",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #16155 /* ~Спасибо тебе огромное! Мне было так страшно! Это совсем не похоже на жизнь в городе.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #4 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #16766 /* ~Мой отец не позволял мне много гулять. Не думаю, что я знаю что-либо полезное для тебя.~ */
  IF ~~ THEN EXIT
END
