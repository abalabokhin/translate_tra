// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARGRIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARGRIM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #29702 /* ~My family is one of the wealthiest in Athkatla... we have interests in the gold mines up north and the shipwrights here in the city. So I will thank you not to stand too close.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #29703 /* ~I don't suppose you're from one of the mercantile companies, are you? No... I didn't think so.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #29704 /* ~If you ever travel to Riatavin or Trademeet, my friend, beware of the Copriths. That family will be the ruin of Amn, I swear by Helm's beard!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 even though they appear after this state */
~CheckStatGT(LastTalkedToBy,13,42)
RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #29705 /* ~I'm having a difficulty with the workers at one of our gold mines, and I'm not leaving until I speak to a councilor about it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~CheckStatLT(LastTalkedToBy,14,42)
~ THEN BEGIN 4 // from:
  SAY #29706 /* ~Begone, peasant! I am the lord of one of Amn's great families, and I'll not have your rude stench assaulting my nostrils!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Cernd")
InParty("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
RandomNum(2,1)
Global("argrimcernd","LOCALS",0)~ THEN BEGIN 5 // from:
  SAY #29707 /* ~*sniff* I didn't realize they let wilderness erudites in here without hosing them down first.~ */
  IF ~~ THEN DO ~SetGlobal("argrimcernd","LOCALS",1)~ EXTERN ~CERNDJ~ 81
END

IF WEIGHT #1 ~See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("argrimaerie","LOCALS",0)~ THEN BEGIN 6 // from:
  SAY #29709 /* ~Hmm... hmm. Yes, you'll do. You... the pretty elf there. I need a new mistress, and I think you'll do nicely.~ */
  IF ~~ THEN DO ~SetGlobal("argrimaerie","LOCALS",1)~ EXTERN ~AERIEJ~ 34
END
