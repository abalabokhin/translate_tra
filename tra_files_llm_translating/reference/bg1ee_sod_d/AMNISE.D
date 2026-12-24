// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNISE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNISE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7281 /* ~Мы представляем Совет Шестерых. Ты обвиняешься в воровстве, так что сдавайся на милость правосудия.~ */
  IF ~  PartyGoldGT(99)
~ THEN REPLY #7400 /* ~Могу поспорить, ты изменишь мнение, если почувствуешь в своей ладони вот эти 100 золотых.~ */ GOTO 1
  IF ~  PartyGoldGT(199)
~ THEN REPLY #7401 /* ~Я очень сожалею о своих действиях и хочу загладить вину, предложив тебе 200 золотых.~ */ GOTO 2
  IF ~~ THEN REPLY #7402 /* ~УМРИ-И-И! ПОДЛЕЦ!~ */ DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7280 /* ~Взятка! Это высшее оскорбление. Защищайся!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7399 /* ~200 золотых? Ладно, можешь идти.~ */
  IF ~~ THEN DO ~TakePartyGold(200)
ActionOverride("AMNISE2",EscapeArea())
ActionOverride("AMNISE3",EscapeArea())
ActionOverride("AMNISE4",EscapeArea())
ActionOverride("AMNISE5",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7403 /* ~Я солдат срочной службы, так что меня не посвящают в какие-то секреты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8911 /* ~Зря ты нападаешь на меня! Ты поплатишься за это жизнью!~ */
  IF ~~ THEN EXIT
END
