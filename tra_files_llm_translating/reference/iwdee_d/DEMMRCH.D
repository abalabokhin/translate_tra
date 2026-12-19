// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEMMRCH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEMMRCH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25839 /* ~Well met, strangers. What can I do for you?~ */
  IF ~  Global("Know_Emmerich","GLOBAL",1)
~ THEN REPLY #25898 /* ~So you're Emmerich? We've heard much about you.~ */ GOTO 1
  IF ~  Global("Know_Emmerich","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #25900 /* ~We are seeking information. Perhaps you could answer a few questions for us?~ */ GOTO 3
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #25840 /* ~Then you have me at a disadvantage, for I know nothing of you. Tell me, what business does a party of well-armed adventurers have out here in Lonelywood?~ */
  IF ~~ THEN REPLY #25902 /* ~We are here to prevent war between the barbarians and the Ten Towns.~ */ GOTO 2
  IF ~~ THEN REPLY #25900 /* ~We are seeking information. Perhaps you could answer a few questions for us?~ */ GOTO 3
  IF ~~ THEN REPLY #25906 /* ~I understand you're a bowyer. We've come to see your wares.~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25907 /* ~Our business is our own. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #25841 /* ~I see. No small task... even for an obviously experienced band such as yourselves. Nevertheless, your goal is a worthy one. If there is anything I can do to aid you, just ask.~ */
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ GOTO 3
  IF ~~ THEN REPLY #25909 /* ~Could we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 2.0 5.3 6.1 8.2 9.1 15.2 16.2 17.2 18.0 19.1 20.0 21.2 22.0 23.2 24.1
  SAY #25842 /* ~What do you want to know?~ */
  IF ~  Global("Werewolf_Encounter","GLOBAL",1)
GlobalLT("Emmerich_Quest","GLOBAL",2)
~ THEN REPLY #26009 /* ~We fought off a creature that was stalking the streets at night. We believe it was a werewolf, and that it is the one behind the murders in town.~ */ DO ~SetGlobal("Werewolf_Encounter","GLOBAL",2)
~ GOTO 29
  IF ~  Global("Know_Doogal_Story","GLOBAL",1)
GlobalLT("Emmerich_Quest","GLOBAL",2)
~ THEN REPLY #26011 /* ~We talked to Doogal about Dolan's murder. He told us that he witnessed the attack and tried to save his brother, but his dagger had no effect on the beast.~ */ DO ~SetGlobal("Know_Doogal_Story","GLOBAL",2)
SetGlobal("Emmerich_Quest","GLOBAL",1)
~ GOTO 26
  IF ~  Global("Know_Emmerich","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 4
  IF ~  Global("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #25916 /* ~We heard that one of the trappers in town was found dead in the forest. Do you know anything about it?~ */ GOTO 21
  IF ~  GlobalGT("Body_Count","GLOBAL",1)
GlobalLT("Emmerich_Quest","GLOBAL",2)
Global("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ THEN REPLY #25559 /* ~What can you tell us about the recent murders in town?~ */ GOTO 23
  IF ~  Global("Know_Wolf","GLOBAL",1)
~ THEN REPLY #25918 /* ~Tell me again about the wolf that attacked you.~ */ GOTO 11
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22304 /* ~What can you tell me of the barbarian threat?~ */ GOTO 17
  IF ~~ THEN REPLY #25705 /* ~We'd like to know more about the town of Lonelywood.~ */ GOTO 19
  IF ~~ THEN REPLY #25923 /* ~On second thought, we'd like to see what you have for sale.~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 3.2
  SAY #25843 /* ~My name is Emmerich Hawk. Who might you be?~ */
  IF ~~ THEN REPLY #25925 /* ~I am <GABBER>. Tell me, Emmerich, what is it you do for a living?~ */ GOTO 7
  IF ~~ THEN REPLY #286 /* ~Who I am is none of your concern.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 6.0 7.0
  SAY #25844 /* ~I am what you might call the "caretaker" of these woods. I keep an eye on the local hunters and loggers to make sure that they do not take more than the forest is willing to offer.~ */
  IF ~  !Class(LastTalkedToBy,RANGER_ALL)
!Class(LastTalkedToBy,DRUID)
!Class(LastTalkedToBy,FIGHTER_DRUID)
~ THEN REPLY #482 /* ~So, you're some kind of guardian of the forest?~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #25956 /* ~A noble calling, my friend. You have my word that we shall bring no harm to the forest—or to the people of this town.~ */ GOTO 16
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #25957 /* ~Your reverence for nature is commendable. I assure you, we have no intention of disturbing the balance of this forest.~ */ GOTO 16
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #25845 /* ~That may be. However, what you do in these woods *is* my concern. Tread lightly and take care to observe the laws of the forest, and we'll have no quarrel.~ */
  IF ~~ THEN REPLY #25964 /* ~Why do you care so much about the forest?~ */ GOTO 5
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #25846 /* ~I'm a bowyer by trade. I craft bows for trade with the few caravans that find their way up here to Lonelywood. It's not much, but it's an honest living. Besides, it allows me the freedom to pursue my true calling.~ */
  IF ~~ THEN REPLY #25967 /* ~And what is your true calling?~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 5.0 19.0
  SAY #25847 /* ~Guardian? Perhaps once I may have been worthy of such a role... before I lost the favor of the Forest Father. But now that he has taken his blessing from me, I am just another man that lives in the shadow of the forest.~ */
  IF ~~ THEN REPLY #478 /* ~Who is this Forest Father?~ */ GOTO 9
  IF ~~ THEN REPLY #476 /* ~Why have you fallen from his favor?~ */ GOTO 10
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0 16.0
  SAY #25848 /* ~The Forest Father is the eternal guardian of the forest. He is the god of all wild and untamed nature throughout Faerûn. Priests and druids of the realms call him Silvanus, though he is known by many names.~ */
  IF ~~ THEN REPLY #476 /* ~Why have you fallen from his favor?~ */ DO ~AddJournalEntry(25429,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #15022 /* ~Well, we'd best be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.0 16.1
  SAY #25849 /* ~Ever since the three brothers arrived in town, trapping in the forest has been out of control. Despite my best efforts, I have been unable to stop them. Now, the Forest Father is punishing me for my failure.~ */
  IF ~~ THEN REPLY #25975 /* ~What makes you say that?~ */ DO ~SetGlobal("Know_Wolf","GLOBAL",1)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 3.5 10.0 21.0 23.0
  SAY #25850 /* ~Three days ago, while walking in the woods, I encountered a great white wolf. Such beasts are very rare and are considered by some to be the sacred protectors of the forest.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #25851 /* ~In an instant, the wolf was upon me. I searched desperately for a way to escape, but the beast was relentless in its fury. Before I could react, it pounced on me, sinking its fangs deep into the exposed flesh just above my collar.~ */
  IF ~~ THEN REPLY #8578 /* ~What happened next?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #25852 /* ~The weight of the massive wolf had me pinned to the ground, but I somehow managed to wriggle my left arm free enough to slip the dagger from my boot. Just as the beast's powerful jaws began to tighten around my neck, I buried the dagger in its belly.~ */
  IF ~~ THEN REPLY #25977 /* ~Did you kill it?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #25853 /* ~No, but the cut was deep enough to save my life. The wounded beast ceased its attack and bounded away into the forest, leaving me barely conscious in a pool of my own blood.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #25854 /* ~I should've died that day... I know that now. The wolf was the manifestation of the Forest Father's vengeance. The fact that I survived has only served to anger him further. That is why he punishes me by denying his blessings.~ */
  IF ~  Global("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #483 /* ~Is it possible that the same wolf that attacked you is also responsible for Digby's murder?~ */ DO ~SetGlobal("Emmerich_Quest","GLOBAL",1)
AddJournalEntry(25431,QUEST)
~ GOTO 22
  IF ~  GlobalGT("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ THEN REPLY #506 /* ~Is it possible that the same wolf that attacked you is also responsible for the murders in town?~ */ DO ~SetGlobal("Emmerich_Quest","GLOBAL",1)
AddJournalEntry(25838,QUEST)
~ GOTO 24
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #15022 /* ~Well, we'd best be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 5.1 5.2
  SAY #25855 /* ~Good. And you can be sure that I'll hold you to your word. I may have lost the favor of the Forest Father, but I still am capable looking after the people of this town.~ */
  IF ~~ THEN REPLY #478 /* ~Who is this Forest Father?~ */ GOTO 9
  IF ~~ THEN REPLY #476 /* ~Why have you fallen from his favor?~ */ GOTO 10
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 3.6
  SAY #25856 /* ~For the past week or so, droves of barbarians have been spotted moving steadily southward towards the Ten Towns. It is much too late in the season for the tribes to be following the migration of the reindeer herd. I fear their presence here could only mean one thing... war.~ */
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 18
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
AddJournalEntry(25430,QUEST)
EraseJournalEntry(26298)
~ GOTO 18
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1
  SAY #25857 /* ~I've noticed that eastern edge of the forest has been unusually quiet these past few days, almost as if something has driven the animals out. If there is a barbarian camp out there, it probably lies somewhere to the east of the forest. Perhaps hidden upon the rocky shelves of Bremen's Run.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 3.7
  SAY #25858 /* ~Sorry, but I'm not really one for gossip. You see, I spend most of my time outside of town, looking after the forest.~ */
  IF ~~ THEN REPLY #482 /* ~So, you're some kind of guardian of the forest?~ */ GOTO 8
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Emmerich_Quest","GLOBAL",0)
~ THEN BEGIN 20 // from:
  SAY #25859 /* ~Back again, eh? What can I do for you this time?~ */
  IF ~~ THEN REPLY #25908 /* ~Perhaps you could answer a few questions for us?~ */ GOTO 3
  IF ~~ THEN REPLY #512 /* ~Could we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 3.3
  SAY #25860 /* ~Ah yes, Digby. I wasn't surprised to hear an animal killed him. He brought it on himself, you know. I warned him and his brothers about excessive trapping in the forest. Now it seems the forest has exacted its revenge.~ */
  IF ~  Global("Know_Wolf","GLOBAL",0)
~ THEN REPLY #11452 /* ~What are you talking about?~ */ DO ~SetGlobal("Know_Wolf","GLOBAL",1)
~ GOTO 11
  IF ~  Global("Know_Wolf","GLOBAL",1)
~ THEN REPLY #483 /* ~Is it possible that the same wolf that attacked you is also responsible for Digby's murder?~ */ DO ~SetGlobal("Emmerich_Quest","GLOBAL",1)
AddJournalEntry(25431,QUEST)
~ GOTO 22
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 15.0 21.1
  SAY #25861 /* ~Yes, I believe it's the same great white wolf. Though I would hardly call it murder. I'd say it was more like self-defense. Digby and his brothers have taken enough wolf pelts to clothe an entire tribe of barbarians.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 3.4
  SAY #25862 /* ~Ah yes, the animal attacks. There's not much to tell really. I warned all three of those thick-headed butchers about over trapping, but they wouldn't listen. Now the forest has exacted its revenge.~ */
  IF ~  Global("Know_Wolf","GLOBAL",0)
~ THEN REPLY #11452 /* ~What are you talking about?~ */ DO ~SetGlobal("Know_Wolf","GLOBAL",1)
~ GOTO 11
  IF ~  Global("Know_Wolf","GLOBAL",1)
~ THEN REPLY #506 /* ~Is it possible that the same wolf that attacked you is also responsible for the murders in town?~ */ DO ~SetGlobal("Emmerich_Quest","GLOBAL",1)
AddJournalEntry(25838,QUEST)
~ GOTO 24
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 15.1 23.1
  SAY #25863 /* ~I'm sure of it. Though I would hardly call it murder. I'd say it was more like self-defense. Doogal and his brothers have taken enough wolf pelts to clothe an entire tribe of barbarians.~ */
  IF ~  Global("Know_Doogal_Story","GLOBAL",1)
~ THEN REPLY #26011 /* ~We talked to Doogal about Dolan's murder. He told us that he witnessed the attack and tried to save his brother, but his dagger had no effect on the beast.~ */ DO ~SetGlobal("Know_Doogal_Story","GLOBAL",2)
~ GOTO 26
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Emmerich_Quest","GLOBAL",1)
~ THEN BEGIN 25 // from:
  SAY #25864 /* ~Welcome back. Any news about our killer wolf?~ */
  IF ~  Global("Werewolf_Encounter","GLOBAL",1)
~ THEN REPLY #26009 /* ~We fought off a creature that was stalking the streets at night. We believe it was a werewolf, and that it is the one behind the murders in town.~ */ DO ~SetGlobal("Werewolf_Encounter","GLOBAL",2)
~ GOTO 29
  IF ~  Global("Know_Werewolf","GLOBAL",1)
~ THEN REPLY #26010 /* ~We spoke with Kieran about the enchanted blade Doogal purchased. He seems to think that it may be a werewolf that's doing all the killing in town.~ */ GOTO 29
  IF ~  Global("Know_Doogal_Story","GLOBAL",1)
~ THEN REPLY #26011 /* ~We talked to Doogal about Dolan's murder. He told us that he witnessed the attack and tried to save his brother, but his dagger had no effect on the beast.~ */ DO ~SetGlobal("Know_Doogal_Story","GLOBAL",2)
~ GOTO 26
  IF ~~ THEN REPLY #26012 /* ~No, but can we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #26013 /* ~Nothing yet. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 3.1 24.0 25.2
  SAY #25865 /* ~Interesting. I heard Doogal went to see Kieran this morning about purchasing an enchanted blade.~ */
  IF ~  GlobalLT("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26014 /* ~Why would he want to talk to Kieran about buying a magic weapon?~ */ DO ~SetGlobal("Know_Mirror_Door","GLOBAL",1)
SetGlobal("Know_Doogal_Weapon","GLOBAL",1)
~ GOTO 27
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26015 /* ~Do you think Doogal is planning to go after the beast himself?~ */ DO ~SetGlobal("Know_Doogal_Weapon","GLOBAL",1)
~ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #25882 /* ~I take it you don't know about the door behind the mirror in Kieran's bedroom. Perhaps now would be a good time to talk to him about it. While you're there, you might want to ask him if he knows what Doogal is up to.~ */
  IF ~~ THEN REPLY #509 /* ~Very well. But before we go, can we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
AddJournalEntry(25829,QUEST)
~ EXIT
  IF ~~ THEN REPLY #510 /* ~Very well. We'll go speak to Kieran. Farewell.~ */ DO ~AddJournalEntry(25829,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #25883 /* ~I wouldn't put it past him. Perhaps you should head over to the Whistling Gallows and ask Kieran if he knows what Doogal is up to.~ */
  IF ~~ THEN REPLY #509 /* ~Very well. But before we go, can we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
AddJournalEntry(25830,QUEST)
~ EXIT
  IF ~~ THEN REPLY #510 /* ~Very well. We'll go speak to Kieran. Farewell.~ */ DO ~AddJournalEntry(25830,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 3.0 25.0 25.1
  SAY #25886 /* ~A werewolf? How can that be? I'm certain that the wolf that attacked me is behind these killings. Not some cursed man-beast.~ */
  IF ~~ THEN REPLY #26020 /* ~How do you know the creature that attacked you *wasn't* a werewolf?~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #25887 /* ~I suppose it's possible. It is said such creatures possess the ability to take the shape of both man and beast. But I was wounded in the attack. If the creature was indeed a werewolf, wouldn't it have passed its curse on to me?~ */
  IF ~~ THEN REPLY #26021 /* ~Perhaps it did. Tell me, what can you recall of the past few nights?~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #25888 /* ~By the gods! The nightmares! I've been plagued by the same horrible nightmares every night since the attack. I had thought they were merely dreams sent to me by the Forest Father to remind me of my transgressions.~ */
  IF ~~ THEN DO ~SetGlobal("Emmerich_Quest","GLOBAL",2)
AddXP2DA("Level_12_Hard")
DisplayStringNoNameDlg(Myself,24884)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #25891 /* ~In the morning I awake drenched in sweat, with the bloody images of violence still lingering in my brain. Oh, merciful powers! It's true! What have I done? What have I become?~ */
  IF ~~ THEN REPLY #26022 /* ~Calm yourself. Surely there must be something we can do to help?~ */ DO ~EraseJournalEntry(23557)
EraseJournalEntry(23555)
EraseJournalEntry(25429)
EraseJournalEntry(25431)
EraseJournalEntry(25838)
EraseJournalEntry(25829)
EraseJournalEntry(25830)
EraseJournalEntry(26323)
EraseJournalEntry(25834)
EraseJournalEntry(26327)
AddJournalEntry(25834,QUEST)
~ GOTO 33
  IF ~~ THEN REPLY #26023 /* ~You're a murdering monster... that's what you've become. Now it's time to pay for your evil deeds!~ */ DO ~Enemy()
Attack(LastTalkedToBy)
AddJournalEntry(25831,QUEST_DONE)
EraseJournalEntry(23557)
EraseJournalEntry(23555)
EraseJournalEntry(25429)
EraseJournalEntry(25431)
EraseJournalEntry(25838)
EraseJournalEntry(25829)
EraseJournalEntry(25830)
EraseJournalEntry(26323)
EraseJournalEntry(25834)
EraseJournalEntry(26327)
~ EXIT
  IF ~~ THEN REPLY #26024 /* ~Don't worry, your suffering shall soon be over. Hold still... this will only hurt for a moment.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
AddJournalEntry(25832,QUEST_DONE)
EraseJournalEntry(23557)
EraseJournalEntry(23555)
EraseJournalEntry(25429)
EraseJournalEntry(25431)
EraseJournalEntry(25838)
EraseJournalEntry(25829)
EraseJournalEntry(25830)
EraseJournalEntry(26323)
EraseJournalEntry(25834)
EraseJournalEntry(26327)
~ EXIT
  IF ~~ THEN REPLY #26025 /* ~Tough luck, eh? Oh well... as long as you keep your distance from us, I really don't care what you do at night. Farewell.~ */ DO ~AddJournalEntry(25833,QUEST_DONE)
EraseJournalEntry(23557)
EraseJournalEntry(23555)
EraseJournalEntry(25429)
EraseJournalEntry(25431)
EraseJournalEntry(25838)
EraseJournalEntry(25829)
EraseJournalEntry(25830)
EraseJournalEntry(26323)
EraseJournalEntry(25834)
EraseJournalEntry(26327)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #25893 /* ~Help me? I'm a werewolf—a murderer! What makes you think I deserve your help? Please... leave me. I need to be alone.~ */
  IF ~~ THEN REPLY #26026 /* ~Very well. But if we discover a way to remove your curse, we'll be back.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Emmerich_Quest","GLOBAL",2)
~ THEN BEGIN 34 // from:
  SAY #25895 /* ~You shouldn't be here. As long as I carry the werewolf's curse, no one is safe around me. I don't want to be responsible for any more deaths.~ */
  IF ~  PartyHasItem("wereamul")
~ THEN REPLY #26027 /* ~Kieran gave us this magic amulet. Take it... as long as you wear it, it will prevent you from changing into a werewolf.~ */ DO ~TakePartyItem("wereamul")
~ GOTO 35
  IF ~  !PartyHasItem("wereamul")
~ THEN REPLY #26026 /* ~Very well. But if we discover a way to remove your curse, we'll be back.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #25896 /* ~I don't know what to say. Perhaps now I will be able to live long enough to atone for my crimes. Thank you. I am forever in your debt.~ */
  IF ~~ THEN REPLY #26028 /* ~You're welcome, Emmerich. Farewell.~ */ DO ~SetGlobal("Emmerich_Quest","GLOBAL",3)
AddXP2DA("Level_12_Hard")
DisplayStringNoNameDlg(Myself,24885)
AddJournalEntry(25835,QUEST_DONE)
EraseJournalEntry(25834)
EraseJournalEntry(26327)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Emmerich_Quest","GLOBAL",3)
~ THEN BEGIN 36 // from:
  SAY #25897 /* ~Welcome back, my friends. Thank you again for the amulet. If there is anything I can do for you in return, just let me know.~ */
  IF ~~ THEN REPLY #512 /* ~Could we see what you have for sale?~ */ DO ~StartStore("Emmeric",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8807 /* ~Nothing for now. Farewell.~ */ EXIT
END
