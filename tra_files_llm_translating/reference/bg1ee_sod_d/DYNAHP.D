// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DYNAHP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DYNAHP~

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Minsc")
~ THEN BEGIN 0 // from:
  SAY #16113 /* ~Если я больше тебе не нужна, так и быть. Я не собираюсь навязывать свое общество.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Minsc")
~ THEN BEGIN 1 // from:
  SAY #16114 /* ~Если я больше тебе не нужна, так и быть. Я не собираюсь навязывать свое общество. Пойдем, Минск. Дальше мы продолжим сами.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",SetDialogue("MINSCP"))
ActionOverride("Minsc",EscapeArea())
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Minsc")
~ THEN BEGIN 2 // from:
  SAY #16115 /* ~Ты обладаешь достойными лидерскими качествами. Я буду с нетерпением ждать того момента, когда ты снова сможешь назвать меня своей соратницей.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Minsc")
~ THEN BEGIN 3 // from:
  SAY #16116 /* ~Ты обладаешь достойными лидерскими качествами. Я буду с нетерпением ждать того момента, когда ты снова сможешь назвать меня своей соратницей. Пойдем, Минск.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",SetDialogue("MINSCP"))
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Minsc")
~ THEN BEGIN 4 // from:
  SAY #16117 /* ~Я надеялась увидеть тебя снова. Может, объединимся вновь?~ */
  IF ~~ THEN REPLY #16122 /* ~Сейчас я не нуждаюсь в твоей помощи.~ */ GOTO 6
  IF ~  InMyArea("Minsc")
BeenInParty("Minsc")
~ THEN REPLY #16124 /* ~Я высоко ценю твой опыт. Будешь путешествовать со мной?~ */ GOTO 8
  IF ~  OR(2)
!InMyArea("Minsc")
!BeenInParty("Minsc")
~ THEN REPLY #16124 /* ~Я высоко ценю твой опыт. Будешь путешествовать со мной?~ */ GOTO 7
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Minsc")
~ THEN BEGIN 5 // from:
  SAY #16118 /* ~Я надеялась увидеть тебя снова. Может, объединимся вновь?~ */
  IF ~~ THEN REPLY #16123 /* ~Сейчас я не нуждаюсь в твоей помощи.~ */ GOTO 6
  IF ~~ THEN REPLY #16125 /* ~Я высоко ценю твой опыт. Будешь путешествовать со мной?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #16119 /* ~У меня нет слов, чтобы выразить свое разочарование. Тогда, быть может, в другой раз.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~  InParty("Minsc")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",SetDialogue("MinscP"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2 5.1
  SAY #16120 /* ~Это мудрое и выгодное решение, как для тебя, так и для меня.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1
  SAY #16121 /* ~Это мудрое и выгодное решение, как для тебя, так и для меня. Мой охранник, Минск, также будет тебе ценным спутником.~ */
  IF ~~ THEN DO ~ActionOverride("Minsc",JoinParty())
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END
