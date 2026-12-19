// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BIMOEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BIMOEN2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_imoen","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #98764 /* ~What was it like for you, Rasaad? Growing up in the Sun Soul order?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_imoen","GLOBAL",1)
~ EXTERN ~BRASAAD~ 29
END

IF ~~ THEN BEGIN 1 // from:
  SAY #98766 /* ~It must have been something. <CHARNAME> and I were raised in Candlekeep. A nice place to visit, but you wouldn't want to be raised there.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 30
END

IF ~~ THEN BEGIN 2 // from:
  SAY #98768 /* ~I guess so. I just wish he'd raised us somewhere else. Somewhere more interesting. Somewhere like Calimport.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 31
END

IF ~~ THEN BEGIN 3 // from:
  SAY #98773 /* ~That's just what the people on the other side of the fence want you to believe. They want to hog all the nice grass for themselves.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #98774 /* ~Only because you were there. We made our own fun.~ */
  IF ~~ THEN REPLY #98775 /* ~We did at that.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #98792 /* ~Oh, <CHARNAME>. NO.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 467
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~BKORGAN~ 134
END

IF WEIGHT #2 /* Triggers after states #: 19 even though they appear after this state */
~  IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
GlobalGT("chapter","GLOBAL",5)
Global("OHD_imoen","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #99636 /* ~<CHARNAME>, can I talk to you a moment?~ */
  IF ~~ THEN REPLY #99637 /* ~Of course, Imoen.~ */ DO ~SetGlobal("OHD_imoen","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #99638 /* ~If you think you can limit yourself to one moment, sure.~ */ DO ~SetGlobal("OHD_imoen","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #99639 /* ~Only if I don't have to listen.~ */ DO ~SetGlobal("OHD_imoen","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #99640 /* ~Okay, I can see you're in a mood. I'll try later.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #99641 /* ~Oh! I've been impaled on your rapier wit. Seriously, though.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.0 8.0
  SAY #99642 /* ~Why are you hanging around with that half-orc? He's bad news.~ */
  IF ~~ THEN REPLY #99643 /* ~He's also a powerful ally.~ */ GOTO 10
  IF ~~ THEN REPLY #99644 /* ~He has his uses.~ */ GOTO 17
  IF ~~ THEN REPLY #99645 /* ~I know. He's glorious, isn't he?~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #99646 /* ~A powerful ally who kills more people than he talks to.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.0
  SAY #99647 /* ~No! He's cruel, and violent, and frightening and just, just—~ */
  IF ~~ THEN EXTERN ~BDORN~ 40
END

IF ~~ THEN BEGIN 12 // from:
  SAY #99649 /* ~Just wrong.~ */
  IF ~~ THEN EXTERN ~BDORN~ 41
END

IF ~~ THEN BEGIN 13 // from:
  SAY #99651 /* ~Someone with eyes and a heart.~ */
  IF ~~ THEN EXTERN ~BDORN~ 42
END

IF ~~ THEN BEGIN 14 // from:
  SAY #99653 /* ~Says the guy who's got every bounty hunter from Waterdeep to Baldur's Gate after him.~ */
  IF ~~ THEN EXTERN ~BDORN~ 43
END

IF ~~ THEN BEGIN 15 // from:
  SAY #99655 /* ~Grateful? How do you figure that?~ */
  IF ~~ THEN EXTERN ~BDORN~ 44
END

IF ~~ THEN BEGIN 16 // from:
  SAY #99659 /* ~Bad news, <CHARNAME>. The worst.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 9.1
  SAY #99660 /* ~Fire has its uses, but hold it too close and sooner or later you're gonna get burned.~ */
  IF ~~ THEN EXTERN ~BDORN~ 47
END

IF ~~ THEN BEGIN 18 // from:
  SAY #99662 /* ~I am?~ */
  IF ~~ THEN EXTERN ~BDORN~ 48
END

IF WEIGHT #1 ~  IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_imoen2","GLOBAL",0)
~ THEN BEGIN 19 // from:
  SAY #102043 /* ~Have you ever thought about becoming a pirate, Dorn?~ */
  IF ~~ THEN DO ~SetGlobal("OHD_imoen2","GLOBAL",1)
~ EXTERN ~BDORN~ 95
END

IF ~~ THEN BEGIN 20 // from:
  SAY #102045 /* ~I can just see it now... "Arr, me crewmen, burninate all the towns, in the name of me patron!"~ */
  IF ~~ THEN EXTERN ~BDORN~ 96
END

IF ~~ THEN BEGIN 21 // from:
  SAY #102047 /* ~Yeah!~ */
  IF ~~ THEN EXTERN ~BDORN~ 97
END

IF WEIGHT #3 ~  IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_imoen","GLOBAL",0)
~ THEN BEGIN 22 // from:
  SAY #99174 /* ~Heya, Hexxat. Can I talk to you?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_imoen","GLOBAL",1)
~ EXTERN ~BHEXXAT~ 63
END

IF ~~ THEN BEGIN 23 // from:
  SAY #99176 /* ~I'm—not sure. I just thought you might be able to—help me?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 64
END

IF ~~ THEN BEGIN 24 // from:
  SAY #99178 /* ~You know. What happened in Spellhold. Losing my soul. I thought—~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 65
END

IF ~~ THEN BEGIN 25 // from:
  SAY #99180 /* ~Well...?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 66
END

IF ~~ THEN BEGIN 26 // from:
  SAY #99182 /* ~I understand. Maybe you can tell me this, though. Do you ever get used to it? Does it get easier?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 67
END

IF ~~ THEN BEGIN 27 // from:
  SAY #99184 /* ~Thank you. That helps a lot, it really does.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 68
END

IF ~~ THEN BEGIN 28 // from:
  SAY #88596 /* ~Thanks, Neera. I'm just glad I'm out of there. I guess you can relate, what with the Red Wizards on your tail and all.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 71
END

IF ~~ THEN BEGIN 29 // from:
  SAY #88598 /* ~I like the sound of that. We'll need a good name, though. I hate Cowled Wizards, Red Wizards, and Irenicus, obviously, but they've got good names.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 72
END

IF ~~ THEN BEGIN 30 // from:
  SAY #88601 /* ~I wasn't aware of that, but go on.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 74
END

IF ~~ THEN BEGIN 31 // from:
  SAY #88603 /* ~I don't think so. We're not actually from Amn, and "green" makes us sound like druids.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 75
END

IF ~~ THEN BEGIN 32 // from:
  SAY #88605 /* ~I thought about what our enemies have in common, and basically, they're all evil. So if we oppose them, couldn't we be simply the... Good Wizards?~ */
  IF ~~ THEN EXTERN ~BNEERA~ 76
END

IF ~~ THEN BEGIN 33 // from:
  SAY #88607 /* ~Point taken. This is harder than I thought it would be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #88750 /* ~Heya, Anomen! Taffy is good! Plain old taffy.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXAT~ 177
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~BNALIA~ 72
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY~ 153
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BVICONI~ 610
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~BAERIE~ 477
END
