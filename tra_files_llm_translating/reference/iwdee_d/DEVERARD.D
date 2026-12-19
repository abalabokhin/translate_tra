// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEVERARD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEVERARD~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from: 2.0 4.1 5.1 6.4 7.1 8.1 9.1 10.2 11.1 12.2 13.1 14.4 15.2 16.1 17.0 18.1 19.1 20.1 21.1 39.2 42.1 43.1
  SAY #486 /* ~You are free to ask, traveler. I promise no answers.~ [EVER_01] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40789 /* ~I have come to pay my respects to Tempus, though Easthaven seems far removed from any battles. ~ */ GOTO 41
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #487 /* ~Tempus is the god of war, is he not?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #488 /* ~I come to show respect to your god and his worshippers, Everard. Still, there is not much battle to be had here in Easthaven, I hope?~ */ GOTO 4
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #489 /* ~Tempus is the god of war. Easthaven seems far removed from any battles.~ */ GOTO 4
  IF ~  Global("Jered_Stone","GLOBAL",1)
~ THEN REPLY #490 /* ~Accalia told me to ask you about "Jerrod's Stone." She said it has something to do with one of your holy days.~ */ GOTO 9
  IF ~  GlobalGT("Jered_Stone","GLOBAL",1)
~ THEN REPLY #491 /* ~I wished to hear the tale of Jerrod's Stone again.~ */ GOTO 9
  IF ~~ THEN REPLY #492 /* ~You carry the scars of war, Everard. Were you wounded in battle?~ */ GOTO 5
  IF ~~ THEN REPLY #493 /* ~Do you know anything about the expedition that Hrothgar's putting together?~ */ DO ~SetGlobal("Know_Messenger","GLOBAL",1)
~ GOTO 18
  IF ~  Global("Know_Messenger","GLOBAL",1)
~ THEN REPLY #494 /* ~I heard there was a messenger who came to the temple from Kuldahar.~ */ GOTO 19
  IF ~~ THEN REPLY #17770 /* ~What's that glyph-covered door beneath the statue?~ */ GOTO 39
  IF ~~ THEN REPLY #495 /* ~I was wondering if we might pay our respects to the temple... and perhaps receive some healing.~ */ DO ~StartStore("EHTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #496 /* ~Never mind. I have intruded. Farewell.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 2 23 22 40 30 32 36 even though they appear after this state */
~  Global("Know_Everard","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #497 /* ~[Suspicious]Hmm. Hrothgar mentioned there were strangers in town. [Slight attack to words]What is it you want?~ [EVER_02] */
  IF ~~ THEN REPLY #498 /* ~I am <GABBER>. Are you the high priest of this temple?~ */ DO ~SetGlobal("Know_Everard","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #496 /* ~Never mind. I have intruded. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 23 22 40 30 32 36 even though they appear after this state */
~  GlobalGT("Know_Everard","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #507 /* ~[Not pleased to see party]Your journey has brought you to this temple again. What is it you want?~ [EVER_03] */
  IF ~~ THEN REPLY #508 /* ~I had some questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #495 /* ~I was wondering if we might pay our respects to the temple... and perhaps receive some healing.~ */ DO ~StartStore("EHTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #496 /* ~Never mind. I have intruded. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #511 /* ~Yes. I am Everard... [mentally has to remind himself he has a title]Everard of Tempus, Battle-Priest of the Lord of Battles. What brings you here?~ [EVER_04] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40789 /* ~I have come to pay my respects to Tempus, though Easthaven seems far removed from any battles. ~ */ GOTO 41
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #487 /* ~Tempus is the god of war, is he not?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #488 /* ~I come to show respect to your god and his worshippers, Everard. Still, there is not much battle to be had here in Easthaven, I hope?~ */ GOTO 4
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #489 /* ~Tempus is the god of war. Easthaven seems far removed from any battles.~ */ GOTO 4
  IF ~  Global("Jered_Stone","GLOBAL",1)
~ THEN REPLY #490 /* ~Accalia told me to ask you about "Jerrod's Stone." She said it has something to do with one of your holy days.~ */ GOTO 9
  IF ~  GlobalGT("Jered_Stone","GLOBAL",1)
~ THEN REPLY #491 /* ~I wished to hear the tale of Jerrod's Stone again.~ */ GOTO 9
  IF ~~ THEN REPLY #492 /* ~You carry the scars of war, Everard. Were you wounded in battle?~ */ GOTO 5
  IF ~~ THEN REPLY #493 /* ~Do you know anything about the expedition that Hrothgar's putting together?~ */ DO ~SetGlobal("Know_Messenger","GLOBAL",1)
~ GOTO 18
  IF ~  Global("Know_Messenger","GLOBAL",1)
~ THEN REPLY #494 /* ~I heard there was a messenger who came to the temple from Kuldahar.~ */ GOTO 19
  IF ~~ THEN REPLY #17770 /* ~What's that glyph-covered door beneath the statue?~ */ GOTO 39
  IF ~~ THEN REPLY #495 /* ~I was wondering if we might pay our respects to the temple... and perhaps receive some healing.~ */ DO ~StartStore("EHTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #496 /* ~Never mind. I have intruded. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 0.2 0.3 3.1 3.2 3.3 41.0
  SAY #522 /* ~[Reprimanding]War is but *one* of Tempus's aspects. Warriors, true warriors, worship him as well.~ [EVER_05] */
  IF ~~ THEN REPLY #492 /* ~You carry the scars of war, Everard. Were you wounded in battle?~ */ GOTO 5
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #496 /* ~Never mind. I have intruded. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.6 3.6 4.0 21.0
  SAY #526 /* ~These eyes have seen battle, yes... and my skin bears the mark of swords and axes. That was long ago. [Resigned, slightly angry]Now my place is here.~ [EVER_06] */
  IF ~~ THEN REPLY #527 /* ~Why would you leave battle behind?~ */ GOTO 6
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #530 /* ~[Reprimanding, but spoken as if he's had to tell himself this many times as well]Because there are *many* ways one may serve one's god. I am of the Order of the Broken Blade. My [bitter]*duty* is to watch this place.~ [EVER_07] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40790 /* ~What holy site do you guard here?~ */ GOTO 42
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #531 /* ~Order of the Broken Blade?~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #532 /* ~Order of the Broken Blade? They guard areas sacred to Tempus, correct?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #532 /* ~Order of the Broken Blade? They guard areas sacred to Tempus, correct?~ */ GOTO 7
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1 6.2 6.3
  SAY #535 /* ~Yes. We are... [corrects self]were... warriors. Wounded in battle, our injuries now keep us far from the front lines. Still, we are fit to guard holy sites to our lord.~ [EVER_08] */
  IF ~~ THEN REPLY #536 /* ~This is a holy site?~ */ GOTO 8
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #539 /* ~It is sacred to *Tempus*, yes. It marks the field where the barbarian Jerrod gave up his life ages ago. He lies encased in stone beneath this temple.~ [EVER_09] */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",2)
~ GOTO 9
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.4 0.5 3.4 3.5 8.0 39.0 39.1 42.0
  SAY #543 /* ~Jerrod was a shaman who lived long ago. He brought unity to the northern tribes and led them to victory against the army of Arakon... at the cost of his life.~ [EVER_10] */
  IF ~~ THEN REPLY #544 /* ~How did he die?~ */ GOTO 10
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #547 /* ~Once Arakon saw his army routed by Jerrod and the northern tribes, he sought to bring the Hells to his aid. Arakon opened a gate to the Lower Planes.~ [EVER_11] */
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #548 /* ~But... demons? Arakon would have been damning himself.~ */ GOTO 11
  IF ~  !Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #549 /* ~He brought demons to the battlefield? The northern tribes would have been destroyed.~ */ GOTO 12
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #552 /* ~Arakon was an archmage. Storms moved at his word. Legions worshipped him as a god. Such men would rather damn themselves than admit defeat.~ [EVER_12] */
  IF ~~ THEN REPLY #554 /* ~But if Arakon summoned demons to the battlefield—then the northern tribes would have been destroyed.~ */ GOTO 12
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1 11.0
  SAY #557 /* ~I do not believe that. Jerrod did. It is said that Tempus himself appeared to Jerrod upon the battlefield, and Jerrod took that as a sign.~ [EVER_13] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40791 /* ~A vision of our lord is no small matter. That was a powerful sign Jerrod received.~ */ GOTO 13
  IF ~~ THEN REPLY #558 /* ~A sign to do what?~ */ GOTO 13
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1
  SAY #16051 /* ~Jerrod believed Tempus was calling him to sacrifice himself for his people to ensure victory. And so he cast his body into the portal, his blood fusing it to stone. It lies entombed beneath the temple to this day.~ [EVER_14] */
  IF ~~ THEN REPLY #16053 /* ~You don't sound like you agree with Jerrod's choice.~ */ GOTO 14
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #16056 /* ~[Bitter, frustrated]Jerrod had no *need* to sacrifice himself. Tempus's appearance was a test of faith, proof Jerrod's people had already won the field that day. Jerrod failed his god and died a *coward's* death.~ [EVER_15] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40792 /* ~The manifestations of Tempus are open to interpretation. Are you so sure that his death was not in v—~ */ GOTO 15
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #16057 /* ~Are you sure his death was in vain? Jerrod did seal the por—~ */ GOTO 15
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #16060 /* ~But Tempus is known to appear to warriors who can dictate the outcome of a battle. So perhaps Jerrod's death was not in v—~ */ GOTO 15
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #16060 /* ~But Tempus is known to appear to warriors who can dictate the outcome of a battle. So perhaps Jerrod's death was not in v—~ */ GOTO 15
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2 14.3
  SAY #16064 /* ~[Angry that anyone is showing sympathy for Jerrod's sacrifice]One dies for Tempus with a BLADE in one's hand, not by martyring oneself within the embrace of infernal magics! Jerrod's DUTY was to stand with his comrades, not cast himself to his death when the field was already theirs!~ [EVER_16] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #16065 /* ~His sacrifice may have prevented other deaths, Everard.~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",3)
AddJournalEntry(34233,INFO)
~ GOTO 43
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #16065 /* ~His sacrifice may have prevented other deaths, Everard.~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",3)
AddJournalEntry(34233,INFO)
~ GOTO 16
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #16068 /* ~[Slightly incredulous]Sacrifice? Let me say this of "sacrifice," *young* one. Then we shall speak of this no more. Sacrifice is a death that has meaning. When it is in vain, it is not sacrifice. It is a *waste*. [Calms down a little]*That* is the lesson of Jerrod's Stone.~ [EVER_17] */
  IF ~~ THEN REPLY #16069 /* ~And this stone is buried beneath the temple?~ */ GOTO 17
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 43.0
  SAY #16072 /* ~Aye, a great stone disk that holds Jerrod's corpse for eternity. And so I watch and guard it, in Tempus's name.~ [EVER_18] */
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.7 3.7
  SAY #16077 /* ~[Slight irritation because he's not going because he's wounded]I have heard of it, yes. A messenger from Kuldahar visited the temple not long ago, and it has spurred Hrothgar to see what is happening in the North.~ [EVER_19] */
  IF ~~ THEN REPLY #16078 /* ~A messenger?~ */ GOTO 19
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 0.8 3.8 18.0
  SAY #16083 /* ~Yes. A man from Kuldahar found his way to our door, and he was dead by morning. He claimed he was a messenger from the Archdruid of Kuldahar.~ [EVER_20] */
  IF ~~ THEN REPLY #16084 /* ~What did he want?~ */ DO ~AddJournalEntry(34113,QUEST)
~ GOTO 20
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #16087 /* ~[Slightly unsettled as he remembers messenger's last words]The man spoke of... disturbances in Kuldahar. [Slightly dismissive]His wounds prevented me from making any sense of his words—perhaps Hrothgar understood more than I, for he's preparing an expedition.~ [EVER_21] */
  IF ~~ THEN REPLY #16088 /* ~Are you going on this expedition?~ */ GOTO 21
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #16091 /* ~No, for my place is here. [Hints that he was not invited, but suspects it is because of his wounds]Were I invited, I would still not go—my injuries would only slow the expedition.~ [EVER_22] */
  IF ~~ THEN REPLY #16092 /* ~Your injuries... were you wounded in battle?~ */ GOTO 5
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 40 30 32 36 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Know_Everard","GLOBAL",0)
~ THEN BEGIN 22 // from:
  SAY #16095 /* ~You—who are you?~ [EVER_23] */
  IF ~~ THEN REPLY #16096 /* ~I am <GABBER>. Are you all right?~ */ GOTO 24
END

IF WEIGHT #5 /* Triggers after states #: 40 30 32 36 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
GlobalGT("Know_Everard","GLOBAL",0)
~ THEN BEGIN 23 // from:
  SAY #16097 /* ~[Wounded from torture]You—you have returned to Easthaven—I pray you are not too late.~ [EVER_24] */
  IF ~~ THEN REPLY #16098 /* ~Everard, are you all right?~ */ GOTO 26
  IF ~~ THEN REPLY #16099 /* ~Look, Everard—there's no time to talk. You need to gather your people and get far as you can from Easthaven. Now go.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.0
  SAY #16100 /* ~I... I am Everard. I was the priest of Tempus—the temple is the one that has become that... infernal ice tower.~ [EVER_25] */
  IF ~~ THEN REPLY #16101 /* ~Everard—this is very important. Do you know how I could get in?~ */ GOTO 26
  IF ~~ THEN REPLY #16102 /* ~Look, you need to gather your people and get far as you can from Easthaven. Now go.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.1 24.1
  SAY #16103 /* ~No! I can help you! The tower of ice, I—~ [EVER_26] */
  IF ~~ THEN REPLY #16104 /* ~Do you know how to get in?~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 23.0 24.0 25.0
  SAY #16105 /* ~Yes... I was brought into the tower by the giants... they sought to... [trying to shake off memory of torture]break me, force me to break the glyphs...~ [EVER_27] */
  IF ~  GlobalLT("Jered_Stone","GLOBAL",2)
~ THEN REPLY #16106 /* ~Glyphs to what?~ */ GOTO 27
  IF ~  GlobalGT("Jered_Stone","GLOBAL",1)
~ THEN REPLY #16107 /* ~Glyphs to wh...? Wait—the glyphs to *Jerrod's Stone*?~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #16108 /* ~Jerrod's Stone... it is a portal to the Hells. If they open it, then... we are all damned. Poquelin... his armies will number all the souls of hell. Faerûn will be destroyed...~ [EVER_28] */
  IF ~~ THEN REPLY #16110 /* ~Everard—I need to get into that tower.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #16111 /* ~Yes... if they open it, then... we are all damned. Poquelin... his armies will number all the souls of hell. All Faerûn will be destroyed...~ [EVER_29] */
  IF ~~ THEN REPLY #16110 /* ~Everard—I need to get into that tower.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 27.0 28.0 40.0
  SAY #16112 /* ~Let me... show you the sign. The ice gives way beneath a symbol... crossed hands, blood upon the wrists... with it, you should be able to open the tower. I will... follow later, if I can.~ [EVER_30] */
  IF ~  Global("Freed_Everard","GLOBAL",0)
~ THEN REPLY #16113 /* ~Very well. I will head to the tower, then.~ */ DO ~SetGlobal("Freed_Everard","GLOBAL",1)
AddXP2DA("Level_12_Average")
DisplayStringNoNameDlg(Myself,16142)
AddJournalEntry(34232,QUEST)
SetQuestDone(15470)
SetQuestDone(34188)
~ EXIT
  IF ~  GlobalGT("Freed_Everard","GLOBAL",0)
~ THEN REPLY #16113 /* ~Very well. I will head to the tower, then.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 32 36 even though they appear after this state */
~  Global("Freed_Everard","GLOBAL",1)
!Global("Everard_In_Temple","GLOBAL",0)
~ THEN BEGIN 30 // from:
  SAY #16114 /* ~You have found your way in, I see... I will attempt to open the passageway below to Jerrod's Stone, but these glyphs are born of Tempus himself. It may be beyond my power.~ [EVER_31] */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40793 /* ~We are both sworn to the Foehammer's service. With my aid, you are certain to succeed.~ */ GOTO 31
  IF ~~ THEN REPLY #16115 /* ~Is there anything we can do to help?~ */ GOTO 31
  IF ~~ THEN REPLY #16116 /* ~Then hurry, damn your hide! We don't have time to listen to your excuses!~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 30.1 30.2
  SAY #16117 /* ~[Slightly angry, urgent]If you would help, climb this tower. See if there is another way to Jerrod's Stone.~ [EVER_32] */
  IF ~~ THEN REPLY #16118 /* ~Very well. If we can find anything, we'll return.~ */ DO ~SetGlobal("Freed_Everard","GLOBAL",2)
AddJournalEntry(34220,QUEST)
SetQuestDone(34232)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 36 even though they appear after this state */
~  Global("Freed_Everard","GLOBAL",2)
!Global("Everard_In_Temple","GLOBAL",0)
~ THEN BEGIN 32 // from:
  SAY #16121 /* ~[Irritated, but determined]I am still trying to force the glyphs. [Slightly hopeful, but urgent]Have you found anything?~ [EVER_33] */
  IF ~  Global("Darkside","GLOBAL",1)
~ THEN REPLY #16122 /* ~Why, yes... we discovered the crystal shard on one of the upper levels. We made an arrangement with it. It asked us to perform a simple murder to seal our bargain.~ */ GOTO 33
  IF ~~ THEN REPLY #16123 /* ~No, but I was wondering if perhaps we could receive some healing.~ */ DO ~StartStore("EDTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21334 /* ~Not yet—we're still searching.~ */ GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #16124 /* ~What are you talking about?! Bargain? Wh—~ [EVER_34] */
  IF ~~ THEN REPLY #16125 /* ~It would be far better to show you. Prepare to die, Everard.~ */ DO ~Enemy()
AddJournalEntry(34218,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.2
  SAY #16126 /* ~[Commanding voice, some strength coming back]Keep looking, then. There's nothing you can do to help me here.~ [EVER_35] */
  IF ~~ THEN REPLY #16127 /* ~Very well. If we can find anything, we'll return.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #16128 /* ~[Stern, interrupting demon's rant]Hold, Poquelin. It will take more than boasting to bring you victory this day.~ [EVER_36] */
  IF ~~ THEN REPLY #16129 /* ~Everard?~ */ DO ~StartCutSceneMode()
StartCutScene("eeEndCt2")
~ EXIT
END

IF WEIGHT #0 ~  Global("End_Portal","GLOBAL",1)
~ THEN BEGIN 36 // from:
  SAY #16130 /* ~[Slightly in awe, almost ignoring Belhifet and the party]Jerrod's Stone. I—have never seen it.~ [EVER_37] */
  IF ~~ THEN REPLY #16131 /* ~Everard? How did you get here?~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #16132 /* ~[Still in awe of portal]The glyphs. They dissolved once I felt Tempus within me, calling me to battle. I know now what I must do—[further realization]what Jerrod had to do.~ [EVER_38] */
  IF ~  GlobalLT("Jered_Stone","GLOBAL",2)
~ THEN REPLY #11452 /* ~What are you talking about?~ */ GOTO 38
  IF ~  GlobalGT("Jered_Stone","GLOBAL",1)
~ THEN REPLY #16134 /* ~Everard, don't; there *must* be another way. The tale of Jerrod's Stone doesn't mean th—~ */ GOTO 38
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40794 /* ~This is your purpose here, isn't it? To fulfill Tempus's will. I see it clearly now.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.1 37.2
  SAY #16135 /* ~[Calm, at peace, bitterness gone.]The tale of Jerrod's Stone is a lesson in sacrifice. Sacrificing oneself so that others might live—that was Jerrod's choice. It has taken me a long time, too long, to realize the nobility in such a gesture.~ [EVER_39] */
  IF ~~ THEN REPLY #16136 /* ~Everard, stop—what are you doing?~ */ DO ~SetGlobal("Freed_Everard","GLOBAL",3)
SaveLocation("LOCALS","#saved_loc",[608.383])
StartCutSceneMode()
StartCutScene("eeEndCt3")
~ EXIT
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40795 /* ~Do what you must, brother. I will witness your sacrifice.~ */ DO ~SetGlobal("Freed_Everard","GLOBAL",3)
SaveLocation("LOCALS","#saved_loc",[608.383])
StartCutSceneMode()
StartCutScene("eeEndCt3")
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 0.9 3.9
  SAY #17763 /* ~[Matter-of-fact, as if the portal is like a vase in the room]The door leads beneath the temple to the site of Jerrod's Stone. It was sealed with glyphs of Tempus to prevent entry long ago.~ [EVER_40] */
  IF ~  GlobalLT("Jered_Stone","GLOBAL",3)
~ THEN REPLY #17764 /* ~Jerrod's Stone?~ */ GOTO 9
  IF ~  GlobalGT("Jered_Stone","GLOBAL",2)
~ THEN REPLY #17765 /* ~Can you tell me the tale of Jerrod's Stone again?~ */ GOTO 9
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #3 ~  GlobalGT("Know_Balance","GLOBAL",0)
GlobalGT("Freed_Everard","GLOBAL",0)
Global("Everard_In_Temple","GLOBAL",0)
~ THEN BEGIN 40 // from:
  SAY #16097 /* ~[Wounded from torture]You—you have returned to Easthaven—I pray you are not too late.~ [EVER_24] */
  IF ~~ THEN REPLY #21329 /* ~Everard—what's the symbol for getting into the tower again?~ */ GOTO 29
  IF ~~ THEN REPLY #21330 /* ~I was wondering if perhaps we could receive some healing.~ */ DO ~StartStore("EDTemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21335 /* ~I hope not, either. I'll make my way to the tower soon.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 0.0 3.0
  SAY #40796 /* ~You should know Tempus better, initiate.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 42 // from: 6.0
  SAY #40797 /* ~This temple marks the field where the barbarian Jerrod gave up his life ages ago. He lies encased in stone beneath this temple.~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",2)
~ GOTO 9
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 15.0
  SAY #40798 /* ~Sacrifice? Let me say this of "sacrifice," *initiate*. Then we shall speak of this no more. Sacrifice is a death that has meaning. When it is in vain, it is not sacrifice. It is a *waste*. *That* is the lesson of Jerrod's Stone, not what your… misguided teachers have told you before.~ [EVER_41] */
  IF ~~ THEN REPLY #16069 /* ~And this stone is buried beneath the temple?~ */ GOTO 17
  IF ~~ THEN REPLY #524 /* ~I see. I had some other questions I wished to ask you.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END
