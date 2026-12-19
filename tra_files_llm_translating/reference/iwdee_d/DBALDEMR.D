// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DBALDEMR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DBALDEMR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25465 /* ~Why, hello there. I heard there were strangers in town. Welcome. Baldemar Thurlow, at your service. What sort of business brings you to Lonelywood?~ */
  IF ~~ THEN REPLY #25516 /* ~We are here to prevent a war between the barbarian tribes and the Ten Towns.~ */ GOTO 1
  IF ~  Global("Know_Baldemar","GLOBAL",1)
~ THEN REPLY #25517 /* ~Is it true that you sit on the council of the Ten Towns?~ */ GOTO 2
  IF ~~ THEN REPLY #25518 /* ~Our business is our own. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #25466 /* ~I see. Well, it certainly is reassuring to have a brave band of adventurers such as yourselves in town. If those hairy brutes do decide to attack Lonelywood, we'll need every sword we can get to aid in the defense.~ */
  IF ~~ THEN REPLY #25519 /* ~Perhaps you can tell us more about the barbarian threat?~ */ GOTO 3
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",0)
~ THEN REPLY #25522 /* ~We've learned the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",1)
~ THEN REPLY #25523 /* ~Don't worry. We've learned the location of the nearby barbarian camp, and we're heading out there to see if we can stop them.~ */ GOTO 5
  IF ~~ THEN REPLY #25524 /* ~We'll be glad to help in any way we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #25467 /* ~You've been informed correctly. I am the town's duly elected representative to the council. Why do you ask?~ */
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",1)
~ THEN REPLY #25525 /* ~We've been to the barbarian camp. We know about the assassin that was hired by the council.~ */ GOTO 11
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",0)
~ THEN REPLY #25527 /* ~We've been to the barbarian camp. Their king, Wylfdene, is under the impression that the council has conspired to assassinate him.~ */ GOTO 12
  IF ~~ THEN REPLY #25519 /* ~Perhaps you can tell us more about the barbarian threat?~ */ GOTO 3
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",0)
~ THEN REPLY #25522 /* ~We've learned the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",1)
~ THEN REPLY #25523 /* ~Don't worry. We've learned the location of the nearby barbarian camp, and we're heading out there to see if we can stop them.~ */ GOTO 5
  IF ~~ THEN REPLY #25532 /* ~Just making conversation. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.2 4.0 10.0 10.1
  SAY #25468 /* ~I can tell you the situation is grim. The barbarians have raised an army and are marching against the Ten Towns. Our town is cut off from aid, and we can expect no reinforcements in the near future.~ */
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",0)
~ THEN REPLY #25522 /* ~We've learned the barbarians have a camp nearby. Do you know where it is?~ */ DO ~SetGlobal("Know_Threat","GLOBAL",1)
~ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",0)
Global("Know_Barb_Camp","GLOBAL",1)
~ THEN REPLY #25523 /* ~Don't worry. We've learned the location of the nearby barbarian camp, and we're heading out there to see if we can stop them.~ */ DO ~SetGlobal("Know_Threat","GLOBAL",1)
~ GOTO 5
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
GlobalLT("Know_Assassin","GLOBAL",3)
~ THEN REPLY #25535 /* ~Don't worry. We'll do our best to forestall this war.~ */ DO ~SetGlobal("Know_Threat","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ DO ~SetGlobal("Know_Threat","GLOBAL",1)
~ GOTO 10
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ DO ~SetGlobal("Know_Threat","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.3 3.0
  SAY #25469 /* ~Camp, you say? Hmm... I'm afraid I don't know anything about that.~ */
  IF ~~ THEN REPLY #25538 /* ~I see. Perhaps you can tell us more about the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #25539 /* ~I guess we'll just have to find the camp on our own.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.2 2.4 3.1 3.2 4.1
  SAY #25470 /* ~I admire your courage, but there really is no need for you to risk your lives by getting involved. I assure you... the council is doing everything it can to prevent this war.~ */
  IF ~~ THEN REPLY #25540 /* ~And just what exactly is the council doing about all this?~ */ GOTO 6
  IF ~~ THEN REPLY #25541 /* ~Trust in your council if you like, but I'll not leave my fate in the hands of petty bureaucrats. Good day.~ */ EXIT
  IF ~~ THEN REPLY #25542 /* ~I hope you're right. Farewell, Baldemar.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #25471 /* ~The council has dispatched an... uh... a delegate to meet with the barbarian king. I'm sure he is well on his way to negotiating a peaceful settlement to this conflict.~ */
  IF ~  Global("Know_Assassin","GLOBAL",1)
~ THEN REPLY #25543 /* ~We heard you had a guest several nights ago. Was this one-eyed stranger the council delegate you speak of?~ */ GOTO 7
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",1)
~ THEN REPLY #25544 /* ~We've been to the barbarian camp. We know this "delegate" was an assassin that was hired by the council.~ */ GOTO 11
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",0)
~ THEN REPLY #25545 /* ~We've been to the barbarian camp. Their king, Wylfdene, is under the impression that the delegate was an assassin sent by the council to assassinate him.~ */ GOTO 12
  IF ~  Global("Know_Assassin","GLOBAL",0)
~ THEN REPLY #25541 /* ~Trust in your council if you like, but I'll not leave my fate in the hands of petty bureaucrats. Good day.~ */ EXIT
  IF ~~ THEN REPLY #25542 /* ~I hope you're right. Farewell, Baldemar.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 10.2
  SAY #25472 /* ~Why, yes. As a matter of fact, he was. He stopped here in Lonelywood on his way to the barbarian camp. As the town representative, I thought it my duty to aid his mission by providing food and lodging.~ */
  IF ~  Global("Know_Threat","GLOBAL",1)
~ THEN REPLY #25548 /* ~I thought you said the town was cut off from aid. How did he manage to get through to Lonelywood?~ */ GOTO 8
  IF ~  Global("Know_Threat","GLOBAL",1)
~ THEN REPLY #25549 /* ~He was on his way to the barbarian camp? You told us you didn't know anything about a camp.~ */ GOTO 9
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 10
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0 9.0
  SAY #25473 /* ~That's a good question. To be honest, I haven't the slightest clue how he made it through. He arrived alone, though. Perhaps he managed to slip past the barbarians undetected.~ */
  IF ~  Global("Know_Threat","GLOBAL",1)
~ THEN REPLY #25552 /* ~Perhaps. You said he was on his way to the barbarian camp? You told us you didn't know anything about a camp.~ */ DO ~SetGlobal("Know_Threat","GLOBAL",2)
~ GOTO 9
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0
  SAY #25474 /* ~Of course I knew *about* it. If my memory serves me, you specifically asked if I knew the location of the camp. I do not. The delegate did not share that information with me.~ */
  IF ~  Global("Know_Threat","GLOBAL",1)
~ THEN REPLY #25555 /* ~Hmm. I thought you said the town was cut off from aid. How did this delegate manage to get through to Lonelywood?~ */ DO ~SetGlobal("Know_Threat","GLOBAL",2)
~ GOTO 8
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.3 7.2 12.2 26.1 27.1 28.1 29.0 30.2
  SAY #25477 /* ~Certainly. What is it you wish to know?~ */
  IF ~  Global("Know_Threat","GLOBAL",0)
~ THEN REPLY #25519 /* ~Perhaps you can tell us more about the barbarian threat?~ */ GOTO 3
  IF ~  GlobalGT("Know_Threat","GLOBAL",0)
~ THEN REPLY #25557 /* ~Tell me again of the barbarian threat.~ */ GOTO 3
  IF ~  Global("Know_Assassin","GLOBAL",1)
~ THEN REPLY #25558 /* ~We heard about the one-eyed stranger that stayed as your guest recently. Is it true that he was a delegate sent by the Ten Towns?~ */ GOTO 7
  IF ~  GlobalGT("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ THEN REPLY #25559 /* ~What can you tell us about the recent murders in town?~ */ GOTO 26
  IF ~  Global("Body_Count","GLOBAL",1)
Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #25560 /* ~We heard one of the three brothers was found dead in the forest. What can you tell us about it?~ */ GOTO 27
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.0 6.1 30.0
  SAY #25480 /* ~Assassin? Don't be ridiculous. Who has been filling your heads with such lies?~ */
  IF ~~ THEN REPLY #25562 /* ~Drop the act, Baldemar. We know you're involved in this.~ */ GOTO 13
  IF ~~ THEN REPLY #25563 /* ~Wylfdene had the one-eyed delegate executed. Before he died, he confessed to being a hired assassin.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 2.1 6.2 11.1 30.1
  SAY #25482 /* ~He's a filthy barbarian! Their kind cannot be trusted.~ */
  IF ~~ THEN REPLY #25564 /* ~Then why send a delegate to negotiate peace? No, I believe Wylfdene was telling the truth.~ */ GOTO 13
  IF ~~ THEN REPLY #25565 /* ~I trust no one... least of all shifty bureaucrats that hide behind assassins.~ */ GOTO 13
  IF ~~ THEN REPLY #25566 /* ~Perhaps you're right. Let me ask you about something else.~ */ GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0 12.1
  SAY #25484 /* ~Even if these accusations were true, you cannot prove that I had anything to do with it.~ */
  IF ~~ THEN REPLY #25567 /* ~We'll see. After we've dealt with the barbarian threat, I intend to bring this matter before the council.~ */ GOTO 14
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #25568 /* ~Look, you spineless worm... you'll tell us what we want to know, or I'll cut out your lying tongue and beat you to death with it.~ */ GOTO 14
  IF ~~ THEN REPLY #25569 /* ~You're right... we can't prove it. But from now on we'll be keeping a close eye on you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1
  SAY #25485 /* ~All right, all right... it's true. An assassin *was* hired to kill the barbarian leader. But I swear to you, it wasn't my idea. They made me go along with it.~ */
  IF ~~ THEN REPLY #25570 /* ~Go on. We're listening.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #25486 /* ~Last month, the council met to discuss reports of a new barbarian king who was rallying the tribes to make war on the Ten Towns. As usual, none of the towns could agree on a course of action.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #25489 /* ~As a matter of fact, the meeting had to be adjourned prematurely to prevent arguments from escalating into fisticuffs.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #25502 /* ~That same night, several of the council members, myself included, met in secret to discuss the matter further. It was during this meeting that the assassination plot was proposed.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #25503 /* ~Of course, I was naturally opposed to such a dishonorable solution, but the others told me I had no choice. They threatened to use their influence to remove me from the council if I didn't go along with the plan.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #25504 /* ~I was instructed to return to home at once and not to say a word to anyone about the plot. They said that they would handle the hiring of the assassin, and that I need only to act as the killer's contact in Lonelywood.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #25505 /* ~Several nights later, the one-eyed stranger showed up at my door. He said only that he was sent by the council, and that he was in need of lodging.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #25506 /* ~I was terrified that someone would see us together, so I invited him in. He seemed a decent enough fellow. We spoke a great deal that night—mostly about politics in the Dale, for I was too fearful to bring up the topic of the assassination plot. The next morning, he left for the camp, and I never saw him again.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #25507 /* ~That's all I know. You've got to believe me... I didn't want to have any part of this assassination business, but I had no choice. The others would have ruined me if I opposed them.~ */
  IF ~~ THEN REPLY #25571 /* ~We believe you, Baldemar. However, you are not entirely blameless. You should've had the courage to stand up for what is right... even if it cost you your seat on the council.~ */ DO ~SetGlobal("Know_Plot","GLOBAL",2)
SetGlobal("Know_Assassin","GLOBAL",3)
~ GOTO 23
  IF ~~ THEN REPLY #25572 /* ~All right, we'll let you off the hook this time. But if we find out you've lied to us again...~ */ DO ~SetGlobal("Know_Plot","GLOBAL",2)
SetGlobal("Know_Assassin","GLOBAL",3)
~ GOTO 25
  IF ~~ THEN REPLY #25573 /* ~Not only are you a poor liar, you're a weak and pathetic excuse for a man. Now, get out of my sight!~ */ DO ~SetGlobal("Know_Plot","GLOBAL",2)
SetGlobal("Know_Assassin","GLOBAL",3)
AddXP2DA("Level_12_Average")
DisplayStringNoNameDlg(Myself,24882)
AddJournalEntry(25426,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #25508 /* ~I suppose you're right. I've acted like a selfish coward. I should've exposed this treachery before the council when I had the chance.~ */
  IF ~~ THEN REPLY #25574 /* ~It's not too late to do the right thing. You are, after all, still this town's duly elected representative to the council.~ */ GOTO 24
  IF ~~ THEN REPLY #25575 /* ~Maybe next time you'll know better. Farewell.~ */ DO ~AddXP2DA("Level_12_Average")
DisplayStringNoNameDlg(Myself,24882)
AddJournalEntry(25426,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #25509 /* ~You've got a point. I *am* still a council representative. And as such, I believe it is my duty to report this matter before the entire council at our next meeting. Thank you for making that clear to me.~ */
  IF ~~ THEN REPLY #25576 /* ~You're welcome, Baldemar. Farewell.~ */ DO ~AddXP2DA("Level_12_Hard")
DisplayStringNoNameDlg(Myself,24883)
AddJournalEntry(25428,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 22.1
  SAY #25510 /* ~I've told you the truth! I swear on my mother's grave!~ */
  IF ~~ THEN REPLY #25577 /* ~Very well, we'll be going then. Try to stay out of trouble... or else we'll make sure they bury you alongside your mother.~ */ DO ~AddXP2DA("Level_12_Average")
DisplayStringNoNameDlg(Myself,24882)
AddJournalEntry(25426,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 10.3
  SAY #25511 /* ~Murders? Oh, you mean the animal attacks. Poor Digby and Dolan. It does seem a bit odd that they would both meet their ends in the same manner—and so close to one another. Oh well... I'm sure Emmerich has the matter well in hand.~ */
  IF ~  Global("Know_Emmerich","GLOBAL",0)
~ THEN REPLY #25578 /* ~Who is Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 28
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 10
  IF ~~ THEN REPLY #25580 /* ~I'm sure he does. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 10.4
  SAY #25512 /* ~Yes, it was Digby I believe... or was it Doogal? I can't remember. In any case, I heard he was set upon by some wild beast. A wolf, no doubt. I shall have to talk to Emmerich about it.~ */
  IF ~  Global("Know_Emmerich","GLOBAL",0)
~ THEN REPLY #25578 /* ~Who is Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 28
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 10
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.0 27.0
  SAY #25513 /* ~Emmerich is our local bowyer. He's lived in these parts for quite some time. Knows the forest like the back of his hand. Quite the woodsman, that Emmerich.~ */
  IF ~~ THEN REPLY #25584 /* ~Where can I find him?~ */ GOTO 29
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 10
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #25514 /* ~He has a cabin in the southeast corner of town, just past the Shrine of Waukeen.~ */
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 10
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 30 // from:
  SAY #25515 /* ~Welcome back, my friends. What can I do for you this day?~ */
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",1)
~ THEN REPLY #25544 /* ~We've been to the barbarian camp. We know this "delegate" was an assassin that was hired by the council.~ */ GOTO 11
  IF ~  Global("Know_Assassin","GLOBAL",2)
Global("Know_Plot","GLOBAL",0)
~ THEN REPLY #25545 /* ~We've been to the barbarian camp. Their king, Wylfdene, is under the impression that the delegate was an assassin sent by the council to assassinate him.~ */ GOTO 12
  IF ~~ THEN REPLY #25589 /* ~We'd like to ask you some questions.~ */ GOTO 10
  IF ~~ THEN REPLY #8000 /* ~Nothing, just wandering around. I'll leave now.~ */ EXIT
END
