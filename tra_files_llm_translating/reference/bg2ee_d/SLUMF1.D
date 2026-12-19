// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLUMF1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLUMF1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~RandomNum(7,1)~ THEN BEGIN 0 // from:
  SAY #14428 /* ~Me husband tells me all the priests have up an' vanished. He's drunk, says I. I seen a priest just this mornin'.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~RandomNum(7,2)~ THEN BEGIN 1 // from:
  SAY #14545 /* ~I hears another guild has been workin' over the Shadow Thieves. Causin' trouble is all, more like.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~RandomNum(7,3)~ THEN BEGIN 2 // from:
  SAY #14432 /* ~Me bloomers isn't showing, is they?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 even though they appear after this state */
~RandomNum(7,4)~ THEN BEGIN 3 // from:
  SAY #14435 /* ~The Copper Coronet isn't such a bad place, really. I knows several girls that works there.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~RandomNum(7,5)~ THEN BEGIN 4 // from:
  SAY #14445 /* ~I be wonderin' why the garrison don't do anythin' about the circus there. Are they waitin' for the beasties to bleedin' escape?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("slumf1aerie","AR0400",0)
~ THEN BEGIN 5 // from:
  SAY #14548 /* ~Aye now, you're a pretty one, aren't ye? I knows a fella who'd pay plenty good for some sweet time with a girl like ye.~ */
  IF ~~ THEN DO ~SetGlobal("slumf1aerie","AR0400",1)~ EXTERN ~AERIEJ~ 13
END

IF WEIGHT #1 ~See("Yoshimo")
InParty("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
RandomNum(2,1)
Global("slumf1yoshimo","AR0400",0)
~ THEN BEGIN 6 // from:
  SAY #14551 /* ~Hello, aye? I thinks I'm knowing you, aren't I?~ */
  IF ~~ THEN DO ~SetGlobal("slumf1yoshimo","AR0400",1)~ EXTERN ~YOSHJ~ 2
END

IF WEIGHT #7 ~RandomNum(7,6)~ THEN BEGIN 7 // from:
  SAY #16908 /* ~Have ye seen th' bleedin' ball? 'Tis huge!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~RandomNum(7,7)~ THEN BEGIN 8 // from:
  SAY #16909 /* ~That huge round thing appeared in the northwest part o' the slums a few weeks ago. I wonder what th' guards is going to do about it?~ */
  IF ~~ THEN EXIT
END
