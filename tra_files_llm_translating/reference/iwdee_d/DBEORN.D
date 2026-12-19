// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DBEORN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DBEORN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 18 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
!Global("Beorn_Talk","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #7919 /* ~Beware, traveler. If you mean any harm to these people, I and my kin will stop you. This community of refugees has suffered enough. I am Beorn, Eighth Facet of Callarduran. Who are you?~ */
  IF ~~ THEN REPLY #8841 /* ~I'm <GABBER>. Tarnelm told us how to get here. We brought him and the others in the camp some food. He thought he could trust us.~ */ DO ~SetGlobal("Beorn_Talk","GLOBAL",1)
AddJournalEntry(34420,INFO)
~ GOTO 1
  IF ~~ THEN REPLY #8842 /* ~I'm <GABBER>. I just sort of... found this place. Some umber hulks broke through a wall and attacked us.~ */ DO ~SetGlobal("Beorn_Talk","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8847 /* ~Well, should he trust you?~ */
  IF ~~ THEN REPLY #8848 /* ~Of course! I would never harm innocents.~ */ GOTO 3
  IF ~~ THEN REPLY #8849 /* ~Certainly. I have no intention of harming you or anyone else here.~ */ GOTO 3
  IF ~~ THEN REPLY #8850 /* ~Er... I guess so.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8852 /* ~Do you work for Marketh?~ */
  IF ~~ THEN REPLY #8853 /* ~Marketh? Yeah, he's my boss.~ */ GOTO 6
  IF ~  !Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #8854 /* ~Marketh? Sorry, but I don't even know who Marketh *is*.~ */ DO ~SetGlobal("Know_Marketh","GLOBAL",1)
AddJournalEntry(34419,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #8855 /* ~No. I'm trying to stop Marketh.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #8857 /* ~Good. I am relieved to hear that. If you are a friend of Tarnelm and a helper of our people, you are our friend. You are welcome to rest here. Please visit me later in our temple to the northeast. There is something I would ask of you, something of grave importance.~ */
  IF ~~ THEN REPLY #8858 /* ~Certainly. Thank you, Beorn.~ */ EXIT
  IF ~~ THEN REPLY #8863 /* ~Okay. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #8864 /* ~Sure... whatever. Farewell.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.2 5.1 6.1 7.0 8.2
  SAY #8866 /* ~Listen, you are welcome to rest here to hide from the minions of Revered Brother Poquelin, but at least have the courtesy to show us some respect while you are here. I'll speak with you later. You can find me at the temple to the northeast.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8871 /* ~You're worse than the drow parasite behind me. I'm only one man, but I'll die before I let you harm my people.~ */
  IF ~~ THEN REPLY #8872 /* ~Sounds good to me! Muhahahaha!~ */ DO ~SetGlobal("Sad_Gnomes","GLOBAL",1)
Attack(LastTalkedToBy)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #8880 /* ~Look, I was just kidding... sorry. Really.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #8882 /* ~How can you stand serving that... scum? Well, no matter. I'm only one man, but I'll die before I let you harm my people.~ */
  IF ~~ THEN REPLY #8883 /* ~If that's what it takes, so be it.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #8884 /* ~Hey, hey, I was joking. I don't serve Marketh. Sorry about that.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #8885 /* ~Marketh is a horrible human. He enslaves my people for his lord, Revered Brother Poquelin. Salamanders, led by Shikata, abuse my people and force them to work in the old refineries and mines of Dorn's Deep. The salamanders are incredibly cruel, often forcing my people against walls just to burn them to death.~ */
  IF ~~ THEN REPLY #8886 /* ~Wow. Sounds like a great guy.~ */ GOTO 4
  IF ~~ THEN REPLY #34562 /* ~Hmm. No, I don't serve him.~ */ GOTO 8
  IF ~~ THEN REPLY #8888 /* ~If I can do anything about it, I'll stop him.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.2 7.1 7.2
  SAY #8889 /* ~Good. I am relieved to hear that. The enemies of Marketh are our friends. You are welcome to rest here. Please visit me later in our temple to the northeast. There is something I would ask of you, something of grave importance.~ */
  IF ~~ THEN REPLY #8858 /* ~Certainly. Thank you, Beorn.~ */ EXIT
  IF ~~ THEN REPLY #8863 /* ~Okay. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #8864 /* ~Sure... whatever. Farewell.~ */ GOTO 4
END

IF WEIGHT #2 /* Triggers after states #: 18 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
!Global("Beorn_Talk","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #8892 /* ~Welcome to our humble temple, my friend. As I said before, I am Beorn, Eighth Facet of Callarduran. Callarduran Smoothhands is the god of my people. He helps us shape the stone, speak with the earth, and protect our people during hard times. Even with his protection, however, we sometimes need help...~ */
  IF ~~ THEN REPLY #8893 /* ~You need say no more. I will help you.~ */ DO ~AddJournalEntry(34386,QUEST)
~ GOTO 10
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #8894 /* ~I will protect you... even though you are a priest of a foreign faith. It is my duty to help those in need.~ */ DO ~AddJournalEntry(34386,QUEST)
~ GOTO 10
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #8895 /* ~As a druid, I appreciate the reverence your people show to the earth. I will help you.~ */ DO ~AddJournalEntry(34386,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #8896 /* ~Oh, brother. Here it comes again. Yeah, I guess I can help you.~ */ DO ~AddJournalEntry(34386,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #8897 /* ~No way. I'm not helping you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 9.2 9.3 13.0 15.1
  SAY #8899 /* ~I thank you. Here is the problem at hand. Malavon, a drow sorcerer serving Revered Brother Poquelin, is trying to use his army of umber hulks to find this camp. You see, we svirfneblin are inherently proof against magical detection... it's one of the only things that prevent the drow and duergar from slaughtering us.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8900 /* ~The umber hulks, however, can feel very subtle vibrations in the ground. With the increased activity in this area, it's only a matter of time before the hulks find us. On top of this, our Ruby priest, Guello, tried to save some of our people. He was captured by Marketh's henchman, Seth, and languishes in the mines.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #8901 /* ~We need your help. We need you to rescue Guello from the mines and then protect our village from the umber hulk horde when it finds us. We would be most grateful.~ */
  IF ~  Global("SPRITE_IS_DEADMalavon","GLOBAL",1)
~ THEN REPLY #8902 /* ~But... I already killed Malavon.~ */ GOTO 20
  IF ~~ THEN REPLY #8903 /* ~I'll see what I can do. Farewell.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #8904 /* ~I changed my mind. I can't do it.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 9.4
  SAY #8905 /* ~Please, we need your help. If you cannot be persuaded by sympathy, perhaps I can appeal to common sense. If this refugee camp is destroyed, you will lose the only safe haven you have near Dorn's Deep.~ */
  IF ~~ THEN REPLY #8907 /* ~Oh, all right. I'll do it.~ */ GOTO 10
  IF ~~ THEN REPLY #8908 /* ~I'll take my chances.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.2 13.1 20.1
  SAY #8910 /* ~Fine. I can't force you to do anything. Enjoy your sleep while you are able. Don't let the umber hulk mandible pierce your lung while you're sleeping.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 18 even though they appear after this state */
~  NumTimesTalkedToGT(1)
Global("Beorn_Quest","GLOBAL",1)
!Global("Beorn_Talk","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #8927 /* ~Oh, it's you again. What do you want now?~ */
  IF ~~ THEN REPLY #8928 /* ~Nothing. I just wanted to bother you.~ */ EXIT
  IF ~~ THEN REPLY #8930 /* ~Look, I've changed my mind. I've decided to help you.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",2)
~ GOTO 10
END

IF WEIGHT #4 /* Triggers after states #: 18 even though they appear after this state */
~  NumTimesTalkedToGT(1)
Global("Beorn_Quest","GLOBAL",2)
!Global("Beorn_Talk","GLOBAL",1)
~ THEN BEGIN 16 // from:
  SAY #8931 /* ~I welcome you back to our humble temple, friend. How can I help you?~ */
  IF ~~ THEN REPLY #8932 /* ~I'm not exactly sure where the mines are. If I'm going to find Guello, I need to know how to get there.~ */ GOTO 17
  IF ~~ THEN REPLY #8933 /* ~I am in need of healing.~ */ DO ~StartStore("LDD_Beor",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #8934 /* ~The mines are southeast of Durdel Anatha, south of the palace, and west of the Great Forge.~ */
  IF ~~ THEN REPLY #8935 /* ~Could you provide me with some healing?~ */ DO ~StartStore("LDD_Beor",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Beorn_Quest","GLOBAL",2)
!Global("Beorn_Talk","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #7902 /* ~Thank you for rescuing Guello from the mines. His return has bolstered our spirits greatly. If we can keep out of harm's way until the umber hulks have passed, we will have a good chance of recovering.~ */
  IF ~~ THEN REPLY #8935 /* ~Could you provide me with some healing?~ */ DO ~StartStore("LDD_Beor",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8938 /* ~Think nothing of it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #8939 /* ~You have our eternal gratitude for saving our community. Because of you, generations of svirfneblin will continue to live and mine in the same region that we have for thousands of years.~ */
  IF ~~ THEN REPLY #8935 /* ~Could you provide me with some healing?~ */ DO ~StartStore("LDD_Beor",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8940 /* ~I'm glad to have been of help. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #8941 /* ~Sure. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.0
  SAY #8942 /* ~I am glad to hear it, but his umber hulks search for us still. Will you help us? Can you?~ */
  IF ~~ THEN REPLY #8903 /* ~I'll see what I can do. Farewell.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #8904 /* ~I changed my mind. I can't do it.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",1)
~ GOTO 14
END
