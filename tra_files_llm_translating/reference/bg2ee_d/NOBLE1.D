// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBLE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBLE1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #15411 /* ~I can't wait for another fight to begin! I hope this one is particularly bloody!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #15412 /* ~Do you have any bets laid? I've heard that Hendak is particularly good.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #15419 /* ~I say, sit by me. You certainly smell better than that fat pig over there.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #15420 /* ~I hope my wife doesn't find out I'm back here. She actually thinks I've gone hunting, the silly dear.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatLT(LastTalkedToBy,14,42)
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #15427 /* ~I say! Shouldn't you be down there with the gladiators?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 7 6 8 even though they appear after this state */
~CheckStatLT(LastTalkedToBy,14,42)
RandomNum(2,2)
~ THEN BEGIN 5 // from:
  SAY #15428 /* ~Hmph. You're one of the fighters, aren't you? Well, I think I'll place my money on Hendak. He's got a good reputation, at least.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~See("Keldorn")
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,1)
Global("noble1keldorn","AR0406",0)
~ THEN BEGIN 6 // from:
  SAY #15429 /* ~Oh, my! A knight? Are you entering the fights? I'll be sure to bet on you!~ */
  IF ~~ THEN DO ~SetGlobal("noble1keldorn","AR0406",1)~ EXTERN ~KELDORJ~ 56
END

IF WEIGHT #2 /* Triggers after states #: 8 even though they appear after this state */
~See("Valygar")
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
RandomNum(2,2)
Global("noble1valygar","AR0406",0)~ THEN BEGIN 7 // from:
  SAY #15433 /* ~Hoy there! Are you going to enter the fights? I hear they can get exceptionally barbaric!~ */
  IF ~~ THEN DO ~SetGlobal("noble1valygar","AR0406",1)~ EXTERN ~VALYGARJ~ 2
END

IF WEIGHT #0 ~Global("FightSequence","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #16761 /* ~Shhh! I can't hear what's happening!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #17363 /* ~Run! Run! The slaves have escaped!~ [NOBLE101] */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~NOBLE2~ 9
END
