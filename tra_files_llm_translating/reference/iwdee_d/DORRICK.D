// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DORRICK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORRICK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("SPRITE_IS_DEADKUWeenog","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #5696 /* ~Well now, what have we here? It's been a long time since I have had guests. Welcome. My name is Orrick. What brings you to my humble home?~ */
  IF ~~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7708 /* ~Nothing in particular. I am new in town and just thought I'd have a look around.~ */ GOTO 17
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  PartyHasItem("beetshld")
Global("CDOrrickShield","MYAREA",1)
~ THEN REPLY #40229 /* ~You mentioned upgrading the rhino beetle shield before. What's involved with that?~ */ GOTO 25
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("misc01")
Global("CDOrrickWuff","MYAREA",0)
~ THEN REPLY #40587 /* ~Mirek mentioned you may be able to do something with these winter wolf pelts.~ */ GOTO 31
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("yeti")
Global("CDOrrickYeti","MYAREA",0)
~ THEN REPLY #40588 /* ~Mirek mentioned you may be able to do something with these yeti pelts.~ */ GOTO 33
END

IF WEIGHT #5 /* Triggers after states #: 22 20 30 29 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("SPRITE_IS_DEADKUWeenog","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #7659 /* ~Well now, what have we here? It's been a long time since I have had guests. Welcome. My name is Orrick. Judging by the commotion in the next room, I figure you already met my servant, Weenog.~ */
  IF ~~ THEN REPLY #7720 /* ~You keep poor company, Orrick. Your "servant" was a filthy goblin and had to be put down.~ */ GOTO 2
  IF ~~ THEN REPLY #7721 /* ~Uh... I hate to break this to you, but you're going to have to find a new servant. We sort of had to kill Weenog.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #7662 /* ~A pity. Weenog might have been an odd choice for a manservant, but he was beginning to show promise. Perhaps in the future I should choose a less fearsome breed. Oh well, what's done is done. Now, what brings you to my humble home?~ */
  IF ~~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7708 /* ~Nothing in particular. I am new in town and just thought I'd have a look around.~ */ GOTO 17
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  PartyHasItem("beetshld")
Global("CDOrrickShield","MYAREA",1)
~ THEN REPLY #40229 /* ~You mentioned upgrading the rhino beetle shield before. What's involved with that?~ */ GOTO 25
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("misc01")
Global("CDOrrickWuff","MYAREA",0)
~ THEN REPLY #40587 /* ~Mirek mentioned you may be able to do something with these winter wolf pelts.~ */ GOTO 31
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("yeti")
Global("CDOrrickYeti","MYAREA",0)
~ THEN REPLY #40588 /* ~Mirek mentioned you may be able to do something with these yeti pelts.~ */ GOTO 33
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0 17.0 18.0 19.0 23.0 24.0 28.0 38.0
  SAY #7667 /* ~Ah yes, the disturbances. I'm afraid I can't be of much help to you there. I rarely leave this tower for any reason, you see. My studies prevent me from taking an active interest in the affairs of the people of Kuldahar. Their problems are no concern of mine.~ */
  IF ~  Global("Know_Balance","GLOBAL",1)
~ THEN REPLY #7729 /* ~What about the balance? Surely you must see that what happens to the people of Kuldahar will affect you as well.~ */ GOTO 4
  IF ~~ THEN REPLY #7730 /* ~But... you live in Kuldahar. How can you not care what happens to the town and its people?~ */ GOTO 5
  IF ~~ THEN REPLY #7731 /* ~I see. You don't give a damn about anyone but yourself. You'd rather sit locked up in this tower with your nose buried in these dusty old books.~ */ GOTO 6
  IF ~~ THEN REPLY #7732 /* ~I understand you're busy, but could you at least offer some assistance in the way of spells or scrolls? I'd be willing to pay, of course.~ */ GOTO 14
  IF ~~ THEN REPLY #7733 /* ~Very well. Then I shall disturb you no further. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #7668 /* ~I see you've been talking to that old codger, Arundel. The fool. I care not for his precious balance or for seeking out his mysterious evil. All that matters to me is my work.~ */
  IF ~~ THEN REPLY #7734 /* ~What is so important about your work?~ */ GOTO 7
  IF ~~ THEN REPLY #7732 /* ~I understand you're busy, but could you at least offer some assistance in the way of spells or scrolls? I'd be willing to pay, of course.~ */ GOTO 14
  IF ~~ THEN REPLY #7733 /* ~Very well. Then I shall disturb you no further. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #7669 /* ~I've had many homes. Kuldahar is not the first and certainly won't be the last. It is unfortunate that these simple folk have been made to suffer so, but I have no desire to get involved. All that matters to me is my work.~ */
  IF ~~ THEN REPLY #7734 /* ~What is so important about your work?~ */ GOTO 7
  IF ~~ THEN REPLY #7732 /* ~I understand you're busy, but could you at least offer some assistance in the way of spells or scrolls? I'd be willing to pay, of course.~ */ GOTO 14
  IF ~~ THEN REPLY #7733 /* ~Very well. Then I shall disturb you no further. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #7681 /* ~Precisely. I have spent years collecting these "dusty old books." They are my life's work. Contained within their passages are the clues that may one day unlock the mysteries of an ancient and nearly forgotten arcane lore.~ */
  IF ~~ THEN REPLY #7744 /* ~What sort of arcane lore?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #7746 /* ~Speaking of arcane lore... I'm looking to purchase some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7748 /* ~Whatever. I think I'll be on my way now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0 5.0
  SAY #7687 /* ~Everything! Knowledge is the one *true* source of power in this universe... everything else is fleeting. I have spent years collecting these tomes and scrolls you see before you. They are my life's work. Contained within their passages are the clues that may one day unlock the mysteries of an ancient and nearly forgotten arcane lore.~ */
  IF ~~ THEN REPLY #7744 /* ~What sort of arcane lore?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #7746 /* ~Speaking of arcane lore... I'm looking to purchase some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7748 /* ~Whatever. I think I'll be on my way now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0 18.1 18.5 19.1 19.5 23.1 23.5 24.1 24.5 28.1 28.5 38.1 38.5
  SAY #7688 /* ~My studies revolve around the arcane lore that deals specifically with the creation of mythals. A mythal is a powerful elven enchantment that is essentially a weave of protective magic that can be cast over a vast area. I've discovered numerous historical accounts of elven mages laying such mythals over an entire city.~ */
  IF ~~ THEN REPLY #7753 /* ~Interesting. Tell me more.~ */ GOTO 9
  IF ~~ THEN REPLY #7754 /* ~Fascinating. Well, I'd best be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #7689 /* ~The details of the accounts are vague at best. The mages of the old elven kingdoms vanished long ago... retreating to the safety and isolation of the isle of Evermeet. It seems that all their written knowledge of mythal enchantment has vanished with them. For over a decade, I have traveled the realms, searching for remnants of this forgotten lore. That is what brought me to Kuldahar.~ */
  IF ~~ THEN REPLY #7755 /* ~You think the answers you seek are here in Kuldahar?~ */ GOTO 10
  IF ~~ THEN REPLY #7754 /* ~Fascinating. Well, I'd best be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #7690 /* ~Not exactly. While exploring the fabled ruins of Myth Drannor, I came across an old, tattered manuscript buried amid the rubble of an abandoned library. The manuscript made several references to an elven outpost located somewhere within the Spine of the World Mountains. Naturally, I came here to find the settlement. Thus far, I've been unable to locate it.~ */
  IF ~  Global("AR5000_Visited","GLOBAL",0)
~ THEN REPLY #7757 /* ~Well, If I come across any elven ruins... I'll be sure to let you know.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",2)
AddJournalEntry(18316,QUEST)
~ GOTO 16
  IF ~  Global("AR5000_Visited","GLOBAL",1)
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7754 /* ~Fascinating. Well, I'd best be off. Farewell.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",2)
AddJournalEntry(18316,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.1 18.3 19.3 23.3 24.3 28.3 38.3
  SAY #7691 /* ~What? You've been to the Hand of Seldarine? Then the legends *are* true! Tell me, how did it look?~ */
  IF ~~ THEN REPLY #7760 /* ~It looked as though it had seen better days.~ */ GOTO 12
  IF ~  Global("DarkestHourRead","GLOBAL",1)
~ THEN REPLY #7761 /* ~Not bad, considering that it was destroyed hundreds of years ago by a cataclysmic spell that wiped out its inhabitants and cursed them all into an eternal existence of unlife.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1
  SAY #7693 /* ~Interesting. Did you come across any arcane material regarding elven mythals?~ */
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7762 /* ~Actually, yes. I found this book within the ruins of the tower. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~~ THEN REPLY #7763 /* ~No, I didn't find any such material.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 0.3 2.3 12.0 15.0 18.2 19.2 23.2 24.2 28.2 38.2
  SAY #7694 /* ~Useful indeed! This book is precisely what I've been searching for all these years. You have done me a great service and should be rewarded. Take this artifact as a token of my gratitude.~ */
  IF ~  RandomNum(3,1)
~ THEN REPLY #185 /* ~Thank you. Before I go, I would like to purchase some spells.~ */ DO ~GiveItemCreate("ringelf",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ GOTO 14
  IF ~  RandomNum(3,2)
~ THEN REPLY #185 /* ~Thank you. Before I go, I would like to purchase some spells.~ */ DO ~GiveItemCreate("labelt",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ GOTO 14
  IF ~  RandomNum(3,3)
~ THEN REPLY #185 /* ~Thank you. Before I go, I would like to purchase some spells.~ */ DO ~GiveItemCreate("cloakmi",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ GOTO 14
  IF ~  RandomNum(3,1)
~ THEN REPLY #276 /* ~Thank you. I must take my leave now. Farewell.~ */ DO ~GiveItemCreate("ringelf",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ EXIT
  IF ~  RandomNum(3,2)
~ THEN REPLY #276 /* ~Thank you. I must take my leave now. Farewell.~ */ DO ~GiveItemCreate("labelt",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ EXIT
  IF ~  RandomNum(3,3)
~ THEN REPLY #276 /* ~Thank you. I must take my leave now. Farewell.~ */ DO ~GiveItemCreate("cloakmi",LastTalkedToBy,1,1,1)
SetQuestDone(18316)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 0.1 2.1 3.3 4.1 5.1 6.1 7.1 13.0 13.1 13.2 15.1 16.0 17.1 18.4 19.4 23.4 24.4 28.4 38.4
  SAY #7695 /* ~I see. Well, you've come to the right place. I can certainly provide you with a number of useful spells for your spellbook. Of course, I am only willing to offer you certain spells. I fear much of the knowledge I possess is beyond your comprehension. Perhaps, in the future you may be worthy of such advanced knowledge.~ */
  IF ~  GlobalLT("Chapter","GLOBAL",2)
~ THEN REPLY #7766 /* ~Very well. What do you have to offer me at the moment?~ */ DO ~StartStore("kuork0",LastTalkedToBy)
~ EXIT
  IF ~  GlobalLT("Chapter","GLOBAL",4)
GlobalGT("Chapter","GLOBAL",1)
~ THEN REPLY #7766 /* ~Very well. What do you have to offer me at the moment?~ */ DO ~StartStore("kuork0",LastTalkedToBy)
~ EXIT
  IF ~  GlobalGT("Chapter","GLOBAL",3)
~ THEN REPLY #7766 /* ~Very well. What do you have to offer me at the moment?~ */ DO ~StartStore("kuork0",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.1
  SAY #7696 /* ~Hmm. No matter... at least you have located the ruins for me. I'm sure the answers I seek are merely lying about some hidden chamber in the tower, waiting to be discovered. If you return to the ruins and happen upon any such materials, please deliver them to me here. I am willing to pay a handsome reward for such a service.~ */
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7770 /* ~Reward? On second thought... I did find this book within the ruins of the tower. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~~ THEN REPLY #7771 /* ~I'll remember that. Before I go, I would like to purchase some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7772 /* ~I'll remember that. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.0
  SAY #7697 /* ~I appreciate your interest. If, by some miracle, you find this lost elven outpost and happen upon any materials regarding mythals, please deliver them to me here. I am willing to pay a handsome reward for such a service.~ */
  IF ~~ THEN REPLY #7771 /* ~I'll remember that. Before I go, I would like to purchase some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7772 /* ~I'll remember that. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 0.2 2.2
  SAY #7699 /* ~Well, as you can see, my private study here isn't much of an attraction. But I'm sure there are plenty of other interesting sites to see in Kuldahar. You'd best hurry along if you wish to see them all.~ */
  IF ~~ THEN REPLY #7775 /* ~Before I go... I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #7776 /* ~Before I go... I am interested in purchasing some spells.~ */ GOTO 14
  IF ~~ THEN REPLY #7733 /* ~Very well. Then I shall disturb you no further. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 22 20 30 29 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 18 // from:
  SAY #7703 /* ~Ah, the would-be saviors of Kuldahar have returned. I'm pleased to see you haven't gotten yourselves killed yet. What can I do for you today?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("misc01")
Global("CDOrrickWuff","MYAREA",0)
~ THEN REPLY #40587 /* ~Mirek mentioned you may be able to do something with these winter wolf pelts.~ */ GOTO 31
  IF ~  PartyHasItem("beetshld")
Global("CDOrrickShield","MYAREA",1)
~ THEN REPLY #40229 /* ~You mentioned upgrading the rhino beetle shield before. What's involved with that?~ */ GOTO 25
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("yeti")
Global("CDOrrickYeti","MYAREA",0)
~ THEN REPLY #40588 /* ~Mirek mentioned you may be able to do something with these yeti pelts.~ */ GOTO 33
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 22 20 30 29 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 19 // from:
  SAY #7705 /* ~Welcome back. I've been hearing some nasty rumors that you might have been involved in some, shall we say, *questionable* activities here in town. Something about murder, was it? Don't worry... I'm not about to turn you in or any such nonsense. After all, your business is no concern of mine. So, what can I do for you today?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("misc01")
Global("CDOrrickWuff","MYAREA",0)
~ THEN REPLY #40587 /* ~Mirek mentioned you may be able to do something with these winter wolf pelts.~ */ GOTO 31
  IF ~  PartyHasItem("beetshld")
Global("CDOrrickShield","MYAREA",1)
~ THEN REPLY #40229 /* ~You mentioned upgrading the rhino beetle shield before. What's involved with that?~ */ GOTO 25
  IF ~  Global("CDPelts","GLOBAL",1)
PartyHasItem("yeti")
Global("CDOrrickYeti","MYAREA",0)
~ THEN REPLY #40588 /* ~Mirek mentioned you may be able to do something with these yeti pelts.~ */ GOTO 33
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 30 29 even though they appear after this state */
~  Global("CDOrrickShield","MYAREA",0)
PartyHasItem("beetshld")
~ THEN BEGIN 20 // from:
  SAY #40217 /* ~Is that a shield made from a rhino beetle? It's a very tough material, and I've read that it takes to enchantments quite well.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #40218 /* ~I could enhance it further for you, if you wish.~ */
  IF ~~ THEN REPLY #40219 /* ~What's involved with upgrading the shield?~ */ DO ~SetGlobal("CDOrrickShield","MYAREA",1)
~ GOTO 25
  IF ~~ THEN REPLY #40220 /* ~Perhaps later.~ */ DO ~SetGlobal("CDOrrickShield","MYAREA",1)
~ GOTO 24
END

IF WEIGHT #4 /* Triggers after states #: 30 29 even though they appear after this state */
~  Global("CDOrrickShield","MYAREA",2)
GlobalTimerExpired("CDOrrickShieldTimer","MYAREA")
~ THEN BEGIN 22 // from:
  SAY #40227 /* ~Welcome back, travelers. I have your new shield ready. I laid in several enchantments to make it much tougher.~ */
  IF ~~ THEN DO ~GiveItemCreate("orrshld",LastTalkedToBy,0,0,0)
SetGlobal("CDOrrickShield","MYAREA",3)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #40228 /* ~Is there anything else I can do for you?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1 26.1 27.1
  SAY #40221 /* ~If you change your mind, let me know. Is there anything else I can do for you?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 0.4 2.4 18.7 19.7 21.0 38.7
  SAY #40222 /* ~It will take a few days to lay in the proper enchantments, and the materials are fairly expensive.~ */
  IF ~  Global("Orrick_Quest","GLOBAL",4)
~ THEN GOTO 26
  IF ~  !Global("Orrick_Quest","GLOBAL",4)
~ THEN GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #40223 /* ~Since you brought me this excellent tome on mythals, I'm willing to waive most of the cost. Let's say 15,000 gold.~ */
  IF ~  PartyGoldGT(14999)
~ THEN REPLY #40225 /* ~You have yourself a deal.~ */ DO ~TakePartyGold(15000)
TakePartyItem("beetshld")
DestroyItem("beetshld")
SetGlobal("CDOrrickShield","MYAREA",2)
SetGlobalTimer("CDOrrickShieldTimer","MYAREA",THREE_DAYS)
~ GOTO 28
  IF ~~ THEN REPLY #40220 /* ~Perhaps later.~ */ GOTO 24
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #40224 /* ~For materials and time, it'll cost 30,000 gold.~ */
  IF ~  PartyGoldGT(29999)
~ THEN REPLY #40225 /* ~You have yourself a deal.~ */ DO ~TakePartyGold(30000)
TakePartyItem("beetshld")
DestroyItem("beetshld")
SetGlobal("CDOrrickShield","MYAREA",2)
SetGlobalTimer("CDOrrickShieldTimer","MYAREA",THREE_DAYS)
~ GOTO 28
  IF ~~ THEN REPLY #40220 /* ~Perhaps later.~ */ GOTO 24
END

IF ~~ THEN BEGIN 28 // from: 26.0 27.0
  SAY #40226 /* ~Excellent. Come back in three days and the shield will be ready. Can I help you with anything else?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #1 ~  Global("CDOrrickWuff","MYAREA",1)
GlobalTimerExpired("CDOrrickWuffTimer","MYAREA")
~ THEN BEGIN 29 // from:
  SAY #40584 /* ~Welcome back. I have your cloak ready, though I had forgotten how much I hate working with fur. I hope you enjoy it, for I will not be making another.~ */
  IF ~~ THEN DO ~GiveItemCreate("cdwuff",LastTalkedToBy,0,0,0)
SetGlobal("CDOrrickWuff","MYAREA",2)
~ GOTO 38
  IF ~  Global("CDOrrickYeti","MYAREA",1)
GlobalTimerExpired("CDOrrickYetiTimer","MYAREA")
~ THEN DO ~GiveItemCreate("cdwuff",LastTalkedToBy,0,0,0)
SetGlobal("CDOrrickWuff","MYAREA",2)
~ GOTO 30
END

IF WEIGHT #2 ~  Global("CDOrrickYeti","MYAREA",1)
GlobalTimerExpired("CDOrrickYetiTimer","MYAREA")
~ THEN BEGIN 30 // from: 29.1
  SAY #40585 /* ~From the reek, you can probably tell your yeti hide armor is ready. It will take many months for the smell to leave, and I will not be working with any more yeti pelts.~ */
  IF ~~ THEN DO ~GiveItemCreate("cdharmor",LastTalkedToBy,0,0,0)
SetGlobal("CDOrrickYeti","MYAREA",2)
~ GOTO 38
END

IF ~~ THEN BEGIN 31 // from: 0.5 2.5 18.6 19.6 35.1
  SAY #40591 /* ~The pelts can be sewn together into a cloak. With a few cantrips, we can preserve some of the winter wolf's natural protections in the cloak.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #40592 /* ~But it takes a lot of raw material and work. I'd need at least five pelts and 3500 gold.~ */
  IF ~  NumItemsPartyGT("misc01",4)
PartyGoldGT(3499)
~ THEN REPLY #40593 /* ~That sounds great. Let's do it.~ */ DO ~TakePartyGold(3500)
TakePartyItem("misc01")
TakePartyItem("misc01")
TakePartyItem("misc01")
TakePartyItem("misc01")
TakePartyItem("misc01")
SetGlobal("CDOrrickWuff","MYAREA",1)
SetGlobalTimer("CDOrrickWuffTimer","MYAREA",ONE_DAY)
~ GOTO 36
  IF ~  PartyHasItem("yeti")
~ THEN REPLY #40590 /* ~What about yeti pelts?~ */ GOTO 33
  IF ~~ THEN REPLY #40594 /* ~No, I don't think I'm interested.~ */ GOTO 38
END

IF ~~ THEN BEGIN 33 // from: 0.6 2.6 18.8 19.8 32.1
  SAY #40595 /* ~Yeti pelts are not the best of materials to work with, but Conlan and myself may be able to make some hide armor out of them.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #40596 /* ~It's a bit tougher and stiffer than leather. I'll be able to lay some enchantments into the materials as they cure.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #40597 /* ~It'll take a lot of material, though, and some pricey spell components. We'll probably need 10 pelts and, oh, 2500 gold.~ */
  IF ~  NumItemsPartyGT("yeti",9)
PartyGoldGT(2499)
~ THEN REPLY #40593 /* ~That sounds great. Let's do it.~ */ DO ~TakePartyGold(2500)
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
TakePartyItem("yeti")
SetGlobal("CDOrrickYeti","MYAREA",1)
SetGlobalTimer("CDOrrickYetiTimer","MYAREA",THREE_DAYS)
~ GOTO 37
  IF ~  PartyHasItem("misc01")
~ THEN REPLY #40589 /* ~How about winter wolf pelts?~ */ GOTO 31
  IF ~~ THEN REPLY #40594 /* ~No, I don't think I'm interested.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 32.0
  SAY #40598 /* ~Excellent. I shall send these to the seamstress straightaway. Come back in a day or so and I'll have your cloak ready.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 35.0
  SAY #40599 /* ~Very well. I'll go and talk with Conlan about making some armor and enchanting it. Return in three days or so.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 29.0 30.0 32.2 35.2 36.0 37.0
  SAY #40600 /* ~Can I help you with anything else?~ */
  IF ~  Global("Orrick_Help","GLOBAL",0)
~ THEN REPLY #7706 /* ~I would like to ask you some questions about disturbances in the pass.~ */ DO ~SetGlobal("Orrick_Help","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Orrick_Quest","GLOBAL",0)
~ THEN REPLY #7786 /* ~Nice study you have here. Mind if I ask what it is you are studying?~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",1)
~ GOTO 8
  IF ~  PartyHasItem("bookmyt")
!Global("Orrick_Quest","GLOBAL",4)
!Global("Orrick_Quest","GLOBAL",4)
~ THEN REPLY #7709 /* ~I found this book in a ruined elven tower not far from here. Perhaps you might find it useful.~ */ DO ~TakePartyItem("bookmyt")
SetGlobal("Orrick_Quest","GLOBAL",4)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,6256)
~ GOTO 13
  IF ~  Global("Orrick_Quest","GLOBAL",2)
Global("AR5000_Visited","GLOBAL",1)
!PartyHasItem("bookmyt")
~ THEN REPLY #7758 /* ~I believe I've been to the elven outpost you're looking for. It is a ruined tower that lies deep in the mountains south of Kuldahar.~ */ DO ~SetGlobal("Orrick_Quest","GLOBAL",3)
~ GOTO 11
  IF ~~ THEN REPLY #7707 /* ~I am interested in purchasing some spells.~ */ GOTO 14
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
GlobalLT("Orrick_Quest","GLOBAL",3)
~ THEN REPLY #7795 /* ~Tell me again... what is it you are studying?~ */ GOTO 8
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
  IF ~  PartyHasItem("beetshld")
Global("CDOrrickShield","MYAREA",1)
~ THEN REPLY #40229 /* ~You mentioned upgrading the rhino beetle shield before. What's involved with that?~ */ GOTO 25
END
