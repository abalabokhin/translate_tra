// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YESLIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YESLIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #15458 /* ~Hmmm, are you going to be fighting, Rashemaar? You certainly seem barbaric enough.~ */
  IF ~~ THEN REPLY #15459 /* ~I am.~ */ DO ~~ GOTO 1
  IF ~~ THEN REPLY #15460 /* ~That's not my problem. Begone.~ */ DO ~~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15461 /* ~I am not impressed by fighting slaves. But I would CRUSH any true opponent who dared to face me!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #15462 /* ~What is going on here? Who is Kalah?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #0 ~false()~ THEN BEGIN 3 // from:
  SAY #15427 /* ~I say! Shouldn't you be down there with the gladiators?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #1 ~false()~ THEN BEGIN 4 // from:
  SAY #15428 /* ~Hmph. You're one of the fighters, aren't you? Well, I think I'll place my money on Hendak. He's got a good reputation, at least.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16694 /* ~A pitiful story. I would still prefer to spend the night here, however. Here is my 50 gold pieces.~ */
  IF ~~ THEN DO ~~ EXIT
END
