// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KHALIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KHALIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 3 2 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 0 // from:
  SAY #16683 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("KhaliP")
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 3 2 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16684 /* ~Оч-ч-чень хорошо. Хотя я сомневаюсь, что Г-горион одобрил бы мой уход, но я не могу навязывать тебе свое общество. Это твой выбор. Пойдем, Джахейра, нам пора уходить.~ */
  IF ~~ THEN DO ~ActionOverride("Jaheira",ChangeAIScript("",DEFAULT))
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",SetDialogue("JaheiP"))
LeaveParty()
SetDialogue("KhaliP")
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
!InParty("Jaheira")
~ THEN BEGIN 2 // from:
  SAY #16685 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, всё будет в порядке... хотя на данный момент это кажется весьма сомнительным.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
InParty("Jaheira")
~ THEN BEGIN 3 // from:
  SAY #16686 /* ~Н-не могу сказать, что мне было п-приятно проведенное вместе с тобой время, но ради Гориона я не буду возражать против твоих действий. Если в тебе есть хоть что-то от него, то, в конце концов, всё будет в порядке... хотя на данный момент это кажется весьма сомнительным. Пойдем, д-дорогая Джахейра. Оставим <PRO_HISHER>, пусть идет своим путем.~ */
  IF ~~ THEN DO ~ActionOverride("Jaheira",ChangeAIScript("",DEFAULT))
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Khalid","GLOBAL")
Global("OffToNashkell","GLOBAL",0)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #17214 /* ~П-п-прошу прощения, но было бы неплохо в ближайшее время отправиться в Нашкель. Ты в-ведь не возражаешь?~ */
  IF ~~ THEN DO ~SetGlobalTimer("Khalid","GLOBAL",EIGHT_DAYS)
SetGlobal("OffToNashkell","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Khalid","GLOBAL")
Global("OffToNashkell","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17215 /* ~Я останусь с тобой из уважения к Гориону, н-но в ближайшее время нам действительно нужно попасть в Нашкель.~ */
  IF ~~ THEN DO ~SetGlobal("OffToNashkell","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #28169 /* ~Ч-что? Что я такого сделал?~ [NEE2A] */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28980 /* ~Добро пожаловать, дружище-калишит. Быть может, вместе мы добьемся больших успехов в этих мрачных землях.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28981 /* ~Как бы опасно это ни звучало, я не могу позволить своему товарищу-калишиту идти туда одному. Мы должны помочь ему, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 15
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30375 /* ~К-к-как ты с-смеешь намекать?..~ */
  IF ~~ THEN EXTERN ~DORNJ~ 181
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30522 /* ~Но я... Я ничего не говорил ни п-про Д-Дорна, ни...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 232
END

IF ~~ THEN BEGIN 11 // from:
  SAY #32844 /* ~К-куда Джахейра, т-туда и... я.~ */
  IF ~~ THEN REPLY #32845 /* ~Значит, так тому и быть.~ */ DO ~EndCutSceneMode()
ActionOverride("Aldeth",MoveToPoint([2428.1899]))
ActionOverride("Aldeth",Face(SE))
ActionOverride("Seniyad",Enemy())
ActionOverride("Seniyad",Shout(1))
ActionOverride("Jaheira",LeaveParty())
LeaveParty()
ActionOverride("Jaheira",EscapeArea())
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #32827 /* ~Должен же быть способ разрешить это без кровопролития.~ */ EXTERN ~SENIYA~ 10
  IF ~~ THEN REPLY #32828 /* ~Твоя взяла. Алдет, мои руки связаны.~ */ EXTERN ~ALDETH~ 6
END
