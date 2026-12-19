// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DANGAAR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DANGAAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #7 /* Triggers after states #: 8 1 9 28 38 30 36 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23685 /* ~You're not welcome here, outlander. Away with you!~ */
  IF ~~ THEN REPLY #23686 /* ~I'm here to see your leader.~ */ DO ~StartCutSceneMode()
SetGlobal("Angaar_First","GLOBAL",1)
SetGlobal("ANGAAR_NODE_2","GLOBAL",1)
StartCutScene("bcPtyEnt")
~ EXIT
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~SetGlobal("Angaar_First","GLOBAL",1)
StartCutScene("gnClrAct")
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 28 38 30 36 even though they appear after this state */
~  Global("ANGAAR_NODE_2","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #23688 /* ~No one sees Wylfdene without good cause. What do you want of him?~ */
  IF ~~ THEN REPLY #23689 /* ~It's a private matter, for his ears only.~ */ DO ~SetGlobal("ANGAAR_NODE_2","GLOBAL",0)
~ GOTO 2
  IF ~~ THEN REPLY #23278 /* ~I'm a delegate from the Ten Towns. They wish to sue for peace.~ */ DO ~SetGlobal("ANGAAR_NODE_2","GLOBAL",0)
~ GOTO 3
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
SetGlobal("ANGAAR_NODE_2","GLOBAL",0)
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23694 /* ~No one sees Wylfdene unless I allow it. Now, speak your business or away with you. I care not which!~ */
  IF ~~ THEN REPLY #23278 /* ~I'm a delegate from the Ten Towns. They wish to sue for peace.~ */ GOTO 3
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #23697 /* ~So, the spineless fishmongers want peace, do they?~ */
  IF ~~ THEN REPLY #23698 /* ~I would hardly call them spineless simply because they have no taste for war.~ */ GOTO 4
  IF ~~ THEN REPLY #23699 /* ~Yes. They have no stomach for war and seek to avoid it.~ */ GOTO 7
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #23701 /* ~Hmph. If they had any backbone, they'd stand before Wylfdene themselves. Instead they send a stranger...~ */
  IF ~~ THEN REPLY #23702 /* ~How do you know I'm not from the Ten Towns?~ */ GOTO 5
  IF ~~ THEN REPLY #23703 /* ~I'd like to see Wylfdene.~ */ GOTO 6
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23705 /* ~Your look, your bearing... you are no city dweller. Anyone with a keen eye can see that.~ */
  IF ~~ THEN REPLY #23708 /* ~I see. I'd like to see Wylfdene.~ */ GOTO 6
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.0 7.0
  SAY #23713 /* ~Very well, I'll take you before him. Come.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("bcGoToWy")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #23715 /* ~Disgusting, but what I'd expect of them. They shall live and die as cowards with no honor.~ */
  IF ~~ THEN REPLY #23703 /* ~I'd like to see Wylfdene.~ */ GOTO 6
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 9 28 38 30 36 even though they appear after this state */
~  GlobalGT("Angaar_First","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #23727 /* ~It's you again. What do you want this time, outlander?~ */
  IF ~  Global("DID_GATE_CUTSCENE","MYAREA",0)
~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ DO ~StartCutSceneMode()
SetGlobal("ANGAAR_NODE_2","GLOBAL",1)
StartCutScene("bcPtyEnt")
~ EXIT
  IF ~  GlobalGT("DID_GATE_CUTSCENE","MYAREA",0)
~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ DO ~StartCutSceneMode()
SetGlobal("ANGAAR_NODE_2","GLOBAL",1)
StartCutScene("bcGatJmp")
~ EXIT
  IF ~~ THEN REPLY #9220 /* ~Never mind, farewell.~ */ DO ~StartCutScene("gnClrAct")
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 28 38 30 36 even though they appear after this state */
~  Global("Ordered_Death","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #23753 /* ~Hold, outlander, you'll go no further than this. Wylfdene has ordered your death, and I'm to see it done.~ */
  IF ~~ THEN REPLY #23758 /* ~Is this an example of the honor of the tribes?~ */ GOTO 10
  IF ~~ THEN REPLY #23759 /* ~Why has he ordered my death?~ */ GOTO 22
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #23761 /* ~Were I not a man of honor, I would've ambushed you from behind.~ */
  IF ~~ THEN REPLY #23759 /* ~Why has he ordered my death?~ */ GOTO 22
END

IF ~~ THEN BEGIN 11 // from: 28.0
  SAY #23764 /* ~Ask. I'll answer if I can.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 12
  IF ~  GlobalGT("Know_Assassin","GLOBAL",1)
!Global("Angaar_2","GLOBAL",1)
~ THEN REPLY #23767 /* ~Wylfdene mentioned an assassin sent by the Ten Towns. What can you tell me about that?~ */ DO ~SetGlobal("Angaar_2","GLOBAL",1)
AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,26707)
~ GOTO 16
  IF ~  !Global("Angaar_3","GLOBAL",1)
~ THEN REPLY #23770 /* ~What can you tell me about Wylfdene?~ */ DO ~SetGlobal("Angaar_3","GLOBAL",1)
AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,26708)
~ GOTO 19
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #23772 /* ~I'm Angaar, son of Raag, warrior of the Tribe of the Wolf.~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 22.0
  SAY #23777 /* ~The Burial Isle is a bleak place. He'll either starve, or the cold will kill him.~ */
  IF ~~ THEN REPLY #23778 /* ~Why can't he just leave the Isle?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #23785 /* ~The only way off the island is by boat, and there are none. Were he to try and swim to shore, the water's chill would surely kill him.~ */
  IF ~~ THEN REPLY #23786 /* ~Where is the Burial Isle located?~ */ DO ~AddJournalEntry(40680,QUEST)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #23789 /* ~It lies in the middle of the lake, near Lonelywood. It's some distance from the shore and can only be reached by boat.~ */
  IF ~~ THEN REPLY #24027 /* ~Is it your place to question the visions of your shaman?~ */ GOTO 23
END

IF ~~ THEN BEGIN 16 // from: 11.1
  SAY #24003 /* ~An outlander came here claiming he was a delegate of the Ten Towns. He was granted an audience, just as you were. During the audience, Wylfdene claimed the man was an assassin or a spy.~ */
  IF ~~ THEN REPLY #24004 /* ~What did he do?~ */ GOTO 17
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #24007 /* ~Wylfdene tortured him. I... witnessed what was done to him and, were it me, I would've admitted to anything to end the pain.~ */
  IF ~~ THEN REPLY #24008 /* ~What did he admit to?~ */ DO ~AddJournalEntry(23550,INFO)
SetGlobal("Know_Plot","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #24011 /* ~He claimed the council of the Ten Towns sent him and that the representative in Lonelywood had paid him. He died before he could say *what* he had been paid for.~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.2
  SAY #24014 /* ~He was king of the Tribe of the Wyrm. He was slain in a battle worthy of a king and laid to rest in the Burial Isle. He rose from the dead and now claims to be possessed by the spirit of Jerrod.~ */
  IF ~~ THEN REPLY #24016 /* ~Do you believe him?~ */ DO ~AddJournalEntry(23549,INFO)
~ GOTO 20
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #24019 /* ~He called forth the tribes and laid his claims before us. Our shaman questioned him at length and agreed he knew the life of Jerrod well... How would he know if he were not Jerrod?~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 21
  IF ~~ THEN REPLY #23771 /* ~I have no more questions for you.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 12.0 16.1 17.1 18.0 19.1 20.0
  SAY #24022 /* ~I have no more patience for this. Away with you.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 9.1 10.0
  SAY #24026 /* ~I don't know. It's not my place to question Wylfdene.~ */
  IF ~~ THEN REPLY #23766 /* ~The shaman Hjollder was banished to the Burial Isle. What will happen to him?~ */ DO ~AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,26706)
~ GOTO 13
END

IF ~~ THEN BEGIN 23 // from: 15.0
  SAY #24028 /* ~They are the voice of Tempos. Through their visions we know His will. I do not question the will of Tempos.~ */
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #24029 /* ~The shaman Hjollder saw my coming in a vision. He says I am destined for some greater purpose.~ */ GOTO 24
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40799 /* ~I, too, serve Tempos. Would you impede me in my duties?~ */ GOTO 39
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #24030 /* ~Yes... I was at the audience when he spoke before Wylfdene.~ */
  IF ~  CheckStatLT(LastTalkedToBy,14,CHR)
~ THEN REPLY #24031 /* ~If it is the will of Tempos that I serve a greater purpose, then attacking me is tantamount to defying Him.~ */ DO ~SetGlobal("Passed_Test","GLOBAL",1)
~ GOTO 26
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #24031 /* ~If it is the will of Tempos that I serve a greater purpose, then attacking me is tantamount to defying Him.~ */ DO ~SetGlobal("Passed_Test","GLOBAL",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.1 39.1
  SAY #24041 /* ~I... Hmm... You are free to go, outlander. Leave this place and do not return. I wash my hands of this affair!~ */
  IF ~~ THEN REPLY #24042 /* ~Very well, farewell.~ */ DO ~StartCutSceneMode()
AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,18521)
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0 39.0
  SAY #24043 /* ~Tempos is the lord of battles. Perhaps you are destined for some greater purpose and this battle is to test your mettle in his eyes. Let us see. To arms!~ */
  IF ~~ THEN REPLY #2643 /* ~So be it.~ */ DO ~StartCutSceneMode()
StartCutScene("bcEntBtl")
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #24045 /* ~[no text]~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 38 30 36 even though they appear after this state */
~  Global("Passed_Test","GLOBAL",1)
~ THEN BEGIN 28 // from:
  SAY #24051 /* ~Why have you come yet again, outlander? I cannot allow you entry here. You must leave.~ */
  IF ~~ THEN REPLY #9250 /* ~May I ask you some questions?~ */ GOTO 11
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #24049 /* ~[no text]~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 36 even though they appear after this state */
~  PartyHasItem("Mirror")
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN BEGIN 30 // from:
  SAY #24051 /* ~Why have you come yet again, outlander? I cannot allow you entry here. You must leave.~ */
  IF ~~ THEN REPLY #24052 /* ~I seek an audience with Wylfdene.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 38.0
  SAY #24054 /* ~By what right? You are not of our blood!~ */
  IF ~  Global("Passed_Test","GLOBAL",1)
~ THEN REPLY #24056 /* ~I passed the test of Tempos and have shown I am destined for a greater purpose. The time has come for me to fulfill that purpose.~ */ GOTO 33
  IF ~  PartyHasItem("Wylfins")
~ THEN REPLY #24058 /* ~I hold the insignia of the king. With this I can demand entry.~ */ DO ~TakePartyItem("Wylfins")
DestroyItem("Wylfins")
~ GOTO 35
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ DO ~StartCutSceneMode()
StartCutScene("bcPtyLve")
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #24060 /* ~Yes... perhaps the time has come. Let us see if the shaman's vision holds true. Come, I'll take you to Wylfdene.~ */
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ DO ~StartCutSceneMode()
StartCutScene("bcGoToWy")
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.0
  SAY #24062 /* ~Yes... perhaps the time has come. May Tempos continue to favor you. Come, I'll take you to Wylfdene.~ */
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ DO ~StartCutSceneMode()
StartCutScene("bcLuaWyl")
~ EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #24064 /* ~Yes... You have earned the right of entry, but it will not protect you from Wylfdene's wrath. Come, I'll take you to him.~ */
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ DO ~StartCutSceneMode()
StartCutScene("bcGoToWy")
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 31.1
  SAY #24066 /* ~Yes... So be it. Come, I'll take you to Wylfdene.~ */
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ DO ~StartCutSceneMode()
StartCutScene("bcLuaWyl")
~ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Hjollder_Quest","GLOBAL",10)
~ THEN BEGIN 36 // from:
  SAY #24068 /* ~Greetings and well met, friend. You have performed a great service to the tribes. One that can never be fully repaid. How may I serve you?~ */
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 37
  IF ~~ THEN REPLY #9220 /* ~Never mind, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #24071 /* ~No, I didn't. In the confusion, I lost sight of the wretch. Ask around. Someone must have seen its flight.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF WEIGHT #2 ~  PartyHasItem("Mirror2")
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN BEGIN 38 // from:
  SAY #24051 /* ~Why have you come yet again, outlander? I cannot allow you entry here. You must leave.~ */
  IF ~~ THEN REPLY #24052 /* ~I seek an audience with Wylfdene.~ */ GOTO 31
END

IF ~~ THEN BEGIN 39 // from: 23.1
  SAY #40800 /* ~Outlanders do not understand Tempos as we do. Your visions are not those of our shaman.~ */
  IF ~  CheckStatLT(LastTalkedToBy,10,CHR)
~ THEN REPLY #24031 /* ~If it is the will of Tempos that I serve a greater purpose, then attacking me is tantamount to defying Him.~ */ DO ~SetGlobal("Passed_Test","GLOBAL",1)
~ GOTO 26
  IF ~  CheckStatGT(LastTalkedToBy,9,CHR)
~ THEN REPLY #24031 /* ~If it is the will of Tempos that I serve a greater purpose, then attacking me is tantamount to defying Him.~ */ DO ~SetGlobal("Passed_Test","GLOBAL",1)
~ GOTO 25
END
