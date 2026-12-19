// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMTHIEF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMTHIEF~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21341 /* ~Good business, my <LADYLORD>. I don't think I've seen you before... perhaps you might be interested in looking at some well-priced goods that have fallen into my hands?~ */
  IF ~~ THEN REPLY #21342 /* ~Are you trying to tell me that these goods are stolen?~ */ GOTO 1
  IF ~~ THEN REPLY #21343 /* ~Sure, let me see what you have.~ */ GOTO 2
  IF ~~ THEN REPLY #21344 /* ~No, I'm not interested in anything.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0
  SAY #21345 /* ~I don't think of them as stolen, my <PRO_LADYLORD>. Merely "previously owned." And, truly, the ease with which I acquired them could truly be called akin to merely "falling" into my hands.~ */
  IF ~~ THEN REPLY #21346 /* ~Well, I'll have no qualms about it. Let me see what you have to offer.~ */ GOTO 2
  IF ~~ THEN REPLY #21347 /* ~Not interested.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 4.1
  SAY #21348 /* ~A most prudent choice, and one you'll quickly see is worth your while.~ */
  IF ~~ THEN DO ~StartStore("bmthief",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 4.2
  SAY #21349 /* ~That is too bad, my <LADYLORD>. Perhaps you are in need of a few coppers? Or shall I find you some swaddling clothes?~ */
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("KORGAN")~ THEN EXIT
  IF ~IfValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KELDORJ~ 127
  IF ~!IfValidForPartyDialogue("KELDORN")
IfValidForPartyDialogue("YOSHIMO")~ THEN EXTERN ~YOSHJ~ 53
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("YOSHIMO")
IfValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 83
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #21350 /* ~Ah! It is good to see you again, my <LADYLORD>. Might you be interested in perusing some goods that have fallen into my hands?~ */
  IF ~~ THEN REPLY #21351 /* ~You are selling stolen goods?~ */ GOTO 1
  IF ~~ THEN REPLY #21352 /* ~Yes, let me see what you have.~ */ GOTO 2
  IF ~~ THEN REPLY #21353 /* ~No, thanks.~ */ GOTO 3
END
