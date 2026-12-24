// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONTAJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONTAJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 3 2 6 5 even though they appear after this state */
~  False()
~ THEN BEGIN 0 // from:
  SAY #16699 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("MontaP")
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 3 2 6 5 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16700 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы. Пойдем, волшебник, ведь мы с тобой неразлучны до самой твоей смерти.~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",ChangeAIScript("",DEFAULT))
ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",SetDialogue("XzarP"))
LeaveParty()
SetDialogue("MontaP")
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~  HappinessLT(Myself,-290)
!InParty("Xzar")
~ THEN BEGIN 2 // from:
  SAY #16701 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~  HappinessLT(Myself,-290)
InParty("Xzar")
~ THEN BEGIN 3 // from:
  SAY #16702 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом. Пойдем, волшебник! Я не собираюсь оставлять тебя здесь и тем самым пропустить момент твоей неминуемой смерти!~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",ChangeAIScript("",DEFAULT))
ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16712 /* ~Ну вот, из-за тебя он завелся! Этот долбаный маг теперь будет трещать часами! Уходи! Я не вынесу вас обоих!~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Montaron","GLOBAL")
Global("FindNashkell","GLOBAL",0)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17206 /* ~Ты тратишь время впустую, тем самым испытывая мое терпение! Мы должны идти в Нашкель!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Montaron","GLOBAL",NINE_DAYS)
SetGlobal("FindNashkell","Global",1)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Montaron","GLOBAL")
Global("FindNashkell","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #17207 /* ~Мне нужно в Нашкель. Если ты не идешь туда, здесь мы расстаемся! Спи вполглаза, если ты вообще решишься заснуть!~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30409 /* ~Назови меня предателем, и я поставлю тебя на место!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 107
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30556 /* ~Мой язык далеко не такой острый, как этот клинок...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 158
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30409 /* ~Назови меня предателем, и я поставлю тебя на место!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 198
END

IF WEIGHT #6 ~  False()
~ THEN BEGIN 10 // from:
  SAY #30556 /* ~Мой язык далеко не такой острый, как этот клинок...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 249
END
