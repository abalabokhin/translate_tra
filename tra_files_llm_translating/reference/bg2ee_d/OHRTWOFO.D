// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTWOFO.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTWOFO~

IF ~  InParty("RASAAD")
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #79659 /* ~Battle Master! Four strike forces under the Dark Moon's banner approach the temple!~ [OH79659] */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 47
END

IF ~~ THEN BEGIN 1 // from:
  SAY #79661 /* ~The sentries say at least a dozen men each.~ [OH79661] */
  IF ~~ THEN REPLY #79662 /* ~The Twofold Trust has barely been founded, and already it faces its doom.~ */ EXTERN ~RASAADJ~ 572
  IF ~~ THEN REPLY #79663 /* ~This sounds like a good time to get the hell out of here.~ */ GOTO 2
  IF ~~ THEN REPLY #79664 /* ~Unless I severely underestimate the Trust's numbers, you're looking in the face of a massacre, O Master of Combat.~ */ EXTERN ~RASAADJ~ 571
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #79665 /* ~Only if you fancy going through an army of the Dark Moon.~ [OH79665] */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 48
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 341
END

IF ~  !InParty("RASAAD")
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #79718 /* ~Battle Master! Four strike forces under the Dark Moon's banner approach the temple!~ [OH79718] */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 53
END

IF ~~ THEN BEGIN 4 // from:
  SAY #79720 /* ~The sentries say at least a dozen men each.~ [OH79720] */
  IF ~~ THEN REPLY #79721 /* ~The Twofold Trust has barely been founded, and already it faces its doom.~ */ EXTERN ~OHRMOCOM~ 56
  IF ~~ THEN REPLY #79722 /* ~This sounds like a good time to get the hell out of here.~ */ DO ~AddJournalEntry(85063,INFO)
AddJournalEntry(85068,QUEST)
~ EXTERN ~OHRMOCOM~ 51
  IF ~~ THEN REPLY #79723 /* ~Unless I severely underestimate the Trust's numbers, you're looking in the face of a massacre.~ */ EXTERN ~OHRMOCOM~ 54
END
