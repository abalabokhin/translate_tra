// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KHALIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KHALIP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Jaheira")
~ THEN BEGIN 0 // from:
  SAY #16080 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Jaheira")
~ THEN BEGIN 1 // from:
  SAY #16081 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор. Пойдем, Джахейра, нам пора уходить.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Jaheira",ChangeAIScript("",DEFAULT))
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",SetDialogue("JAHEIP"))
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Jaheira")
~ THEN BEGIN 2 // from:
  SAY #16082 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, все будет в порядке... хотя на данный момент это кажется весьма сомнительным.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Jaheira")
~ THEN BEGIN 3 // from:
  SAY #16083 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, все будет в порядке... хотя на данный момент это кажется весьма сомнительным. Пойдем, д-дорогая Джахейра. Оставим <PRO_HISHER>, пусть идет своим путем.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Jaheira",ChangeAIScript("",DEFAULT))
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Jaheira")
~ THEN BEGIN 4 // from:
  SAY #16084 /* ~П-похоже, нашим путям суждено было п-пересечься снова. Возможно, нам с-следует объединить усилия и продолжить, как х-хотелось бы Гориону.~ */
  IF ~~ THEN REPLY #16089 /* ~Я предпочитаю оставить прошлое позади, это относится и к Гориону тоже. Быть может, мы еще встретимся, но это произойдет только на моих условиях.~ */ GOTO 6
  IF ~~ THEN REPLY #16091 /* ~Мне более чем приятно снова иметь в своей компании такого друга, как ты.~ */ GOTO 7
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Jaheira")
~ THEN BEGIN 5 // from:
  SAY #16085 /* ~П-похоже, нашим путям суждено было п-пересечься снова. Возможно, нам с-следует объединить усилия и продолжить, как х-хотелось бы Гориону.~ */
  IF ~~ THEN REPLY #16090 /* ~Я предпочитаю оставить прошлое позади, это относится и к Гориону тоже. Быть может, мы еще встретимся, но это произойдет только на моих условиях.~ */ GOTO 6
  IF ~~ THEN REPLY #16092 /* ~Мне более чем приятно снова иметь в своей компании таких друзей, как вы.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #16086 /* ~Это п-п-печально, но я не с-стану терять в тебя веру, пока этого не сделаешь ты.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Jaheira",ChangeAIScript("",DEFAULT))
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",SetDialogue("JaheiP"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #16087 /* ~П-превосходно! Пусть всё будет так, будто мы никогда и не расставались.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #16088 /* ~П-превосходно! Пусть всё будет так, будто мы никогда и не расставались.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Jaheira",JoinParty())
JoinParty()
~ EXIT
END
