// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLUMM1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLUMM1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #13755 /* ~ 'Tis a sad thing that Guardian Herolde has gone missin'. I heard tha' all they found was 'is helmet. It doesn't seem like a priest of Helm would just wander off, does it? ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #14478 /* ~I'd be goin' to the Copper Coronet to find some gold work, rather than th' bloody bronze I be stuck wi' now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #13922 /* ~Magic is a terrible, frightenin' thing, it is. I certainly hope ye are no' into such a thing.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #13943 /* ~I hears that another guild has started to compete wi' the Shadow Thieves. It looks good on 'em, if you asks me.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 even though they appear after this state */
~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #13899 /* ~All thi' sun has made things a bit peppery, hasn't it?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Nalia")
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)
Global("slumm1nalia","AR0400",0)
~ THEN BEGIN 5 // from:
  SAY #13919 /* ~Me sister was nearly run o'er by one of 'em bloody Argrims. Just 'cause they're one of th' Families, they don't rule th' world!~ */
  IF ~~ THEN DO ~SetGlobal("slumm1nalia","AR0400",1)~ EXTERN ~NALIAJ~ 115
END

IF WEIGHT #6 ~RandomNum(6,6)~ THEN BEGIN 6 // from:
  SAY #16910 /* ~Have ye seen th' sphere in the north end o' the slums?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #37238 /* ~Me drinkin' buddies often talk about a magical sword hidden beneath the Copper Coronet.~ */
  IF ~~ THEN EXIT
END
