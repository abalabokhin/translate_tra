// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BRANWP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BRANWP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 4 3 even though they appear after this state */
~  !InParty(Myself)
Global("KickedOut","LOCALS",1)
!HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 0 // from:
  SAY #15448 /* ~Слава Темпусу, ты снова здесь! Должны ли мы вновь объединиться и сражаться вместе, как подобает всем великим воинам? Скажи, что это так!~ */
  IF ~~ THEN REPLY #15449 /* ~Отличная идея. Мне просто не обойтись без твоего воинственного духа.~ */ GOTO 1
  IF ~~ THEN REPLY #15450 /* ~Сожалею, но пока ты мне не нужна.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15451 /* ~Воистину славный день! Я рада вновь оказаться рядом с тобой!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #15452 /* ~Мы сражались достойно и храбро. Если Темпусу будет угодно, быть может, когда-нибудь я снова буду драться на твоей стороне.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 3 // from:
  SAY #15425 /* ~Ты не благороднее, чем отродья Локи, с которыми я рассталась.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
LeaveParty()
~ EXIT
END

IF WEIGHT #1 ~  !InParty(Myself)
Global("KickedOut","LOCALS",0)
!HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 4 // from:
  SAY #15426 /* ~Мы сражались достойно и храбро. Если Темпусу будет угодно, быть может, когда-нибудь я снова буду драться на твоей стороне.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
~ EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16631 /* ~Мне особо нечего тебе рассказать, кроме того, что я была глупой женщиной и присоединилась к этим отродьям Локи, Железному Трону. За неподчинение своему командиру меня в наказание заперли на много недель в тюремной камере.~ */
  IF ~~ THEN EXIT
END
