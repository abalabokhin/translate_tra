// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DBANDOTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DBANDOTH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #6187 /* ~EH? A visitor?! Be brief, then be on your way.~ */
  IF ~~ THEN REPLY #6188 /* ~I didn't mean to intrude.~ */ GOTO 7
  IF ~~ THEN REPLY #7961 /* ~Who are you?~ */ GOTO 8
  IF ~~ THEN REPLY #7962 /* ~I'll take my time, thank you.~ */ GOTO 10
  IF ~~ THEN REPLY #7963 /* ~Sorry. I'll be on my way.~ */ EXIT
  IF ~  Global("PUZZLE_STAIRS_OPEN","GLOBAL",0)
PartyHasItem("Kalabac")
~ THEN REPLY #19609 /* ~I found this journal on a dead body that detailed a puzzle room within the old dwarven quarters. Do you know anything about this?~ */ GOTO 23
END

IF WEIGHT #2 /* Triggers after states #: 9 even though they appear after this state */
~  Global("Bandoth_Quest","GLOBAL",0)
NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #7964 /* ~Again you disturb me in my home!~ */
  IF ~~ THEN REPLY #7965 /* ~Sorry, but I have some questions.~ */ GOTO 9
  IF ~~ THEN REPLY #7966 /* ~What's your problem, you old kook?!~ */ GOTO 10
  IF ~~ THEN REPLY #7967 /* ~I will disturb you no more.~ */ EXIT
  IF ~  PartyHasItem("Kalabac")
~ THEN REPLY #19609 /* ~I found this journal on a dead body that detailed a puzzle room within the old dwarven quarters. Do you know anything about this?~ */ GOTO 23
END

IF WEIGHT #3 /* Triggers after states #: 9 even though they appear after this state */
~  Global("Bandoth_Quest","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #7968 /* ~You return... with news for me, I hope?~ */
  IF ~  PartyHasItem("razor")
~ THEN REPLY #7969 /* ~I found this container of razorvine extract on a dead body, I'm afraid.~ */ DO ~TakePartyItem("razor")
AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,19533)
SetGlobal("Bandoth_Quest","GLOBAL",2)
~ GOTO 20
  IF ~~ THEN REPLY #7970 /* ~I haven't found it yet, but I do have some questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #7971 /* ~I'm still on the hunt.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 9 even though they appear after this state */
~  Global("Bandoth_Quest","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #7974 /* ~You... didn't we already conclude our business?~ */
  IF ~  PartyHasItem("Kalabac")
~ THEN REPLY #7977 /* ~I found this journal on a dead body that detailed a puzzle room within the old dwarven quarters. Do you know anything about this?~ */ GOTO 23
  IF ~~ THEN REPLY #7979 /* ~I have some questions.~ */ GOTO 9
  IF ~~ THEN REPLY #7980 /* ~Yes. Yes we did. Take care.~ */ EXIT
  IF ~  PartyHasItem("Dver")
~ THEN REPLY #19608 /* ~I found this note on a dead body that mentions something about an evil disturbance in the area. Do you know anything about this?~ */ GOTO 25
END

IF WEIGHT #6 /* Triggers after states #: 6 9 even though they appear after this state */
~  Global("Bandoth_Quest","GLOBAL",3)
~ THEN BEGIN 4 // from:
  SAY #7981 /* ~Once again, the visitors. I fear I may need to find another shelter if these intrusions continue.~ */
  IF ~  PartyHasItem("Dver")
~ THEN REPLY #7982 /* ~I found a dead body with a note that mentioned something about an evil disturbance in the area. Do you know anything about this?~ */ GOTO 25
  IF ~~ THEN REPLY #7979 /* ~I have some questions.~ */ GOTO 9
  IF ~~ THEN REPLY #7993 /* ~No need for that, I'll be on my way.~ */ EXIT
  IF ~  Global("PUZZLE_STAIRS_OPEN","GLOBAL",0)
PartyHasItem("Kalabac")
~ THEN REPLY #19609 /* ~I found this journal on a dead body that detailed a puzzle room within the old dwarven quarters. Do you know anything about this?~ */ GOTO 23
END

IF ~~ THEN BEGIN 5 // from: 9.3
  SAY #7994 /* ~Oh bother, I don't have the time or the patience to detail the history of this place for you. You are an adventurer, are you not? Revel in the joys of being one and venture beyond my chambers... now.~ */
  IF ~~ THEN REPLY #7995 /* ~You will answer my question... now.~ */ GOTO 10
  IF ~~ THEN REPLY #7996 /* ~All right already! I'll leave you alone and be on my way!~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 9 even though they appear after this state */
~  Global("Forge_On","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #7997 /* ~AGAIN you return! What could you POSSIBLY want now?~ */
  IF ~  Global("Forge_On","GLOBAL",1)
~ THEN REPLY #7998 /* ~I just wanted to let you know that I single handedly solved the mystery of Larrel's daughter's disappearance, disposed of the evil lich that had overrun the cemetery, AND in doing so allowed the ancient dwarven spirits to finally find their peace.~ */ GOTO 30
  IF ~~ THEN REPLY #152 /* ~I have some questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #8000 /* ~Nothing, just wandering around. I'll leave now.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #8001 /* ~Well, intrude is what you've very well done now, isn't it? How might I quickly send you on your way?~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 8
  IF ~~ THEN REPLY #148 /* ~I have some questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #8003 /* ~Don't bother, I'll just leave right now.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.1 7.0
  SAY #8004 /* ~If you must know, my name is Bandoth. I study magics, and I am very particular about my work and privacy. So, if there's nothing more, I'd ask that you'd leave me be.~ */
  IF ~~ THEN REPLY #8005 /* ~I have some questions I'd like to ask you.~ */ GOTO 9
  IF ~~ THEN REPLY #8006 /* ~I think I'll just snoop around for a bit, if you don't mind.~ */ GOTO 10
  IF ~~ THEN REPLY #8007 /* ~I'll leave you to your work.~ */ EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 9 // from: 1.0 2.1 3.1 4.1 6.1 7.1 8.0 12.1 13.1 14.1 15.1 17.2 28.0 29.0 32.1
  SAY #8008 /* ~Ask and be quick about it!~ */
  IF ~  GlobalGT("Saablic_Known","GLOBAL",0)
~ THEN REPLY #8009 /* ~I ran into an umber hulk who claimed he used to be a Red Wizard of Thay named Saablic Tan. Do you know anything about him?~ */ GOTO 27
  IF ~  Global("Eva_Quest","GLOBAL",1)
~ THEN REPLY #8010 /* ~I spoke with an ancient elven lich named Larrel whose daughter went missing in these parts ages ago. Do you know anything about her?~ */ GOTO 29
  IF ~~ THEN REPLY #8011 /* ~What can you tell me about this area?~ */ GOTO 12
  IF ~~ THEN REPLY #8012 /* ~What do you know of the dwarves who used to occupy these caves?~ */ GOTO 5
  IF ~~ THEN REPLY #8013 /* ~I don't like your tone, old man.~ */ GOTO 10
  IF ~~ THEN REPLY #8014 /* ~Never mind. I'll depart.~ */ EXIT
  IF ~~ THEN REPLY #10465 /* ~Would you be interested in bartering?~ */ GOTO 32
END

IF ~~ THEN BEGIN 10 // from: 0.2 1.1 5.0 8.1 9.4
  SAY #8015 /* ~You have tested my patience since the moment you stepped foot in my home. I suggest that you leave now before I demonstrate some of my recent endeavors for you.~ */
  IF ~~ THEN REPLY #8016 /* ~Please demonstrate, if you don't mind.~ */ DO ~SetGlobal("Dorn_Door","GLOBAL",1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #8017 /* ~What if I want to stay and make myself at home?~ */ DO ~SetGlobal("Dorn_Door","GLOBAL",1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #8018 /* ~Okay, okay! I'll get out of your hair.~ */ DO ~SetGlobal("Dorn_Door","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #8019 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #8021 /* ~You're determined to disturb me, aren't you? Well, you are currently trespassing within my home, a watchtower constructed by the dwarves who used to inhabit this complex. They called it Dorn's Deep.~ */
  IF ~~ THEN REPLY #8022 /* ~Please continue.~ */ GOTO 13
  IF ~~ THEN REPLY #8023 /* ~Actually, let me ask you about something else.~ */ GOTO 9
  IF ~~ THEN REPLY #8024 /* ~That's all I need to know for now. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #8025 /* ~The area was overrun by orcs and their like many, many ages ago, and now the filthy creatures have taken up residence in some of the upper chambers of the complex. Fortunately, they haven't managed to dig down any farther or I might have to deal with far more pests than the occasional myconid.~ */
  IF ~~ THEN REPLY #8027 /* ~What is "down farther"?~ */ GOTO 14
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 9
  IF ~~ THEN REPLY #8029 /* ~Thank you for that information. I'll be on my way now.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8030 /* ~According to some of the writings I've uncovered in the surrounding area, it is where the dwarves interred their dead. So, anything's liable to be wandering around down there.~ */
  IF ~  GlobalLT("Bandoth_Quest","GLOBAL",2)
~ THEN REPLY #8031 /* ~Do you know how to get down there?~ */ GOTO 15
  IF ~~ THEN REPLY #8028 /* ~Let me ask you about something else.~ */ GOTO 9
  IF ~~ THEN REPLY #8033 /* ~Very interesting. Well, I'll leave your home now.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #8034 /* ~Well, seeing as that you're already outstaying your "welcome," I'm afraid I'll require a service from you for that answer.~ */
  IF ~~ THEN REPLY #8035 /* ~And what would that be?~ */ GOTO 16
  IF ~~ THEN REPLY #8036 /* ~I think I'll pass. Can you answer another question for me?~ */ GOTO 9
  IF ~~ THEN REPLY #8037 /* ~On second thought, I'd better be going now.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #8038 /* ~I sent my apprentice off to find razorvine extract, and he hasn't returned in days. I'm afraid he may have run foul of some of the less desirable occupants of these caves.~ */
  IF ~  PartyHasItem("razor")
~ THEN REPLY #8039 /* ~I found this container of razorvine extract on a dead body lying within an Ettin lair just south of here.~ */ DO ~TakePartyItem("razor")
AddXP2DA("Level_9_Easy")
DisplayStringNoNameDlg(Myself,19533)
SetGlobal("Bandoth_Quest","GLOBAL",2)
~ GOTO 20
  IF ~~ THEN REPLY #8041 /* ~What importance does razorvine extract serve?~ */ GOTO 17
  IF ~~ THEN REPLY #8042 /* ~Actually, I think I'll pass. I'm rather busy right now. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #8043 /* ~Well, to begin with, it won't grow within the Prime Material Plane, so it's extremely hard to come by. There are countless magical proper... why am I even explaining this to you? If you can find my apprentice and help him back here, I will provide you with the information you need, and get you on your way.~ */
  IF ~~ THEN REPLY #8045 /* ~I'll see what I can do.~ */ DO ~SetGlobal("Bandoth_Quest","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #8046 /* ~I can find your apprentice, for a price.~ */ GOTO 19
  IF ~~ THEN REPLY #8047 /* ~I'm not ready to take on any tasks at the moment, but I would like some more information from you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 18 // from: 17.0 19.0
  SAY #8048 /* ~Off with you then, and don't disturb me again until you've found him.~ */
  IF ~~ THEN REPLY #8049 /* ~I'm on my way.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #8050 /* ~If my offer of information to the whereabouts of the entrance to an ancient, treasure-laden crypt is not sufficient, I'm confident another adventurer will be along shortly to offer his hand.~ */
  IF ~~ THEN REPLY #8051 /* ~All right, all right, I'll try and find him.~ */ DO ~SetGlobal("Bandoth_Quest","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #8052 /* ~Probably so. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 2.0 16.0
  SAY #8053 /* ~The extract, but not the apprentice... most disturbing, the container for this. I suppose I shall have to find another boy wet behind the ears.~ */
  IF ~~ THEN REPLY #8054 /* ~And my information?~ */ DO ~SetGlobal("Dorn_Door","GLOBAL",1)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #8057 /* ~Oh right, right. If you travel along the paths south of my home, you'll eventually come across a chasm and bridge. Travel across that bridge and you'll find yourself at the entrance to the old dwarven compound. Inside, you'll need to find a room adorned with a number of statues of dwarven warriors. If you search carefully along the wall where they stand, you'll find a hidden door that will lead to lower regions of the Deep.~ */
  IF ~~ THEN REPLY #8059 /* ~Thank you for the information.~ */ DO ~AddJournalEntry(5072,QUEST)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #8067 /* ~I believe further acquaintance serves us no purpose, so I bid you farewell. I believe you know the way out.~ */
  IF ~~ THEN REPLY #8068 /* ~Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 0.4 1.3 3.0 4.3
  SAY #8069 /* ~I do believe I read something about that at one time. It is a circular puzzle with three rings of plates. Each ring has a plate that disarms the other plates on that particular ring. From what else I've learned, I can't imagine that being a healthy puzzle to do guesswork on. There must be something somewhere that would take the mystery out of which plates to take up residency on. Oh, I believe the puzzle is located behind a secret door that exists behind one of the statues in the room with the round table.~ */
  IF ~~ THEN REPLY #8070 /* ~I'll see what I can find.~ */ DO ~AddJournalEntry(5071,QUEST)
~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #8071 /* ~On second thought, perhaps you should just go with your intuition. That way I can be relatively sure you'll not be paying me another unexpected visit.~ */
  IF ~~ THEN REPLY #8073 /* ~All right, that does it. Defend yourself, you bitter old hermit.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #8074 /* ~Thanks, but I'll trust your first suggestion. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 3.3 4.0
  SAY #8075 /* ~Come to think of it, I have felt something peculiar in the air as of late. An evil disturbance, you say? And you found this down below?~ */
  IF ~~ THEN REPLY #8076 /* ~Yes, on both counts.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #8077 /* ~I... I... I can only imagine one thing that would cause a disturbance so powerful as to allow you and I to feel it. If you excuse me, I need to uh, locate something.~ */
  IF ~~ THEN REPLY #8078 /* ~No problem.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 9.0
  SAY #8079 /* ~Ahh yes, the pooor umber hulk. One can only hope the orogs finally discover him digging into oblivion down there. Do you realize that he created those beasts?~ */
  IF ~~ THEN REPLY #8080 /* ~He may have mentioned something about it.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #8081 /* ~And most displeased with their new forms. Giving them the gift of enhanced logic only compounded their anger with that spineless transmuter. A perfect sentence for his practices, I say. I hope they discover and "transmute" him to little pieces, lest he burrow every remaining bit of earth below my home!~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #8083 /* ~I'll leave you to your work. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 9.1
  SAY #8084 /* ~I remember reading of an elven girl who arrived to help the dwarves in their time of need, but the details of such are escaping with my patience at the moment.~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #8085 /* ~Enough for now. I'll be leaving.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 6.0
  SAY #8086 /* ~So?~ */
  IF ~~ THEN REPLY #8087 /* ~So?! I'm a hero!~ */ GOTO 31
  IF ~~ THEN REPLY #8089 /* ~Doesn't that impress you at all? Doesn't it beg for at least SOME emotional response?~ */ GOTO 31
  IF ~~ THEN REPLY #8090 /* ~Forget it, then.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 30.0 30.1
  SAY #8093 /* ~You know what would be rather impressive? You shutting that gaping hole of yours. You adventurers! Are you all the same? Do you think that because you somehow managed to solve one small problem in one tiny, insignificant portion of this world that somehow your actions should serve as a measure for all that which is ethical, just, and righteous? Bah! You'd probably rob my place blind if I were not standing within it.~ */
  IF ~~ THEN REPLY #8094 /* ~I think you have me all wrong.~ */ EXIT
  IF ~~ THEN REPLY #8097 /* ~Actually, I was thinking about robbing it with you in it.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #8098 /* ~Enough, old man! I'll leave!~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 9.6
  SAY #10496 /* ~Perhaps... although you'd better not be wasting my time with ridiculous odds and ends.~ */
  IF ~~ THEN REPLY #10497 /* ~Let's trade.~ */ DO ~StartStore("Bandoth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10498 /* ~On second thought, I'd rather ask you something.~ */ GOTO 9
  IF ~~ THEN REPLY #10499 /* ~Never mind. I'll leave you to your work.~ */ EXIT
END
