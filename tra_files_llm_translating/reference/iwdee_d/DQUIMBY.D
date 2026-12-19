// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DQUIMBY.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DQUIMBY~

IF ~  NumberOfTimesTalkedTo(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #700 /* ~Greetings, traveler! The name's Quimby, and I welcome you to my inn!~ */
  IF ~~ THEN REPLY #706 /* ~Well met, Quimby. You seem rather... enthusiastic.~ */ GOTO 2
  IF ~~ THEN REPLY #707 /* ~Hear anything interesting lately, Quimby?~ */ GOTO 3
  IF ~~ THEN REPLY #708 /* ~I'd like a room, friend.~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #709 /* ~Thanks, but I am just passing through. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #701 /* ~I welcome you back to my humble inn, traveler! How may Quimby be of assistance?~ */
  IF ~~ THEN REPLY #710 /* ~Hear any interesting news, Quimby?~ */ GOTO 3
  IF ~~ THEN REPLY #711 /* ~How much does a room cost, Quimby?~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #712 /* ~Thanks again Quimby, but I am just passing through. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #702 /* ~Ah! Enthusiastic! Yes! It is rare that I get any travelers at this time of year. Thus, I want all of my guests to feel WELCOME! Ha-HA!~ */
  IF ~~ THEN REPLY #713 /* ~Er... okay. How about a room, Quimby?~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #714 /* ~Indeed. Have you heard any interesting news lately, Quimby?~ */ GOTO 3
  IF ~~ THEN REPLY #715 /* ~Do you get ANY travelers at this time of year?~ */ GOTO 4
  IF ~~ THEN REPLY #716 /* ~Hmm. Thanks, Quimby, but I must be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0 2.1 4.1
  SAY #703 /* ~Actually, yes. The whole town's been talking about the upcoming expedition into the Spine of the World. Excitement!~ */
  IF ~~ THEN REPLY #717 /* ~I see. So, about those rooms, Quimby.~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #718 /* ~Really? Tell me more about this expedition.~ */ GOTO 5
  IF ~~ THEN REPLY #719 /* ~Thanks for the information, Quimby. I must be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #704 /* ~We do have one! Ha-HA! Yes, his name is Erevain something or another. He is an elf AND an adventurer to boot!~ */
  IF ~~ THEN REPLY #720 /* ~Well, if an elf AND adventurer likes the rooms here, who am I to pass up the opportunity? How much, Quimby?~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #721 /* ~Did he bring any interesting news with him?~ */ GOTO 3
  IF ~~ THEN REPLY #722 /* ~Interesting. Farewell, Quimby.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #705 /* ~Well, Hrothgar no doubt will be leading the expedition. I've heard that Accalia, the initiate at the temple, is going, though I suppose Everard will stay behind to minister to the town. There's a dwarf named Hildreth who's going along as well, and even Pomab has agreed to go! Ah, what a grand adventure it will be!~ */
  IF ~~ THEN REPLY #723 /* ~That's interesting. How about a room, Quimby?~ */ DO ~StartStore("EHInn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #724 /* ~Thanks, Quimby. I must be going. Farewell.~ */ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #18320 /* ~Please... I don't want to die. Not here. Not like this. You've got to do something. Ask Everard. Yes, that's it. He'll know what to do.~ */
  IF ~~ THEN REPLY #18299 /* ~I shall speak with him straight away. Farewell.~ */ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #18321 /* ~Thank you, stranger. If you manage to get through this alive... you'll be welcome to stay at my Inn anytime—free of charge.~ */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END
