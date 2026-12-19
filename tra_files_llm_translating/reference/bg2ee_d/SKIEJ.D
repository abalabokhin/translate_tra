// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SKIEJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SKIEJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~!InParty("Eldoth")
~ THEN BEGIN 0 // from:
  SAY #16767 /* ~This is a strange place for a young boy to be in, isn't it?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("SkieP")
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~InParty("Eldoth")
~ THEN BEGIN 1 // from:
  SAY #16768 /* ~I'll not speak to brats. Begone.~ */
  IF ~~ THEN DO ~ActionOverride("Eldoth",ChangeAIScript("",DEFAULT))
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",SetDialog("EldotP"))
LeaveParty()
SetDialog("SkieP")
~ EXIT
END

IF WEIGHT #0 ~HappinessLT(Myself,0)
!InParty("Eldoth")
~ THEN BEGIN 2 // from:
  SAY #16769 /* ~Excuse me, I must be going.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~HappinessLT(Myself,0)
InParty("Eldoth")
~ THEN BEGIN 3 // from:
  SAY #16770 /* ~Oh, um, of c-course. Bye.~ */
  IF ~~ THEN DO ~ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
