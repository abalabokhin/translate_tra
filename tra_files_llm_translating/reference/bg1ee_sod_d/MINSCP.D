// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINSCP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINSCP~

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Dynaheir")
~ THEN BEGIN 0 // from:
  SAY #16130 /* ~Мы с Бу и так собирались уходить! За всю свою жизнь, мне еще не доводилось видеть такого поведения! И ты еще утверждаешь, что всегда поступаешь по-геройски? Скатертью дорога!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Dynaheir")
~ THEN BEGIN 1 // from:
  SAY #16131 /* ~Мы с Бу и так собирались уходить! За всю свою жизнь, мне еще не доводилось видеть такого поведения! И ты еще утверждаешь, что всегда поступаешь по-геройски? Скатертью дорога! Пойдем, Динахейр, я не буду чувствовать, что ты в безопасности, пока мы не уйдем отсюда.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Dynaheir")
~ THEN BEGIN 2 // from:
  SAY #16132 /* ~Я очень опечален тем, что ты хочешь, чтобы Минск и Бу ушли. Если тебе когда-нибудь понадобится крепкий клинок, и еще более крепкий человек, владеющий им, обращайся ко мне без стеснения.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Dynaheir")
~ THEN BEGIN 3 // from:
  SAY #16133 /* ~Я очень опечален тем, что ты хочешь, чтобы Минск и Бу ушли. Если тебе когда-нибудь понадобится крепкий клинок, и еще более крепкий человек, владеющий им, обращайся ко мне без стеснения. Пойдем, Динахейр. Что бы ни случилось, со мной ты в безопасности.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",SetDialogue("DYNAHP"))
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Dynaheir")
BeenInParty("Dynaheir")
~ THEN BEGIN 4 // from:
  SAY #16134 /* ~Я знал, что ты вернешься! Примкни к Минску и Бу, и мы снова вместе ринемся сломя голову навстречу приключениям и славе!~ */
  IF ~~ THEN REPLY #16140 /* ~Я не хочу подвергать свою голову такой опасности. Может быть, в другой раз.~ */ GOTO 6
  IF ~  InMyArea("Dynaheir")
~ THEN REPLY #16141 /* ~Без тебя было так скучно. Добро пожаловать обратно.~ */ GOTO 7
  IF ~  !InMyArea("Dynaheir")
~ THEN REPLY #16142 /* ~Без тебя было так скучно. Добро пожаловать обратно.~ */ GOTO 8
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
OR(2)
Dead("Dynaheir")
!BeenInParty("Dynaheir")
~ THEN BEGIN 5 // from:
  SAY #16135 /* ~Я знал, что ты вернешься! Примкни к Минску и Бу, и мы снова вместе ринемся сломя голову навстречу приключениям и славе!~ */
  IF ~~ THEN REPLY #16139 /* ~Я не хочу подвергать свою голову такой опасности. Может быть, в другой раз.~ */ GOTO 6
  IF ~~ THEN REPLY #16142 /* ~Без тебя было так скучно. Добро пожаловать обратно.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #16136 /* ~Как тебе будет угодно, но приключения не будут ждать вечно, разве что ты свяжешь их и усядешься сверху для верности. Минск знает.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~  InParty("Dynaheir")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",SetDialogue("dynahp"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #16137 /* ~Пусть зло трепещет, иначе получит праведным башмаком промеж глаз! Динахейр может не беспокоиться за свою безопасность, пока Минск жив!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Dynaheir",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.2 5.1
  SAY #16138 /* ~Пусть зло трепещет, иначе получит праведным башмаком промеж глаз! Вперед!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END
