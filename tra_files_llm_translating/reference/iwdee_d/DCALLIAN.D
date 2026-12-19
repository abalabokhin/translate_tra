// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCALLIAN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCALLIAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 9 12 11 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4393 /* ~Greetings, friend. You are welcome in the House of the Bleeding Rose. May the healing hands of Ilmater lift your burdens and set your tortured soul at ease.~ */
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #4394 /* ~Sister Calliana, I presume? I was told you could provide the services of a healer.~ */ GOTO 1
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #4395 /* ~Greetings. I seek the services of a healer.~ */ DO ~SetGlobal("Know_Calliana","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #4396 /* ~Uh... never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 9.0
  SAY #34532 /* ~You have been informed correctly. As acting head of this temple, it is my privilege to bestow whatever aid I can upon those in need—no small task I might add, what with all the troubles that plague this town of late.~ */
  IF ~  Global("SPRITE_IS_DEADYxunomei","GLOBAL",0)
~ THEN REPLY #34533 /* ~Acting head of this temple? Who is normally in charge?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
AddJournalEntry(2028,INFO)
~ GOTO 3
  IF ~  GlobalGT("SPRITE_IS_DEADYxunomei","GLOBAL",0)
Global("SPRITE_IS_DEADEgenia","GLOBAL",0)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN REPLY #34534 /* ~Tell me, Sister, what manner of trouble plagues Kuldahar?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
~ GOTO 10
  IF ~  Global("SPRITE_IS_DEADYxunomei","GLOBAL",0)
~ THEN REPLY #34534 /* ~Tell me, Sister, what manner of trouble plagues Kuldahar?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #4400 /* ~Very well. What aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 7.0 7.1 9.1 11.1
  SAY #4401 /* ~Then step forward and offer your pain to the One Who Endures All. I am Revered Sister Calliana. As acting head of this temple, it is my privilege to bestow whatever aid I can upon those in need—no small task I might add, what with all the troubles that plague this town of late.~ */
  IF ~  !Global("Egenia_Talked","GLOBAL",1)
Global("SPRITE_IS_DEADYxunomei","GLOBAL",0)
~ THEN REPLY #34533 /* ~Acting head of this temple? Who is normally in charge?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
AddJournalEntry(2028,INFO)
~ GOTO 3
  IF ~  GlobalGT("SPRITE_IS_DEADYxunomei","GLOBAL",0)
Global("SPRITE_IS_DEADEgenia","GLOBAL",0)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN REPLY #34534 /* ~Tell me, Sister, what manner of trouble plagues Kuldahar?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
~ GOTO 10
  IF ~  !Global("Egenia_Talked","GLOBAL",1)
Global("SPRITE_IS_DEADYxunomei","GLOBAL",0)
~ THEN REPLY #34534 /* ~Tell me, Sister, what manner of trouble plagues Kuldahar?~ */ DO ~SetGlobal("Know_Egenia","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #4400 /* ~Very well. What aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #4407 /* ~Up until a few weeks ago, Revered Mother Egenia presided over this house. Alas, she, like so many others in town, has gone missing and is presumed dead. Being the next highest-ranking member of the clergy, I have assumed the duties of the head of this temple until either she or Revered Brother Poquelin returns.~ */
  IF ~~ THEN REPLY #4408 /* ~You mean to tell me your head priest was abducted?~ */ GOTO 5
  IF ~~ THEN REPLY #4412 /* ~Revered Brother Poquelin? Who is he?~ */ DO ~SetGlobal("Know_Poquelin","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #4413 /* ~Fascinating. Now about that healing... what aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4414 /* ~Interesting. Well, I best be off now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.2
  SAY #4415 /* ~Evil has cast its shadow upon this land; even the weather seems to have been affected by its presence. The source of this evil is unknown to me, but its touch can be felt everywhere. Several townspeople have mysteriously disappeared, including our former head priest, Revered Mother Egenia. Being the next highest-ranking member of the clergy, I have assumed the duties of the head of this temple until either she or Revered Brother Poquelin returns.~ */
  IF ~~ THEN REPLY #4408 /* ~You mean to tell me your head priest was abducted?~ */ GOTO 5
  IF ~~ THEN REPLY #4412 /* ~Revered Brother Poquelin? Who is he?~ */ DO ~SetGlobal("Know_Poquelin","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #4413 /* ~Fascinating. Now about that healing... what aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4414 /* ~Interesting. Well, I best be off now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #4420 /* ~Perhaps. We're not quite sure. She grew tired of standing by while the people around us were being snatched up in the night. So she decided to hold a midnight vigil on the outskirts of town in hopes that she too might share in the suffering of those taken. That was the last we saw of her. Her fate remains a mystery.~ */
  IF ~~ THEN REPLY #4421 /* ~You mentioned a Revered Brother Poquelin? Who is he?~ */ DO ~SetGlobal("Know_Poquelin","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #4413 /* ~Fascinating. Now about that healing... what aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4414 /* ~Interesting. Well, I best be off now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1 4.1 5.0 8.0 9.2 10.0
  SAY #4424 /* ~Revered Brother Poquelin is a visiting senior priest of Ilmater. He passed through Kuldahar several days ago on a pilgrimage to the Monastery of the Weeping Lilac in Bryn Shander. He traveled quite a ways, all the way from... from Cormyr, I believe is what he said. He must be from those distant regions, for he bore a holy symbol of Ilmater that was unfamiliar to me. In any case, he promised to return with aid once he reached Bryn Shander. I hope he is all right.~ */
  IF ~~ THEN REPLY #4413 /* ~Fascinating. Now about that healing... what aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4414 /* ~Interesting. Well, I best be off now. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 9 12 11 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Know_Egenia","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #4428 /* ~You have returned, friend. How may the faithful of Ilmater serve you?~ */
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #4395 /* ~Greetings. I seek the services of a healer.~ */ DO ~SetGlobal("Know_Calliana","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #4430 /* ~Greetings, Sister Calliana. I am in need of healing.~ */ GOTO 2
  IF ~~ THEN REPLY #4431 /* ~Uh... never mind. Farewell.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 12 11 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Know_Egenia","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #4432 /* ~You have returned, friend. There still has been no word from either Revered Mother Egenia or Revered Brother Poquelin. Until they return, I am at your service.~ */
  IF ~  Global("Know_Poquelin","GLOBAL",0)
~ THEN REPLY #4421 /* ~You mentioned a Revered Brother Poquelin? Who is he?~ */ DO ~SetGlobal("Know_Poquelin","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Know_Poquelin","GLOBAL",1)
~ THEN REPLY #4400 /* ~Very well. What aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4435 /* ~Just checking. Farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 12 11 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADYxunomei","GLOBAL",0)
Global("SPRITE_IS_DEADEgenia","GLOBAL",0)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 9 // from:
  SAY #17772 /* ~You are the ones who restored Revered Mother Egenia to us. For that, we thank you. How may the faithful of Ilmater serve you?~ */
  IF ~  Global("Know_Calliana","GLOBAL",1)
~ THEN REPLY #4394 /* ~Sister Calliana, I presume? I was told you could provide the services of a healer.~ */ GOTO 1
  IF ~  Global("Know_Calliana","GLOBAL",0)
~ THEN REPLY #4395 /* ~Greetings. I seek the services of a healer.~ */ DO ~SetGlobal("Know_Calliana","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Poquelin","GLOBAL",1)
~ THEN REPLY #17774 /* ~Before, you mentioned a Revered Brother Poquelin. Who is he?~ */ GOTO 6
  IF ~~ THEN REPLY #4435 /* ~Just checking. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1 2.1
  SAY #17779 /* ~Evil has cast its shadow upon this land; even the weather seems to have been affected by its presence. The source of this evil is unknown to me, but its touch can be felt everywhere. Although you have restored Revered Mother Egenia to us, several townspeople are still missing, including Revered Brother Poquelin.~ */
  IF ~~ THEN REPLY #4412 /* ~Revered Brother Poquelin? Who is he?~ */ DO ~SetGlobal("Know_Poquelin","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #4413 /* ~Fascinating. Now about that healing... what aid can you offer?~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4414 /* ~Interesting. Well, I best be off now. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("Voice_Quest","GLOBAL",2)
PartyHasItem("VoiceBn")
~ THEN BEGIN 11 // from:
  SAY #17782 /* ~Welcome to the house of the Bleeding Rose, traveler. There is... something familiar about you. It is as though I have seen you in a dream. Perhaps Ilmater foretold your arrival.~ */
  IF ~~ THEN REPLY #17783 /* ~I believe I have something for you. A cursed paladin in Dorn's Deep recently asked me to bring his mortal remains to a temple of the Trinity for proper burial. I helped end his curse, but he wanted to ensure that he would find rest on consecrated ground.~ */ DO ~SetGlobal("Voice_Quest","GLOBAL",3)
TakePartyItem("VoiceBn")
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,17341)
EraseJournalEntry(34245)
EraseJournalEntry(40931)
AddJournalEntry(34205,QUEST_DONE)
~ GOTO 13
  IF ~~ THEN REPLY #4395 /* ~Greetings. I seek the services of a healer.~ */ GOTO 2
  IF ~~ THEN REPLY #620 /* ~Sorry to disturb you. Farewell.~ */ EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedToGT(0)
Global("Voice_Quest","GLOBAL",2)
PartyHasItem("VoiceBn")
~ THEN BEGIN 12 // from:
  SAY #17786 /* ~I welcome you back to the house of the Bleeding Rose, traveler. In my sleep, I have had visions of you in dreadful places. I am glad to see that you are intact.~ */
  IF ~~ THEN REPLY #17783 /* ~I believe I have something for you. A cursed paladin in Dorn's Deep recently asked me to bring his mortal remains to a temple of the Trinity for proper burial. I helped end his curse, but he wanted to ensure that he would find rest on consecrated ground.~ */ DO ~SetGlobal("Voice_Quest","GLOBAL",3)
TakePartyItem("VoiceBn")
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,17341)
EraseJournalEntry(34245)
EraseJournalEntry(40931)
AddJournalEntry(34205,QUEST_DONE)
~ GOTO 13
  IF ~~ THEN REPLY #4430 /* ~Greetings, Sister Calliana. I am in need of healing.~ */ DO ~StartStore("KUTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #4396 /* ~Uh... never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #17788 /* ~Yes... yes. I can sense the truth of your words. I had heard the tales of a phantom Tormish paladin, but I thought they were only stories. If the legends are correct, you have done our church a great service. Torm, Tyr, and Ilmater are brothers in righteousness. We will inter this holy warrior's remains with pride.~ */
  IF ~~ THEN DO ~GiveItemCreate("Glory",LastTalkedToBy,0,0,0)
~ GOTO 14
  IF ~  OR(4)
Class(LastTalkedToBy,BARD_ALL)
Class(LastTalkedToBy,DRUID_ALL)
Class(LastTalkedToBy,RANGER_ALL)
Class(LastTalkedToBy,MONK)
~ THEN DO ~GiveItemCreate("ClckBS",LastTalkedToBy,0,0,0)
~ GOTO 14
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN DO ~GiveItemCreate("RobeAng",LastTalkedToBy,0,0,0)
~ GOTO 14
  IF ~  Class(LastTalkedToBy,THIEF_ALL)
~ THEN DO ~GiveItemCreate("ArmPen",LastTalkedToBy,0,0,0)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2 13.3
  SAY #17790 /* ~Please accept a gift on behalf of the church of Ilmater. You have suffered long and hard in your quest to vanquish the evil that threatens us. If you are pure of heart, this will aid you in your struggles to come.~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #17792 /* ~I am glad that I could be of service.~ */ EXIT
  IF ~  OR(3)
Class(LastTalkedToBy,FIGHTER)
Class(LastTalkedToBy,MONK)
Class(LastTalkedToBy,RANGER)
~ THEN REPLY #17793 /* ~It was nothing, really.~ */ EXIT
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #17795 /* ~Sure.~ */ EXIT
  IF ~  Class(LastTalkedToBy,THIEF_ALL)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #17795 /* ~Sure.~ */ EXIT
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #17798 /* ~Certainly.~ */ EXIT
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #17800 /* ~Good.~ */ EXIT
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
~ THEN REPLY #17803 /* ~I understand.~ */ EXIT
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,THIEF_ALL)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #17807 /* ~My work here is finished.~ */ EXIT
END
