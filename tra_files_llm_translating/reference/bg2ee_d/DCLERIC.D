// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DCLERIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCLERIC~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #22486 /* ~YOU! Bow, worm, and pray that Cyric allows you to become one of his holy worshippers! Cast aside whatever false god you pray to and embrace the Prince of Lies in all his majesty!~ */
  IF ~~ THEN REPLY #22487 /* ~I'll not convert to Cyric's worship... or do anything else you ask.~ */ GOTO 1
  IF ~GlobalGT("BeholderPlot","GLOBAL",0)
~ THEN REPLY #22488 /* ~I won't have to pluck out my eyes, will I?~ */ GOTO 2
  IF ~~ THEN REPLY #22490 /* ~Very well... I will become one of Cyric's servants!~ */ GOTO 3
  IF ~~ THEN REPLY #22491 /* ~What if I am already one of the faithful? You preach to the choir, my dark friend.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22492 /* ~Then suffer cruelly as one of Cyric's chosen victims! RAAAAARRRGH!~ */
  IF ~!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("HAERDALIS")~ THEN DO ~Enemy()~ EXIT
  IF ~IsValidForPartyDialogue("KELDORN")~ THEN DO ~Enemy()
~ EXTERN ~KELDORJ~ 134
  IF ~!IsValidForPartyDialogue("KELDORN")
IsValidForPartyDialogue("HAERDALIS")~ THEN DO ~Enemy()
~ EXTERN ~HAERDAJ~ 77
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22493 /* ~You mock the Prince of Lies?! RAAAARRRGH!~ */
  IF ~!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")~ THEN DO ~Enemy()~ EXIT
  IF ~IsValidForPartyDialogue("MINSC")~ THEN DO ~Enemy()
~ EXTERN ~MINSCJ~ 112
  IF ~!IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("CERND")~ THEN DO ~Enemy()
~ EXTERN ~CERNDJ~ 94
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #22494 /* ~A most divine providence! Prepare to greet our master as his holy sacrifice! RAAAAARRRGH!~ */
  IF ~!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("EDWIN")~ THEN DO ~Enemy()~ EXIT
  IF ~IsValidForPartyDialogue("ANOMEN")~ THEN DO ~Enemy()
~ EXTERN ~ANOMENJ~ 204
  IF ~!IsValidForPartyDialogue("ANOMEN")
IsValidForPartyDialogue("EDWIN")~ THEN DO ~Enemy()
~ EXTERN ~EDWINJ~ 60
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #22495 /* ~Oh? Well, all right then.~ */
  IF ~!IsValidForPartyDialogue("AERIE")
!IsValidForPartyDialogue("MAZZY")
~ THEN DO ~EscapeArea()~ EXIT
  IF ~IsValidForPartyDialogue("AERIE")
~ THEN DO ~EscapeArea()
~ EXTERN ~AERIEJ~ 77
  IF ~!IsValidForPartyDialogue("AERIE")
IsValidForPartyDialogue("MAZZY")~ THEN DO ~EscapeArea()
~ EXTERN ~MAZZYJ~ 142
END
