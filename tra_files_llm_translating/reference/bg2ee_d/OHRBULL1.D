// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBULL1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBULL1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #80811 /* ~You shouldn't be here, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXTERN ~OHRBULL2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80816 /* ~First you fail the tests, then you give us lip. You've some nerve, <PRO_GIRLBOY>.~ */
  IF ~~ THEN REPLY #80817 /* ~My despondence over failing the Twofold made me speak out of turn. My humblest apologies.~ */ EXTERN ~OHRBULL2~ 1
  IF ~~ THEN REPLY #80818 /* ~I've also got some feet, which I'll be using right now.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80819 /* ~I've given you some lip. Now I'll take some teeth.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #80819 /* ~I've given you some lip. Now I'll take some teeth.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #80820 /* ~What—? Guards! GUARDS! Kill <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~ActionOverride("OHRBULL2",Enemy())
Enemy()
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #80821 /* ~You'll take more than that, I promise you.~ */
  IF ~~ THEN DO ~ActionOverride("OHRBULL2",Enemy())
Enemy()
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #80822 /* ~That's where you're wrong.~ */
  IF ~~ THEN DO ~ActionOverride("OHRBULL2",Enemy())
Enemy()
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 6.0
  SAY #80824 /* ~Return when you've something of use to offer the goddess.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #80825 /* ~Don't apologize to me, you pathetic wretch. Don't even talk to me. Go, get out of here!~ */
  IF ~~ THEN GOTO 5
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 407
END
