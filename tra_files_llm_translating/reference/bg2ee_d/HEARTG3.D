// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEARTG3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEARTG3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~ReputationGT(LastTalkedToBy,6)
ReputationLT(LastTalkedToBy,15)
~ THEN BEGIN 0 // from:
  SAY #25402 /* ~I am Sir Zarath, Guardian of Tyr. This is the path: Reveal the truth, punish the guilty, right the wrong.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~ReputationGT(LastTalkedToBy,15)
~ THEN BEGIN 1 // from:
  SAY #25414 /* ~I am Sir Zarath, Guardian of Tyr. Justice always, friend.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~ReputationLT(LastTalkedToBy,7)
~ THEN BEGIN 2 // from:
  SAY #25502 /* ~I am Sir Zarath, Guardian of Tyr. Beware, <PRO_BROTHERSISTER> of foul chaos. You shall taste punishment for your deeds.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~False()~ THEN BEGIN 3 // from:
  SAY #36788 /* ~Tyr does live in your actions. Go to the prelate, that your peers might honor you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("PaladinOrder","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 4 // from:
  SAY #36789 /* ~You are welcome within our fold. I am sure you will serve the cause of justice as best you are capable.~ */
  IF ~~ THEN EXIT
END
