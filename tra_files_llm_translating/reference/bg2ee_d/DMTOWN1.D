// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DMTOWN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMTOWN1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #22380 /* ~You should beware... this part of town belongs to the Bloodscalp, the leader of the Shadow Thieves!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #22381 /* ~There be a nobleman that's been down by the docks for some time... Truly, 'tis a wonder that he has not been robbed yet!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #22382 /* ~A noble by the name of Xzar has been down by the docks looking for someone to hire. I wonder what he wants?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #22383 /* ~I been robbed twice in the last week, here. And not a guard to be found anywhere. And still they demand I pays me taxes!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Nalia")
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)
Global("dmtown1nalia","AR0500",0)
~ THEN BEGIN 4 // from:
  SAY #22384 /* ~I haven't a penny left, for sure. The thieves have taken it all.~ */
  IF ~~ THEN DO ~SetGlobal("dmtown1nalia","AR0500",1)~ EXTERN ~NALIAJ~ 117
END

IF WEIGHT #1 ~See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("dmtown1aerie","AR0500",0)
~ THEN BEGIN 5 // from:
  SAY #22386 /* ~By Helm... I mean no offense, miss, but might I say that ye're the prettiest sight I've seen in a long time.~ */
  IF ~~ THEN DO ~SetGlobal("dmtown1aerie","AR0500",1)~ EXTERN ~AERIEJ~ 21
END
