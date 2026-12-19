// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKIERAN2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKIERAN2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 22 21 27 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #26336 /* ~Well met, strangers. Welcome to the Whistling Gallows Inn. I am Kieran Nye, proprietor of this fine establishment. How may I be of service?~ */
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ DO ~SetGlobal("Know_Kieran","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #513 /* ~I'd like a drink, please.~ */ DO ~SetGlobal("Know_Kieran","GLOBAL",1)
StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24107 /* ~I am interested in lodging for the night.~ */ DO ~SetGlobal("Know_Kieran","GLOBAL",1)
StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #15239 /* ~Just passing through. Farewell.~ */ DO ~SetGlobal("Know_Kieran","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 6.0 8.0 9.0 11.0 12.0 13.1 14.0 19.0 20.3 22.3 24.3 33.3
  SAY #26338 /* ~Certainly. What is it you wish to know?~ */
  IF ~  Global("Know_Mirror_Door","GLOBAL",1)
~ THEN REPLY #24104 /* ~Why is there a door hidden behind the mirror in your bedroom?~ */ GOTO 2
  IF ~  Global("Emmerich_Quest","GLOBAL",2)
Global("Kieran_Cure","GLOBAL",0)
Global("SPRITE_IS_DEADEmmerich","GLOBAL",0)
~ THEN REPLY #26621 /* ~We've discovered that Emmerich has become a werewolf. Do you know of a way to lift the curse?~ */ DO ~SetGlobal("Kieran_Cure","GLOBAL",1)
~ GOTO 25
  IF ~  Global("Know_Doogal_Weapon","GLOBAL",1)
~ THEN REPLY #26374 /* ~We heard that Doogal was looking to buy an enchanted blade. Do you know why he would want such an item?~ */ DO ~SetGlobal("Know_Doogal_Weapon","GLOBAL",2)
~ GOTO 7
  IF ~  CheckStatGT(LastTalkedToBy,13,INT)
Global("Know_Foreigner","GLOBAL",0)
~ THEN REPLY #34569 /* ~Your accent sounds strange. Are you from around here?~ */ DO ~SetGlobal("Know_Foreigner","GLOBAL",1)
~ GOTO 9
  IF ~  Global("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #25916 /* ~We heard that one of the trappers in town was found dead in the forest. Do you know anything about it?~ */ GOTO 10
  IF ~  GlobalGT("Body_Count","GLOBAL",1)
GlobalLT("Emmerich_Quest","GLOBAL",2)
Global("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ THEN REPLY #25559 /* ~What can you tell us about the recent murders in town?~ */ GOTO 12
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #25704 /* ~What can you tell us about the barbarians rumored to be threatening the Dale?~ */ GOTO 13
  IF ~  Global("Know_Gallows","GLOBAL",0)
~ THEN REPLY #26379 /* ~The Whistling Gallows, eh? Strange name for an Inn.~ */ DO ~SetGlobal("Know_Gallows","GLOBAL",1)
~ GOTO 17
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26380 /* ~Never mind. May I see some of your special goods?~ */ DO ~StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26381 /* ~Actually, I am interested in lodging for the night.~ */ DO ~StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26382 /* ~Forget it. How about a drink?~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #26339 /* ~Shh! Lower your voice... please. I've gone to great lengths to keep that room a secret. Behind that door are the remnants of a life I wish to leave behind. Do you understand?~ */
  IF ~~ THEN REPLY #24115 /* ~No, I don't understand. What are you talking about?~ */ GOTO 3
  IF ~~ THEN REPLY #24116 /* ~Maybe I do and maybe I don't. What's this all about?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #26340 /* ~I see you won't be satisfied until you've pried this secret from me. Very well, if you must know... I am an exile from an organization so paranoid and extreme that they would slay me for daring to break from their tentacular grasp.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #26341 /* ~This organization is known as the Host Tower of the Arcane. Based in Luskan, they are a group of malefic wizards bent on gaining personal power at all costs. I quickly grew tired of their scheming and deigned to leave.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #24129 /* ~Even now, they search for me. I hide here in the hope that I can lead a life as carefree as these settlers. Please, my friend, do not tell a soul of my past.~ */
  IF ~~ THEN REPLY #24130 /* ~You can count on me, Kieran.~ */ DO ~SetGlobal("Know_Mirror_Door","GLOBAL",2)
AddJournalEntry(23548,INFO)
~ GOTO 6
  IF ~~ THEN REPLY #24131 /* ~What do I get out of this?~ */ DO ~SetGlobal("Know_Mirror_Door","GLOBAL",2)
AddJournalEntry(23548,INFO)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #24132 /* ~In exchange for your silence, you have my eternal gratitude. In addition, I can give you access to some rare and powerful magical devices that I have gathered over the years.~ */
  IF ~~ THEN REPLY #26390 /* ~Perhaps we'll take you up on your offer later. Right now, we'd like to ask you some more questions.~ */ GOTO 1
  IF ~~ THEN REPLY #24133 /* ~Very well. Let me see what you have available.~ */ DO ~StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24134 /* ~Right now, I'm more interested in lodging.~ */ DO ~StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26394 /* ~How about a drink first?~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26396 /* ~Perhaps later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #26346 /* ~Ah yes, Doogal. He told me of his encounter with the wolf the other night, when Dolan was killed. He claims the beast was magical and that normal blades would not kill it. I told him I had no such items and sent him on his way.~ */
  IF ~~ THEN REPLY #26399 /* ~Do you believe the wolf is actually a magical beast?~ */ DO ~SetGlobal("Know_Werewolf","GLOBAL",1)
AddJournalEntry(26323,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #26348 /* ~I suppose 'tis possible. There are many such creatures that cannot be harmed by ordinary steel. Perhaps this wolf that Doogal fought was actually a werewolf. That would certainly explain why his attacks proved ineffective.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.3
  SAY #26349 /* ~You have a keen ear, my observant guest. I am from far south, from Tethyr, to be precise. However, I have always admired the rustic beauty of the northern frontier, so I chose to make Lonelywood my new home.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.4
  SAY #26350 /* ~Yes... poor Digby. I heard that it was some sort of animal that did him in. I'm not surprised, really. He came into the tavern the night he was killed. You could flood the Underdark with the amount of ale he poured into his gullet that night.~ */
  IF ~~ THEN EXTERN ~DMURDAUG~ 35
END

IF ~~ THEN BEGIN 11 // from:
  SAY #26351 /* ~Murdaugh, please. You shouldn't poke fun at the dead. Digby may have been an ill-mannered lout, but he surely didn't deserve to die so horribly.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 1.5
  SAY #26352 /* ~I'm afraid I can't shed much light on that mystery. It would appear that some manner of angry beast has been preying upon the trappers in town. It does seem somewhat ironic... in a disturbing kind of way. In any case, I'm sure Emmerich will sort things out.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.6
  SAY #24109 /* ~I know very little about the threat, save that I believe it is very real. A dolorous pall now hangs over the residents of this town, bewitching them with unease.~ */
  IF ~~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 14
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #26354 /* ~No, but I did overhear that dwarven fellow talking about his encounter with a barbarian scouting party. Perhaps he may know the location of their camp. You might want to ask him yourself.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #26355 /* ~Ha! My dear Murdaugh, I'm afraid your "fondness for libation," as you put it, has long since blossomed into a rather torrid love affair. One that has put a sizeable dent in my stock, I might add.~ */
  IF ~~ THEN EXTERN ~DMURDAUG~ 2
END

IF ~~ THEN BEGIN 16 // from:
  SAY #26358 /* ~Stop being so dramatic, Murdaugh. Your silver tongue may be a bit tarnished from all the wine, but we still manage to squeeze a few good performances out of you from time to time.~ */
  IF ~~ THEN EXTERN ~DMURDAUG~ 11
END

IF ~~ THEN BEGIN 17 // from: 1.7
  SAY #26359 /* ~Aye, 'tis strange, yet well deserved. You see, the original owner of this inn was a less than reputable man who—~ */
  IF ~~ THEN EXTERN ~DMURDAUG~ 36
END

IF ~~ THEN BEGIN 18 // from:
  SAY #26360 /* ~Yes. 'Tis said that he was fond of using that dead tree out front as a sort of impromptu gallows. Back then, the inn was known as Skeld's Place. However, it didn't take long for word of Skeld's cruelty to spread.~ */
  IF ~~ THEN EXTERN ~DMURDAUG~ 37
END

IF ~~ THEN BEGIN 19 // from:
  SAY #26361 /* ~However, that unfortunate business is all in the past. Skeld is dead and buried, and now I am the proprietor of this inn. The only legacy that remains of Skeld's brief, yet brutal, tenure is the establishment's name... the Whistling Gallows Inn.~ */
  IF ~~ THEN REPLY #18672 /* ~I see. Let me ask you something else.~ */ GOTO 1
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 22 21 27 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 20 // from:
  SAY #24150 /* ~Again, salutations for the wanderers. How may I be of service?~ */
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26410 /* ~May I see some of your special goods?~ */ DO ~StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #513 /* ~I'd like a drink, please.~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24107 /* ~I am interested in lodging for the night.~ */ DO ~StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ GOTO 1
  IF ~  PartyHasItem("cynicis")
Global("CDGloom","MYAREA",0)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40477 /* ~Can you help us with this Cynicism sword?~ */ DO ~SetGlobal("CDGloom","MYAREA",1)
~ GOTO 28
  IF ~  PartyHasItem("cynicis")
PartyHasItem("scemot")
Global("CDGloom","MYAREA",1)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40487 /* ~I've brought some Emotion, Hope scrolls for you.~ */ DO ~TakePartyItem("scemot")
DestroyItem("scemot")
TakePartyItem("cynicis")
DestroyItem("cynicis")
~ GOTO 32
  IF ~~ THEN REPLY #15239 /* ~Just passing through. Farewell.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 27 even though they appear after this state */
~  Global("Kieran_Betrayed","GLOBAL",1)
~ THEN BEGIN 21 // from:
  SAY #26364 /* ~I assume I have you to thank for this nasty little surprise. I thought we had a bargain? My *services* in exchange for you silence? Now look at the mess you've caused. I'll be scraping bits of charred wizard off the floors from now until next winter!~ */
  IF ~~ THEN REPLY #26415 /* ~We had no choice. They would've killed us if we hadn't given you up.~ */ DO ~SetGlobal("Kieran_Betrayed","GLOBAL",2)
~ GOTO 23
  IF ~~ THEN REPLY #26416 /* ~Stop whining. You seem to have handled the situation quite nicely.~ */ DO ~SetGlobal("Kieran_Betrayed","GLOBAL",2)
~ GOTO 23
END

IF WEIGHT #2 /* Triggers after states #: 27 even though they appear after this state */
~  Global("Kieran_Protected","GLOBAL",1)
~ THEN BEGIN 22 // from:
  SAY #26365 /* ~I couldn't help overhearing the "conversation" you had with the gentlemen outside. I just wanted to say that I appreciate you looking after my best interests. What you did went above and beyond our little agreement. You have my gratitude.~ */
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26417 /* ~You're welcome. May I see some of your special goods?~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26418 /* ~Slaying evil wizards really works up a thirst. Mind if I have a drink?~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26419 /* ~We are in need of rest. Could you furnish us with a room for the night?~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26420 /* ~It was nothing. Perhaps you could answer a few questions for us?~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
~ GOTO 1
  IF ~  PartyHasItem("cynicis")
Global("CDGloom","MYAREA",0)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40477 /* ~Can you help us with this Cynicism sword?~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
SetGlobal("CDGloom","MYAREA",1)
~ GOTO 28
  IF ~  PartyHasItem("cynicis")
PartyHasItem("scemot")
Global("CDGloom","MYAREA",1)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40487 /* ~I've brought some Emotion, Hope scrolls for you.~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
TakePartyItem("scemot")
DestroyItem("scemot")
TakePartyItem("cynicis")
DestroyItem("cynicis")
~ GOTO 32
  IF ~~ THEN REPLY #26421 /* ~Think nothing of it. Farewell, Kieran.~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",2)
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26585)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.0 21.1
  SAY #26366 /* ~I suppose you're right. Consider yourselves fortunate that I was able to defeat them. If I had fallen to their spells, it is likely that you would've been next on their list. The wizards of the Host Tower do not believe in leaving witnesses behind.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #26367 /* ~Now, as you can see, I've quite a bit of tidying up to do. If you've no further business with me, I'd like to get to it.~ */
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #24152 /* ~May I see some of your special goods, Kieran?~ */ DO ~StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #513 /* ~I'd like a drink, please.~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24107 /* ~I am interested in lodging for the night.~ */ DO ~StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ GOTO 1
  IF ~  PartyHasItem("cynicis")
Global("CDGloom","MYAREA",0)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40477 /* ~Can you help us with this Cynicism sword?~ */ DO ~SetGlobal("CDGloom","MYAREA",1)
~ GOTO 28
  IF ~  PartyHasItem("cynicis")
PartyHasItem("scemot")
Global("CDGloom","MYAREA",1)
Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #40487 /* ~I've brought some Emotion, Hope scrolls for you.~ */ DO ~TakePartyItem("scemot")
DestroyItem("scemot")
TakePartyItem("cynicis")
DestroyItem("cynicis")
~ GOTO 32
  IF ~~ THEN REPLY #25679 /* ~We'll leave you alone then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 1.1
  SAY #26617 /* ~Emmerich, you say? This is terrible news. I'm afraid I do not possess the power to cure such a powerful affliction as maledictive lycanthropy. However, I do have an item that may inhibit the effects of the curse.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #26618 /* ~Take this amulet to Emmerich. As long as he wears it around his neck, he will not undergo the process of transfiguration, nor will he be able to affect others with his contagion.~ */
  IF ~~ THEN REPLY #26619 /* ~We'll take it to him immediately. Farewell.~ */ DO ~GiveItemCreate("Wereamul",LastTalkedToBy,1,0,0)
AddJournalEntry(26327,QUEST)
~ EXIT
END

IF WEIGHT #0 ~  Global("CDGloom","MYAREA",5)
~ THEN BEGIN 27 // from:
  SAY #40486 /* ~There we are. I couldn't quite cheer it up entirely but it's much improved.~ */
  IF ~~ THEN DO ~GiveItemCreate("cdgloom",LastTalkedToBy,1,2,2)
SetGlobal("CDGloom","MYAREA",6)
~ GOTO 33
END

IF ~~ THEN BEGIN 28 // from: 20.4 22.4 24.4
  SAY #40478 /* ~Perhaps. Weapons are not my forte, but I can certainly examine it.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #40479 /* ~Ah yes. I can see what you mean. It simply radiates cynicism and depression.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #40480 /* ~I may be able to alleviate that somewhat, but I don't have the needed spell at hand.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #40481 /* ~Do you have a scroll of Emotion, Hope? I can combine that with a permanence spell to, hopefully, relieve some of its depressing effects.~ */
  IF ~  PartyHasItem("scemot")
~ THEN REPLY #40482 /* ~Yes, here you are.~ */ DO ~TakePartyItem("scemot")
DestroyItem("scemot")
TakePartyItem("cynicis")
DestroyItem("cynicis")
~ GOTO 32
  IF ~~ THEN REPLY #40483 /* ~No, but I'll return if I find one.~ */ GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 20.5 22.5 24.5 31.0
  SAY #40484 /* ~Good, good. Excuse me for a moment, I don't want to do magic in front of my customers.~ */
  IF ~~ THEN DO ~SetGlobal("CDGloom","MYAREA",2)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 27.0 31.1
  SAY #40485 /* ~How else may I be of service?~ */
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26410 /* ~May I see some of your special goods?~ */ DO ~StartStore("Kieran2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #513 /* ~I'd like a drink, please.~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24107 /* ~I am interested in lodging for the night.~ */ DO ~StartStore("Kieran3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ GOTO 1
  IF ~~ THEN REPLY #15239 /* ~Just passing through. Farewell.~ */ EXIT
END
