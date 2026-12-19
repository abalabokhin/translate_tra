// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCONLAN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCONLAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 17 21 18 15 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("Know_Conlan","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #4436 /* ~Welcome, stranger. What can I do for you?~ */
  IF ~~ THEN REPLY #4437 /* ~Greetings. My name is <GABBER>. Who might you be?~ */ GOTO 2
  IF ~~ THEN REPLY #4438 /* ~I'm interested in purchasing some weapons. Could you point me in the right direction, sirrah?~ */ GOTO 2
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ GOTO 41
  IF ~~ THEN REPLY #4590 /* ~Nothing. Just passing through.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 17 21 18 15 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
GlobalGT("Know_Conlan","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #4436 /* ~Welcome, stranger. What can I do for you?~ */
  IF ~~ THEN REPLY #4602 /* ~Greetings. My name is <GABBER>. You must be Conlan, the local blacksmith.~ */ GOTO 12
  IF ~~ THEN REPLY #4604 /* ~I'm told you're the man to see about purchasing weapons.~ */ GOTO 12
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ GOTO 41
  IF ~~ THEN REPLY #4590 /* ~Nothing. Just passing through.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #4626 /* ~The name's Conlan. I'm the local smithy of these here parts. If ye're needin' a sharp blade or stout mace, I'm the man to see. Best take advantage while I'm still here.~ */
  IF ~~ THEN REPLY #34535 /* ~"While you're still here"? Are you going somewhere?~ */ DO ~SetGlobal("Know_Conlan","GLOBAL",2)
~ GOTO 3
  IF ~~ THEN REPLY #34536 /* ~Right then... what do you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 12.0 13.0
  SAY #4630 /* ~Aye, I suppose so. With all the skullduggery that's been goin' on around here, I imagine I'll not be around much longer.~ */
  IF ~~ THEN REPLY #4631 /* ~I see. So you're planning on leaving town.~ */ GOTO 4
  IF ~~ THEN REPLY #4632 /* ~You're leaving Kuldahar? That doesn't surprise me... this town IS rather dull. Perhaps I could accompany you?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #4633 /* ~Ha! I wish that were possible. The southern pass has long since been snowed-in by this damnable weather we've been having lately. Now I hear tell that even the northern route to the Ten Towns has been blocked by an avalanche. Mark my words; none of us will last through this winter. We're all done for.~ */
  IF ~  CheckStatGT(LastTalkedToBy,9,CHR)
~ THEN REPLY #4634 /* ~I have no intention of dying here. Why is it that you are so ready to line your own grave?~ */ GOTO 5
  IF ~  CheckStatLT(LastTalkedToBy,10,CHR)
~ THEN REPLY #2631 /* ~I have no intention of leaving until I am satisfied there is no threat to Kuldahar within these walls.~ */ GOTO 11
  IF ~~ THEN REPLY #4636 /* ~Cheerful thought. May I see what you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4637 /* ~Well, it's been... nice talking to you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #4638 /* ~Humph. Not much for me to live for, really. My Mary passed a few years ago from the fever. And now... now my son's gone missin', snatched out of his bed in the middle of the night—right out from under my nose! He was just a boy!~ */
  IF ~~ THEN REPLY #4639 /* ~I'm sorry, Conlan. Any idea who or what took him?~ */ GOTO 7
  IF ~~ THEN REPLY #4641 /* ~That's unfortunate. Would you mind showing me what weapons you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4642 /* ~Hmm. The little brat probably just ran away. I would've run away too if my father were such a depressing bore.~ */ DO ~IncrementGlobal("Evil_Conlan_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #4643 /* ~Sure, kick a man when he's down. I hope you feel better now. Now, if you don't mind, I've got work that needs doin'. Go torment someone else.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #4644 /* ~If I knew that, do you think I'd be standin' around here poundin' at metal? He just vanished, I tell you. Gone without a trace. Even ol' Arundel couldn't find a trail, and he's got a nose for such things. I imagine whatever took him will come back for me next. I can't say it'll be unwelcome.~ */
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #4645 /* ~Who is this Arundel?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
AddJournalEntry(2051,QUEST)
~ GOTO 8
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #4647 /* ~I've spoken with Arundel. He believes the source of the disturbances may lie within the Vale of Shadows.~ */ GOTO 10
  IF ~~ THEN REPLY #4648 /* ~You have my sympathy, Conlan. Perhaps you can show me what blades you have so I might arm myself against the likes of the rogues that abducted your son.~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4652 /* ~Well... I'd love to talk about your missing son all day, but I came to purchase weapons. What have you got?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4653 /* ~Interesting. Farewell, Conlan.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0 11.0
  SAY #4654 /* ~Arundel is sort of the town elder of Kuldahar. He's the closest thing to a leader we got. Quiet fellow he is... often spends days alone out in the passes, walking among the animals—he's got a way with beasts, ya know. I actually saw him talk to an eagle once. He had it perched on his shoulder, and the two of 'em were chattin' back and forth like ol' friends.~ */
  IF ~~ THEN REPLY #4663 /* ~Perhaps I should meet him. Where can I find him?~ */ GOTO 9
  IF ~~ THEN REPLY #4664 /* ~Interesting. Say, would you mind showing me what you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4665 /* ~Great, a suicidal blacksmith and a loony town elder who speaks to birds. This town keeps getting better and better. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #4667 /* ~He has a house at the south end of town by the ancient standing stones. You can't miss it. It's the biggest building in town. I hear it's the oldest, too.~ */
  IF ~~ THEN REPLY #4668 /* ~Before I go, could I see what you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4669 /* ~My thanks to you, Conlan. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1 11.1
  SAY #34537 /* ~The Vale of Shadows, eh? That doesn't surprise me. That place reeks of evil. Most folks in town avoid it like the plague. Those that wander off in that direction are never heard from again.~ */
  IF ~~ THEN REPLY #4671 /* ~Hmm. May I see what you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4672 /* ~Interesting. Farewell, Conlan.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.1
  SAY #4673 /* ~Humph! I wouldn't expect someone like you to understand. You're not from around here, stranger. You have no idea how much we've suffered. I tell you there is an evil loose in these mountains, and none of us are safe. Not even Arundel can protect us anymore.~ */
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #4645 /* ~Who is this Arundel?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
AddJournalEntry(34498,QUEST)
~ GOTO 8
  IF ~  Global("Know_Arundel","GLOBAL",1)
~ THEN REPLY #4675 /* ~I've spoken with Arundel. He believes the source of the disturbances may lie within the Vale of Shadows.~ */ GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 1.0 1.1
  SAY #4676 /* ~Aye, I'm Conlan. If ye're needin' a sharp blade or stout mace, I'm the man to see. Best take advantage while I'm still here.~ */
  IF ~~ THEN REPLY #34535 /* ~"While you're still here"? Are you going somewhere?~ */ GOTO 3
  IF ~~ THEN REPLY #4678 /* ~Right then... what do you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 17 21 18 15 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Know_Conlan","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #4689 /* ~Back again, eh? If ye're wantin' weapons, I suggest you get 'em while I'm still here.~ */
  IF ~~ THEN REPLY #34535 /* ~"While you're still here"? Are you going somewhere?~ */ DO ~SetGlobal("Know_Conlan","GLOBAL",2)
~ GOTO 3
  IF ~~ THEN REPLY #34536 /* ~Right then... what do you have for sale?~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ GOTO 41
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 17 21 18 15 even though they appear after this state */
~  NumTimesTalkedToGT(0)
GlobalGT("Know_Conlan","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #4692 /* ~Welcome back. I'm glad to see you're not dead yet. What can I do for you today?~ */
  IF ~~ THEN REPLY #4693 /* ~I'd like to purchase some weapons.~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ GOTO 41
  IF ~~ THEN REPLY #4694 /* ~Nothing. Just making sure you were still around. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #18346 /* ~You! Get out of my shop! I'll not do business with a band of murdering jackals such as yourselves!~ */
  IF ~~ THEN REPLY #18347 /* ~Wait. I can explain everything.~ */ GOTO 16
  IF ~~ THEN REPLY #18348 /* ~Have it your way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #18349 /* ~I'm not interested in your filthy lies! Get out now... or, by the gods, I'll split your skulls and use your stinkin' corpses to fire my forge!~ */
  IF ~~ THEN REPLY #18350 /* ~You're a dead man, blacksmith.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #18348 /* ~Have it your way. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 21 18 even though they appear after this state */
~  GlobalGT("Sheemish_Escape","GLOBAL",1)
Global("Conlan_Thanked","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #18352 /* ~I want to thank you for finding my boy for me. I had almost given up hope. I nearly fell out of my chair when he came bouncing through the door, telling tales of heroes and monsters with nary a scratch on him. He's in the back now resting. Go on in and say hello if you wish.~ */
  IF ~~ THEN REPLY #18353 /* ~We will. First, we'd like to make a purchase.~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
~ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
~ GOTO 41
  IF ~~ THEN REPLY #18354 /* ~We'll do that. Farewell.~ */ DO ~SetGlobal("Conlan_Thanked","GLOBAL",1)
SetGlobal("Know_Conlan","GLOBAL",2)
~ EXIT
END

IF WEIGHT #1 ~  Global("CDStoutUpgrade","MYAREA",2)
GlobalTimerExpired("CDStoutUpgradeTimer","MYAREA")
Global("Kuldahar_Murder","GLOBAL",0)
OR(2)
!GlobalGT("Sheemish_Escape","GLOBAL",1)
!Global("Conlan_Thanked","GLOBAL",0)
~ THEN BEGIN 18 // from:
  SAY #40462 /* ~Welcome back. I have successfully merged the symbol with Stoutward.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #40463 /* ~Combining them was fairly straightforward, like they were meant for each other.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #40464 /* ~Here's Stoutward back. I think you'll find it's a lot stronger now.~ */
  IF ~~ THEN DO ~SetGlobal("CDStoutUpgrade","MYAREA",3)
GiveItemCreate("cdstout",LastTalkedToBy,0,0,0)
~ GOTO 44
END

IF WEIGHT #2 ~  Global("CDScales","MYAREA",2)
GlobalTimerExpired("CDScalesTimer","MYAREA")
Global("Kuldahar_Murder","GLOBAL",0)
OR(2)
!GlobalGT("Sheemish_Escape","GLOBAL",1)
!Global("Conlan_Thanked","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #40474 /* ~Welcome back. I was just putting a last coat of polish on the white dragon armor.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #40475 /* ~Well, of course, it's your armor now.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #40476 /* ~Travel well, friend. I doubt you'll find better protection than this.~ */
  IF ~~ THEN DO ~SetGlobal("CDScales","MYAREA",3)
GiveItemCreate("cdscale",LastTalkedToBy,0,0,0)
~ GOTO 44
END

IF ~~ THEN BEGIN 24 // from: 0.2 1.2 13.2 14.1 17.1 44.1
  SAY #40437 /* ~Interesting. I believe this is the symbol of one of the local dwarven clans—the Battlehammers.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #40438 /* ~The dwarves are known for their craftmanship, and I can see it. This feels like it's magical as well.~ */
  IF ~~ THEN REPLY #40439 /* ~What does it do?~ */ GOTO 26
  IF ~~ THEN REPLY #40440 /* ~Interesting. Thanks, Conlan.~ */ GOTO 44
END

IF ~~ THEN BEGIN 26 // from: 0.3 1.3 13.3 14.2 17.2 25.0 44.2
  SAY #40441 /* ~Well, the dwarves are also very secretive of their methods so I can't say for sure, but it doesn't feel very... focused.~ */
  IF ~~ THEN REPLY #40442 /* ~What do you mean?~ */ GOTO 27
  IF ~~ THEN REPLY #40440 /* ~Interesting. Thanks, Conlan.~ */ GOTO 44
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #40443 /* ~It's hard to explain. Usually you can feel a... purpose to most magic. This seems... vague and fuzzy, like it wasn't enchanted with a clear goal.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #40444 /* ~If I could get a better feel for the type of magic used by these dwarves... well, just keep your eyes open for more Battlehammer items and maybe I can figure it out.~ */
  IF ~  PartyHasItem("stout")
~ THEN REPLY #40445 /* ~This Stoutward shield is from Clan Battlehammer.~ */ GOTO 29
  IF ~~ THEN REPLY #40440 /* ~Interesting. Thanks, Conlan.~ */ GOTO 44
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #40446 /* ~Here, let me see that.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #40447 /* ~Yes, I can feel the similarity. Even more interesting, these seem to have an affinity for each other.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #40448 /* ~It's possible we may be able to combine them.~ */
  IF ~~ THEN REPLY #40449 /* ~What would that involve?~ */ GOTO 32
  IF ~~ THEN REPLY #40450 /* ~I'd rather not risk it.~ */ GOTO 38
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #40451 /* ~It's fairly tricky, and mithral doesn't always react well after it's been imbued.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #40452 /* ~I think I could probably add this as a standard for the shield. I'm not sure what, exactly, that would do for Stoutward's abilities.~ */
  IF ~~ THEN GOTO 35
  IF ~  Global("Conlan_Thanked","GLOBAL",1)
~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.1
  SAY #40453 /* ~And it's a solid day of work. But since you've rescued Sheemish, I'll waive most of the costs. How about 1,000 gold?~ */
  IF ~  PartyGoldGT(999)
~ THEN REPLY #40456 /* ~Sure, that sounds like a bargain.~ */ DO ~TakePartyItem("stout")
DestroyItem("stout")
TakePartyItem("cdmitham")
DestroyItem("cdmitham")
TakePartyGold(1000)
SetGlobal("CDStoutUpgrade","MYAREA",2)
SetGlobalTimer("CDStoutUpgradeTimer","MYAREA",ONE_DAY)
~ GOTO 36
  IF ~~ THEN REPLY #40458 /* ~I don't have enough gold at the moment. Perhaps later.~ */ GOTO 37
  IF ~~ THEN REPLY #40450 /* ~I'd rather not risk it.~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 33.0
  SAY #40457 /* ~And it's a solid day of work. How about 4500 gold?~ */
  IF ~  PartyGoldGT(4499)
~ THEN REPLY #40456 /* ~Sure, that sounds like a bargain.~ */ DO ~TakePartyItem("stout")
DestroyItem("stout")
TakePartyItem("cdmitham")
DestroyItem("cdmitham")
TakePartyGold(4500)
SetGlobal("CDStoutUpgrade","MYAREA",2)
SetGlobalTimer("CDStoutUpgradeTimer","MYAREA",ONE_DAY)
~ GOTO 36
  IF ~~ THEN REPLY #40458 /* ~I don't have enough gold at the moment. Perhaps later.~ */ GOTO 37
  IF ~~ THEN REPLY #40450 /* ~I'd rather not risk it.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 34.0 35.0
  SAY #40460 /* ~Come back in a day and your new shield will be ready.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 37 // from: 34.1 35.1 42.1
  SAY #40459 /* ~When you've got the gold, I've got the time.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 38 // from: 31.1 34.2 35.2 42.2
  SAY #40454 /* ~If you change your mind, let me know.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 39 // from: 0.4 1.4 13.4 14.3 17.3 44.3
  SAY #40466 /* ~Dragon! I never thought I'd see something like this.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #40467 /* ~I don't have much experience with exotic materials such as these, but I should be able to make some armor from them.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 0.5 1.5 13.5 14.4 17.4 40.0 44.4
  SAY #40468 /* ~I'll take it slow—let's say three days to finish—and make sure it's right, as dragon scales don't grow on trees.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #40469 /* ~My commission is 5000 gold.~ */
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #40470 /* ~For dragon scale armor? Yes, let's do it.~ */ DO ~TakePartyItem("cdscales")
DestroyItem("cdscales")
TakePartyGold(5000)
SetGlobal("CDScales","MYAREA",2)
SetGlobalTimer("CDScalesTimer","MYAREA",THREE_DAYS)
~ GOTO 43
  IF ~~ THEN REPLY #40458 /* ~I don't have enough gold at the moment. Perhaps later.~ */ GOTO 37
  IF ~~ THEN REPLY #40472 /* ~Sorry, Conlan. I'm not interested.~ */ GOTO 38
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #40471 /* ~Alright. Come back in three days and I should have it ready for you.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 20.0 23.0 25.1 26.1 28.1 36.0 37.0 38.0 43.0
  SAY #40455 /* ~What else can I do for you?~ */
  IF ~~ THEN REPLY #4693 /* ~I'd like to purchase some weapons.~ */ DO ~StartStore("KUSmith",LastTalkedToBy)
~ EXIT
  IF ~  Global("CDStoutUpgrade","MYAREA",0)
PartyHasItem("cdmitham")
~ THEN REPLY #40436 /* ~What do you make of this mithral hammer?~ */ DO ~SetGlobal("CDStoutUpgrade","MYAREA",1)
~ GOTO 24
  IF ~  Global("CDStoutUpgrade","MYAREA",1)
PartyHasItem("cdmitham")
~ THEN REPLY #40461 /* ~What were you saying about this mithral hammer again?~ */ GOTO 26
  IF ~  Global("CDScales","MYAREA",0)
PartyHasItem("cdscales")
~ THEN REPLY #40465 /* ~Can I commission armor from these white dragon scales?~ */ DO ~SetGlobal("CDScales","MYAREA",1)
~ GOTO 39
  IF ~  Global("CDScales","MYAREA",1)
PartyHasItem("cdscales")
~ THEN REPLY #40473 /* ~What was involved in making White Dragon Scale again?~ */ GOTO 41
  IF ~~ THEN REPLY #4694 /* ~Nothing. Just making sure you were still around. Farewell.~ */ EXIT
END
