// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTOWNGEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTOWNGEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from: 1.3 2.0 3.1 4.1 5.0 6.2 7.1 8.1 9.0 10.1 11.1 12.0 13.2 14.2 15.0 16.0 17.1 18.0 19.1 21.0 22.1 23.1 24.2 25.1 26.1 27.0 28.1 29.1 30.0 31.0 32.0 33.0 34.0 35.0 36.2 37.1 38.0 39.1 40.0 41.0 57.3 58.3 59.2 60.2 61.2 62.2 64.0 65.0 66.0 66.1 67.0 67.1 68.0 68.1
  SAY #365 /* ~Easthaven? Lived here for quite a span, I have. Things have been getting worse of late, though.~ */
  IF ~  Global("Easthaven_Rumor","GLOBAL",0)
~ THEN REPLY #366 /* ~Do you mean the weather?~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 31
  IF ~  Global("Easthaven_Rumor","GLOBAL",1)
~ THEN REPLY #34501 /* ~Worse? How?~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 32
  IF ~  Global("Easthaven_Rumor","GLOBAL",2)
~ THEN REPLY #368 /* ~I've heard some talk of goblins and orcs.~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 33
  IF ~  Global("Easthaven_Rumor","GLOBAL",3)
~ THEN REPLY #369 /* ~I've heard talk about goblins, orcs, and even a wolf. Is that what you mean?~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 34
  IF ~  Global("Easthaven_Rumor","GLOBAL",4)
~ THEN REPLY #370 /* ~I've heard some rumors about creatures sighted outside of town. What have you heard?~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 35
  IF ~  Global("Easthaven_Rumor","GLOBAL",5)
~ THEN REPLY #371 /* ~Between the weather and missing caravans, the people seem to be handling the troubles pretty well.~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 36
  IF ~  Global("Easthaven_Rumor","GLOBAL",6)
~ THEN REPLY #372 /* ~Any other monster sightings recently?~ */ DO ~IncrementGlobal("Easthaven_Rumor","GLOBAL",1)
~ GOTO 39
  IF ~  Global("Easthaven_Rumor","GLOBAL",7)
~ THEN REPLY #373 /* ~I've heard some rumors along those lines. Can you tell me anything about the townsfolk?~ */ DO ~SetGlobal("Easthaven_Rumor","GLOBAL",0)
~ GOTO 40
  IF ~~ THEN REPLY #34502 /* ~Do you know where I can find Hrothgar's house?~ */ GOTO 28
  IF ~~ THEN REPLY #375 /* ~Can you tell me a little about the town?~ */ GOTO 22
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Race(LastTalkedToBy,DWARF)
NumberOfTimesTalkedTo(0)
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #377 /* ~Another dwarf in town, I see. You with Hildreth? I figure you dwarves might be looking to take back some of your old cities in the Spine of the World.~ */
  IF ~  Global("Know_Hildreth","GLOBAL",0)
~ THEN REPLY #378 /* ~Hildreth?~ */ GOTO 2
  IF ~  Global("Know_Hildreth","GLOBAL",1)
~ THEN REPLY #34503 /* ~No, Hildreth and I being in Easthaven is just a coincidence.~ */ GOTO 3
  IF ~~ THEN REPLY #380 /* ~Old cities?~ */ GOTO 3
  IF ~~ THEN REPLY #381 /* ~No, actually I just wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 57.0 58.0
  SAY #383 /* ~Aye, I think that's her name—she came into town a few days ago. Have to say, I thought she was a man at first, with that beard and all. Can't see how you dwarves get used to it.~ */
  IF ~~ THEN REPLY #384 /* ~Hildreth... I may go look for her after we speak, then. I wanted to ask you about Easthaven first, though.~ */ GOTO 0
  IF ~~ THEN REPLY #385 /* ~What was that you said about old cities?~ */ GOTO 3
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #6518 /* ~You realize, of course, *I* am a woman. And I like my beard VERY much, thank you.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #6518 /* ~You realize, of course, *I* am a woman. And I like my beard VERY much, thank you.~ */ GOTO 16
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #6520 /* ~Well, hell, it's no more disturbing to us than seeing those hatchet-chins your women have. Makes my stomach churn.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #6520 /* ~Well, hell, it's no more disturbing to us than seeing those hatchet-chins your women have. Makes my stomach churn.~ */ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2 2.1 57.1 57.2 58.1 58.2
  SAY #6528 /* ~You don't need to play the innocent with me, friend. I know you're looking to take back one of those gold-filled dwarven cities from those goblinoid bastards, aren't you? What—Lower Dorn's Deep, Upper Dorn's Deep?~ */
  IF ~~ THEN REPLY #6529 /* ~I'm not familiar with those places. What are they?~ */ GOTO 4
  IF ~~ THEN REPLY #6530 /* ~Neither—I just wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #6532 /* ~Hmmmm. Maybe you *are* fresh to those names. Here tell, Lower and Upper Dorn's Deep were dwarven citadels that fell to the goblins a few hundred years ago. The dwarves were supposed to have an alliance with the elves, but it fell apart, and the orcs and goblins ran rampant over the region. Probably still some great treasures lying around in those halls, too... but I don't need to tell you that.~ */
  IF ~  Global("Dwarf_Cash","GLOBAL",0)
~ THEN REPLY #6604 /* ~Hmmmm. Well, maybe I *am* looking to take them back. If you were willing to contribute some to the expedition, I'm sure the dwarves would return your contribution a hundred-fold... but I'm not making any promises, mind you.~ */ DO ~SetGlobal("Dwarf_Cash","GLOBAL",1)
GiveItemCreate("Misc22",LastTalkedToBy,0,0,0)
~ GOTO 5
  IF ~~ THEN REPLY #6611 /* ~I see. Look, I have some questions about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #6825 /* ~Hells, good enough risk for me... here, I've got a little "nest egg" stored up just for such a chance. Take it—if you dwarves take back Upper and Lower Dorn's, I'll be waiting for the return.~ */
  IF ~~ THEN REPLY #382 /* ~Excellent, it's a deal then. But before I go on my, uh, secret dwarven expedition, I wanted to ask you some things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Race(LastTalkedToBy,ELF)
NumberOfTimesTalkedTo(0)
RandomNum(3,1)
~ THEN BEGIN 6 // from:
  SAY #6879 /* ~Damn, first one elf, then another. Thought your kind didn't venture too far north.~ */
  IF ~~ THEN REPLY #6880 /* ~Another elf? What other elf are you speaking of?~ */ GOTO 7
  IF ~  Global("Erevain_Met","GLOBAL",1)
~ THEN REPLY #6885 /* ~Is that other elf Erevain at the Snowdrift Inn?~ */ GOTO 8
  IF ~~ THEN REPLY #6886 /* ~We do now. I had some questions about Easthaven that perhaps you could answer.~ */ GOTO 0
  IF ~~ THEN REPLY #6887 /* ~Our "kind"... as you put it... has been everywhere *already*. Much of what you humans build your shanty towns upon was explored by elves long before you ever came here.~ */ GOTO 9
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 59.0 60.0
  SAY #6894 /* ~There's some elf with an enchanted blade up at the Snowdrift Inn. Didn't catch his name. Air-vain, or something. Queer-looking fellow.~ */
  IF ~  Global("Erevain_Met","GLOBAL",1)
~ THEN REPLY #6902 /* ~His name is "Erevain," and he looks quite normal to me.~ */ GOTO 9
  IF ~~ THEN REPLY #6903 /* ~Maybe I'll go see if I can find him. I had some questions about Easthaven first, however.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1 59.1 60.1
  SAY #6923 /* ~Aye, that's his name. Queer-looking sort. Just came in a few days ago.~ */
  IF ~~ THEN REPLY #6926 /* ~He looks *quite* normal to me.~ */ GOTO 9
  IF ~~ THEN REPLY #6932 /* ~Yes, we've met. I had some questions about Easthaven that perhaps you could answer.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.3 7.0 8.0 60.3
  SAY #6936 /* ~Whoa, now... didn't mean any offense. Just speaking my mind is all. Sorry if it came out wrong.~ */
  IF ~~ THEN REPLY #6940 /* ~Apology accepted. I had some questions about Easthaven that perhaps you could answer.~ */ GOTO 0
  IF ~~ THEN REPLY #6941 /* ~In the future, keep the few thoughts you possess to yourself. Now farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Race(LastTalkedToBy,GNOME)
NumberOfTimesTalkedTo(0)
Global("Spoke_Gnome","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #6946 /* ~You Fiddlebender? I've heard of you—you live in that wrecked airship in Kuldahar, don't you?~ */
  IF ~~ THEN REPLY #6947 /* ~No, no, I don't. Who's "Fiddlebender"?~ */ DO ~SetGlobal("Spoke_Gnome","GLOBAL",1)
~ GOTO 11
  IF ~~ THEN REPLY #6948 /* ~Er, no... I wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #6950 /* ~"Who's Fiddlebender"? Huh. Well, I heard he was a gnome who took up shop in Kuldahar, the town south of here. You sure you haven't heard of him? I thought the two of you might be related.~ */
  IF ~~ THEN REPLY #6957 /* ~No—but I'm interested to hear about this wrecked airship.~ */ GOTO 12
  IF ~~ THEN REPLY #6979 /* ~No, no, we're not. Look, I had some questions about Easthaven.~ */ GOTO 0
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
~ THEN REPLY #6980 /* ~Yeah, we're *all* related because we're gnomes. Our kind really doesn't interbreed as much as you humans do.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
~ THEN REPLY #6980 /* ~Yeah, we're *all* related because we're gnomes. Our kind really doesn't interbreed as much as you humans do.~ */ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #6987 /* ~It's like a ship that floats on the air, lying wrecked right in the middle of Kuldahar. I don't know if Fiddlebender crashed it there or not, but it must be something else. Sure would like to see it.~ */
  IF ~~ THEN REPLY #6988 /* ~I'll have to make sure to see it if I go there. Look, I had some questions about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Race(LastTalkedToBy,GNOME)
NumberOfTimesTalkedTo(0)
Global("Spoke_Gnome","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #6992 /* ~Hey, you're Fiddlebender, aren't you? From Kuldahar?~ */
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
~ THEN REPLY #6995 /* ~Look. I am NOT this "Fiddlebender" person. That's someone else. There's more than one gnome in the whole world, you know.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
~ THEN REPLY #6995 /* ~Look. I am NOT this "Fiddlebender" person. That's someone else. There's more than one gnome in the whole world, you know.~ */ GOTO 16
  IF ~~ THEN REPLY #6948 /* ~Er, no... I wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Race(LastTalkedToBy,HALFLING)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 14 // from:
  SAY #7043 /* ~Well, I'll be twice-damned! Another halfling—seems the North isn't solely a human's land anymore. What brings you here, little one?~ */
  IF ~  Global("Halfling_Aldwin","GLOBAL",0)
~ THEN REPLY #7064 /* ~Another halfling?~ */ DO ~SetGlobal("Halfling_Aldwin","GLOBAL",1)
~ GOTO 17
  IF ~  Global("Halfling_Aldwin","GLOBAL",1)
~ THEN REPLY #7065 /* ~Another halfling? You referring to that halfling that's been seen in the Pass?~ */ GOTO 17
  IF ~~ THEN REPLY #7066 /* ~I wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
~ THEN REPLY #7069 /* ~Why don't you lean a little closer and say that? We 'little ones' are notoriously hard of hearing when we're about to teach a hairy ape some manners.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
~ THEN REPLY #7069 /* ~Why don't you lean a little closer and say that? We 'little ones' are notoriously hard of hearing when we're about to teach a hairy ape some manners.~ */ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 2.2 2.4 11.2 13.0 14.3 17.2
  SAY #7095 /* ~Ha! Simmer down there, little one. No harm meant. Look... you're new here. Try some of the local catch—knucklehead trout are our local delicacy.~ */
  IF ~~ THEN REPLY #7231 /* ~All right, then. Thank you. Look, I had some questions about Easthaven that you might be able to help me with.~ */ DO ~SetGlobal("EH_Race_Hostile","GLOBAL",1)
GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
~ GOTO 0
  IF ~~ THEN REPLY #7232 /* ~Keep your jibes and your fish to yourself, Northerner. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 2.3 2.5 11.3 13.1 14.4 17.3
  SAY #7233 /* ~Whoa—my apologies, friend. Didn't mean any insult. Just trying to be friendly.~ */
  IF ~~ THEN REPLY #7265 /* ~All right, then. I had some questions about Easthaven that you might be able to help me with.~ */ GOTO 0
  IF ~~ THEN REPLY #7274 /* ~Keep your friendliness to yourself, Northerner, lest you make some enemies. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.0 14.1
  SAY #7275 /* ~Aye, there's a caravan merchant—don't recall his name offhand—who's been making his way back and forth through Kuldahar Pass for the last few months. Thought the two of you might be related.~ */
  IF ~~ THEN REPLY #7276 /* ~Where is he now?~ */ GOTO 18
  IF ~~ THEN REPLY #7066 /* ~I wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~  Global("EH_Race_Hostile","GLOBAL",0)
~ THEN REPLY #7278 /* ~Yeah, we're *all* related because we're halflings. Our kind really doesn't interbreed as much as you humans do.~ */ GOTO 15
  IF ~  Global("EH_Race_Hostile","GLOBAL",1)
~ THEN REPLY #7278 /* ~Yeah, we're *all* related because we're halflings. Our kind really doesn't interbreed as much as you humans do.~ */ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #7281 /* ~If the snow's any sign, he's probably holed up in Kuldahar, that big tree town to the south. Not a bad place to be when the snows hit.~ */
  IF ~~ THEN REPLY #7399 /* ~Hmmmm. I wanted to ask you some things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  Class(LastTalkedToBy,BARD_ALL)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 19 // from:
  SAY #7401 /* ~A minstrel! Ha, now you're a sight for cold eyes. Hasn't been much in the way of entertainment since Ol' Jed fell out of his boat last month in Dinneshere, and we had to fish him out before he pickled the lake. So, minstrel, going to regale the Winter's Cradle with a few tales tonight?~ */
  IF ~  Global("Bard_Easthaven","GLOBAL",0)
~ THEN REPLY #7402 /* ~No, I intend to create some new tales during our stay here in the North. I have one concerning our travel here, if you would hear it.~ */ DO ~SetGlobal("Bard_Easthaven","GLOBAL",1)
~ GOTO 20
  IF ~~ THEN REPLY #7403 /* ~Perhaps... but I would hear some tales from you first. It's only fair, is it not? Tell me of Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #7408 /* ~Sure would. Anything'd be better than hearing the wind whistle across the lake. Let's hear it, then.~ */
  IF ~~ THEN REPLY #7410 /* ~All right, then...~ */ DO ~GiveItemCreate("Misc27",LastTalkedToBy,0,0,0)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #7411 /* ~That's fine verse, friend. And quite stirring too—I look forward to hearing more. Take this small bit from me in case I don't make it to the Winter's Cradle tonight—it came from my brother in the south; he's a musician too and said I should pass it along to the next one I meet. It's not much, but it should pay for your stay while you're in town.~ */
  IF ~~ THEN REPLY #7412 /* ~Thank you, you are most kind. But enough of my tales—tell me of Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 0.9
  SAY #7420 /* ~Well, since you're new in town, you'll probably want to get a room at the Snowdrift Inn—it's on the eastern side of town. The innkeeper, Quimby, he's a right enough sort. He should have plenty of rooms available, but he just got an elf guest from the south, so at least one room is taken.~ */
  IF ~~ THEN REPLY #7421 /* ~Can you tell me any more about the town?~ */ GOTO 23
  IF ~~ THEN REPLY #7423 /* ~I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #7425 /* ~Aside from Quimby's inn, there's Pomab's Emporium in the northeast part of town. He can be a right ass, Pomab can, so I hope you don't need to buy anything from that copper-clenching jackal. Wish that damn Calishite had stayed down south with the rest of his kind.~ */
  IF ~~ THEN REPLY #7427 /* ~Can you tell me any more about the town?~ */ DO ~SetGlobal("Know_Messenger","GLOBAL",1)
~ GOTO 24
  IF ~~ THEN REPLY #7423 /* ~I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #7430 /* ~Well, there's the Temple of Tempus, that huge blue-glassed structure to the northwest, run by Everard. Hear tell, Everard's the one who saw that messenger from Kuldahar, if you can believe it. Fellow died right on his doorstep.~ */
  IF ~~ THEN REPLY #7432 /* ~Messenger?~ */ GOTO 25
  IF ~~ THEN REPLY #7433 /* ~Any other places I should see while I'm here?~ */ GOTO 26
  IF ~~ THEN REPLY #7434 /* ~Very well. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #7436 /* ~Aye, some fellow from Kuldahar just collapsed on the threshold of the Temple, all bloody. Surprised he made it as far as he did—no one knows what he wanted, except maybe Hrothgar and Everard.~ */
  IF ~~ THEN REPLY #7433 /* ~Any other places I should see while I'm here?~ */ GOTO 26
  IF ~~ THEN REPLY #7438 /* ~Hmmm. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.1 25.0
  SAY #7440 /* ~You might pay a visit to the scrimshander, Apsel, down to the southwest. He's got some nice pieces of art, if you like that sort of thing.~ */
  IF ~~ THEN REPLY #7442 /* ~What's a scrimshander?~ */ GOTO 27
  IF ~~ THEN REPLY #7434 /* ~Very well. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #7447 /* ~A fishbone carver. Apsel carves the bones of knucklehead trout into little sculptures and such. Fetch a nice price down south, they do.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 0.8
  SAY #7453 /* ~Hrothgar's House is in the center northern part of town—it's the one with the gaps in the overhang. Hrothgar swears he's going to fix it, but I'll believe *that* when I see it. He's always running around trying to take care of everyone else. Why you going to see him, anyway? Planning to join his expedition?~ */
  IF ~~ THEN REPLY #7454 /* ~Expedition?~ */ DO ~SetGlobal("Know_Messenger","GLOBAL",1)
~ GOTO 29
  IF ~~ THEN REPLY #7459 /* ~I was thinking about it. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #7461 /* ~Yeah, word is Hrothgar's been so rattled by that messenger from Kuldahar collapsing dead at the front door of the Temple of Tempus that he wants to put together a band to go see what's going on down south.~ */
  IF ~~ THEN REPLY #7462 /* ~What did this messenger say?~ */ GOTO 30
  IF ~~ THEN REPLY #7463 /* ~Maybe I'll ask him about it. In the meantime, I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #7465 /* ~Damned if I know. Only Everard over at the Temple and Hrothgar would know for sure, I suppose. Still, if it's enough to get the two of them riled up... can't be good.~ */
  IF ~~ THEN REPLY #7466 /* ~Maybe I'll ask them about it. In the meantime, I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 0.0
  SAY #7470 /* ~Aye, the weather's been going from bad to worse. Never seen it get so cold this early in the year, and there's no sign of it letting up. With all this snow, the passes to the south are going to get snowed in early.~ */
  IF ~~ THEN REPLY #7434 /* ~Very well. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 0.1
  SAY #7473 /* ~Well, there's been sighting of some goblins and such in the Pass, if you can believe that. They usually hole up in the Spine of the World and kill each other. Some fool claimed he even saw some orcs outside of town, but I'll wait until he sobers up before giving *that* tale any weight.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 0.2
  SAY #7475 /* ~Not only that, but there's been sighting of a wolf on the outskirts of town, too. We've been keeping an eye out for it, but it seems to be coming around just for a whiff of the fishbone carvings in Apsel's workshop. Damn thing must be starving to risk showing itself around humans, though.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 0.3
  SAY #7477 /* ~Well, there's that and more: One of the boys was out playing, and he swore that he saw a footprint in the snow as large as a man. Assuming he's not telling tales, that would mean giants—but there hasn't been a giant seen in the Pass since... well, damn near since as long as I can remember.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from: 0.4
  SAY #7482 /* ~I'm worried the goblin and orc sightings are tied into the problems we've been having with the caravans of late. Some of them have gone missing, but mostly only the ones coming from the south. At first we thought the snows must be burying 'em, but with goblinoids about, it's more likely *they're* the ones that buried the caravans.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 0.5
  SAY #7485 /* ~Not all of them—Jhonen, one of the steadiest fellows I know, has been going round with some tune he keeps humming and looks like he hasn't been getting much sleep. The troubles must be hitting him harder than we thought.~ */
  IF ~~ THEN REPLY #7486 /* ~He's humming a tune?~ */ GOTO 37
  IF ~  GlobalGT("Siren_Quest","GLOBAL",1)
~ THEN REPLY #7487 /* ~Well, Jhonen was actually being spoken to by a sea spirit, if you can believe that. She wanted to return an ancestral blade to him that was lost at the bottom of the lake.~ */ GOTO 38
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #7492 /* ~Aye, just keeps humming the damn thing over and over. Boy's gonna get an oar in his chops if he keeps it up.~ */
  IF ~  GlobalGT("Siren_Quest","GLOBAL",1)
~ THEN REPLY #7487 /* ~Well, Jhonen was actually being spoken to by a sea spirit, if you can believe that. She wanted to return an ancestral blade to him that was lost at the bottom of the lake.~ */ GOTO 38
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 38 // from: 36.1 37.0 39.0
  SAY #7496 /* ~Oh, *really*? Ha! Good one, stranger, but we Easthaven folks aren't as simple as you might think. Go tell your tales to a merchant if you're looking for some amusement.~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 0.6
  SAY #7499 /* ~Well, I don't know how much weight this carries, but one of the girls says she saw some blue-skinned figure down by the shore. She said whoever it was was singing some song. Probably just her imaginings.~ */
  IF ~  GlobalGT("Siren_Quest","GLOBAL",1)
~ THEN REPLY #7500 /* ~No, she was there all right. She was singing to Jhonen because she loves him and wanted to give him the ancestral blade that belonged to one of his ancestors.~ */ GOTO 38
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 0.7
  SAY #7503 /* ~Most of the folks around here are decent folks, but I'd stay away from Old Jed—he lives in a little shack near the shore of the lake. Grisella at the Winter's Cradle cut him off, so that drunk fool'll try and get you to spot him a tankard. Watch your purse, all right?~ */
  IF ~~ THEN REPLY #7449 /* ~I see. I wanted to ask you some other things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 42 43 44 51 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 41 // from:
  SAY #7506 /* ~Back again? Forget something last time we spoke?~ */
  IF ~~ THEN REPLY #7507 /* ~Just wanted to ask you some questions about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 43 44 51 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
RandomNumLT(3,4)
~ THEN BEGIN 42 // from:
  SAY #17434 /* ~Please—you must get us away from here. Those giants—they'll kill us all if they catch us!~ */
  IF ~~ THEN REPLY #17435 /* ~You're free. No more giants will block your path. How did they get here?~ */ GOTO 45
  IF ~~ THEN REPLY #17430 /* ~You're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ GOTO 49
END

IF WEIGHT #2 /* Triggers after states #: 44 51 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
RandomNum(3,2)
~ THEN BEGIN 43 // from:
  SAY #17431 /* ~You! You're part of the expedition that left with Hrothgar, aren't you? We feared the worst—~ */
  IF ~~ THEN REPLY #17432 /* ~I'm afraid Hrothgar didn't make it. What happened while we were gone?~ */ GOTO 45
  IF ~~ THEN REPLY #17430 /* ~You're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ GOTO 49
END

IF WEIGHT #1 /* Triggers after states #: 51 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
RandomNum(3,1)
~ THEN BEGIN 44 // from:
  SAY #17388 /* ~Thank Tempus you're here! Any longer, and our bodies would have been lining Lac Dinneshere—or the belly of a giant.~ */
  IF ~~ THEN REPLY #17429 /* ~What happened?~ */ GOTO 45
  IF ~~ THEN REPLY #17430 /* ~You're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ GOTO 49
END

IF ~~ THEN BEGIN 45 // from: 42.0 43.0 44.0 56.0
  SAY #17437 /* ~I barely know—it was a day like any other, mayhap more overcast than most. The winds had been picking up all day, and the howling had finally driven us indoors. I was drinking at the Winter's Cradle when a huge shaft of ice tore through the floor and into the ceiling!~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #17438 /* ~We ran from the building, only to see more spears of ice tearing up from the ground—and then the giants came, like great shadows out of the snows. They killed all who resisted, and the others they snatched up and placed within this camp.~ */
  IF ~~ THEN REPLY #17439 /* ~Anyone manage to escape?~ */ GOTO 47
  IF ~~ THEN REPLY #17430 /* ~You're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ GOTO 49
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #17441 /* ~A few, I think. Everard's here with us, and despite the torture, he's been able to help us with the wounded—I haven't seen Jhonen, or Old Jed... and Pomab is nowhere to be found. Maybe they made it to safety. I can only pray.~ */
  IF ~  Global("Freed_Everard","GLOBAL",0)
~ THEN REPLY #17442 /* ~Everard was tortured? Why?~ */ GOTO 48
  IF ~~ THEN REPLY #17430 /* ~You're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ EXIT
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #17443 /* ~I do not know. They took him to that great tower of ice for almost a half-day, then returned him to us, badly wounded. Perhaps there was something in the Temple of Tempus they wanted.~ */
  IF ~~ THEN REPLY #17444 /* ~Hmm. Perhaps I'll speak to Everard. In any event, you're free now—I suggest you get as far from Easthaven as possible. Things may get a lot more violent before we've settled matters here.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 42.1 43.1 44.1 46.1 48.0 52.3
  SAY #17445 /* ~May the gods bless your weapons, friends. And may they see fit to punish those who have attacked our town.~ */
  IF ~  Global("Easthaven_Help","GLOBAL",0)
~ THEN REPLY #17446 /* ~I'm off to the tower, then. And thanks for the blessing—I'll need all the help I can get.~ */ DO ~GiveItemCreate("Potn42",LastTalkedToBy,1,0,0)
GiveItemCreate("Potn17",LastTalkedToBy,3,0,0)
GiveItemCreate("Potn07",LastTalkedToBy,1,0,0)
SetGlobal("Easthaven_Help","GLOBAL",1)
~ GOTO 50
  IF ~  Global("Easthaven_Help","GLOBAL",1)
~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #17448 /* ~Wait—there is one last thing we can do to help you. We have few supplies left, but we were able to hide some healing items before we were taken by the giants. If you're going to enter the tower, please take them. You'll need them more than we will.~ */
  IF ~~ THEN REPLY #8242 /* ~Thank you.~ */ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Dwarven_Expedition_Finished","GLOBAL",0)
Global("Dwarf_Cash","GLOBAL",1)
~ THEN BEGIN 51 // from:
  SAY #17449 /* ~Hey... I remember you—you're part of that dwarven expedition looking to find those old dwarven citadels, right? Easthaven's not much to look at now, I'm afraid.~ */
  IF ~~ THEN REPLY #17450 /* ~Expedition? Oh, yeah, the expedition to reclaim the dwarven citadels... in all the confusion, I'd, uh, forgotten.~ */ DO ~SetGlobal("Dwarven_Expedition_Finished","GLOBAL",1)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #17451 /* ~So do I get a return on my investment? I did lend you that gem a while back, if you recall.~ */
  IF ~~ THEN REPLY #17452 /* ~Sorry, we didn't find any old dwarven citadels brimming with treasure—just old dwarven citadels.~ */ GOTO 53
  IF ~  PartyGoldGT(499)
~ THEN REPLY #17453 /* ~Here's the return on your investment—500 gold coins. You'll need it to help rebuild the town.~ */ DO ~TakePartyGold(500)
~ GOTO 56
  IF ~  PartyGoldLT(500)
~ THEN REPLY #17454 /* ~I'd pay you back, but I don't have enough coins on me at the moment.~ */ GOTO 53
  IF ~~ THEN REPLY #17455 /* ~I think now is hardly the time to be discussing this—your town has been attacked, and you need to get to safety.~ */ GOTO 49
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.2
  SAY #17456 /* ~Just my luck. You'd think I'd crossed Tymora the way life's been throwing "fortunes" at me lately. No matter, then. It was a risk. At least I still have my life.~ */
  IF ~~ THEN REPLY #17457 /* ~You know, we're thinking about, er... mounting one last expedition into that crystal tower and taking the, uh, treasure within—though we could use a little help, if you have any extra gear you could give us. We could, uh, pay you back later.~ */ DO ~GiveItemCreate("Bow05",LastTalkedToBy,0,0,0)
GiveItemCreate("Potn22",LastTalkedToBy,1,0,0)
GiveItemCreate("Potn11",LastTalkedToBy,1,0,0)
GiveItemCreate("Arow10",LastTalkedToBy,20,0,0)
~ GOTO 54
  IF ~~ THEN REPLY #17458 /* ~That you do. You'd best get to safety.~ */ EXIT
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #17459 /* ~Really? Hmm. Well, I... hmm. All right, by the Hells. I was saving these for my escape and for making it through the miles of icy passes outside of Kuldahar, but I think I could part with them. I, uh, found them in Hrothgar's House before the giants attacked.~ */
  IF ~~ THEN REPLY #17460 /* ~Thank you. You know, of course, this does not mean I'm promising you'll get a return on your investment.~ */ GOTO 55
  IF ~~ THEN REPLY #17461 /* ~Excellent. You'd best get to safety.~ */ EXIT
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #17462 /* ~That's a risk I'm willing to take. My motto is, if you're not willing to gamble...~ */
  IF ~~ THEN REPLY #17463 /* ~Indeed. You'd best get to safety.~ */ EXIT
END

IF ~~ THEN BEGIN 56 // from: 52.1
  SAY #17464 /* ~Wh—thanks! Ha! I can't believe my good fortune! I mean, well, outside of my home being destroyed by great shafts of ice and the attack by those giants, this is the windfall I've been waiting for!~ */
  IF ~~ THEN REPLY #17465 /* ~Uh, indeed. Look, what happened here?~ */ GOTO 45
  IF ~~ THEN REPLY #17466 /* ~I suppose so... look, you'd best get to safety.~ */ EXIT
END

IF WEIGHT #11 ~  Race(LastTalkedToBy,DWARF)
NumberOfTimesTalkedTo(0)
RandomNum(3,2)
~ THEN BEGIN 57 // from:
  SAY #17467 /* ~Heh—first Hildreth, then you. Maybe there *is* some truth to you dwarves planning an expedition to take back some of your old cities, eh?~ */
  IF ~  Global("Know_Hildreth","GLOBAL",0)
~ THEN REPLY #378 /* ~Hildreth?~ */ GOTO 2
  IF ~  Global("Know_Hildreth","GLOBAL",1)
~ THEN REPLY #34503 /* ~No, Hildreth and I being in Easthaven is just a coincidence.~ */ GOTO 3
  IF ~~ THEN REPLY #380 /* ~Old cities?~ */ GOTO 3
  IF ~~ THEN REPLY #381 /* ~No, actually I just wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #12 ~  Race(LastTalkedToBy,DWARF)
NumberOfTimesTalkedTo(0)
RandomNumLT(3,4)
~ THEN BEGIN 58 // from:
  SAY #17473 /* ~Heh—just last week, Grisella mentioned some more dwarves might be coming into town. Something about how the dwarves are looking to recover some of their old cities—you here with Hildreth?~ */
  IF ~  Global("Know_Hildreth","GLOBAL",0)
~ THEN REPLY #378 /* ~Hildreth?~ */ GOTO 2
  IF ~  Global("Know_Hildreth","GLOBAL",1)
~ THEN REPLY #34503 /* ~No, Hildreth and I being in Easthaven is just a coincidence.~ */ GOTO 3
  IF ~~ THEN REPLY #380 /* ~Old cities?~ */ GOTO 3
  IF ~~ THEN REPLY #381 /* ~No, actually I just wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #13 ~  Race(LastTalkedToBy,ELF)
NumberOfTimesTalkedTo(0)
RandomNum(3,2)
~ THEN BEGIN 59 // from:
  SAY #17479 /* ~Well, now—been some time since I've seen an elf in this far north. Now they seem to be coming to Easthaven in force.~ */
  IF ~~ THEN REPLY #17480 /* ~Are there other elves in town?~ */ GOTO 7
  IF ~  Global("Erevain_Met","GLOBAL",1)
~ THEN REPLY #17481 /* ~Are you talking about that other elf at the Snowdrift Inn, Erevain?~ */ GOTO 8
  IF ~~ THEN REPLY #17482 /* ~I had some questions about Easthaven that perhaps you could answer.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #14 ~  Race(LastTalkedToBy,ELF)
NumberOfTimesTalkedTo(0)
RandomNumLT(3,4)
~ THEN BEGIN 60 // from:
  SAY #17484 /* ~Damn me—an elf. Thought these climes would be too cold for your kind, yet here you are, two in as many days.~ */
  IF ~~ THEN REPLY #17485 /* ~Two elves? Is there another elf in town?~ */ GOTO 7
  IF ~  Global("Erevain_Met","GLOBAL",1)
~ THEN REPLY #17481 /* ~Are you talking about that other elf at the Snowdrift Inn, Erevain?~ */ GOTO 8
  IF ~~ THEN REPLY #17482 /* ~I had some questions about Easthaven that perhaps you could answer.~ */ GOTO 0
  IF ~~ THEN REPLY #6887 /* ~Our "kind"... as you put it... has been everywhere *already*. Much of what you humans build your shanty towns upon was explored by elves long before you ever came here.~ */ GOTO 9
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #15 ~  Race(LastTalkedToBy,HALFORC)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 61 // from:
  SAY #40695 /* ~You poor thing; another product of those orc raiding parties, I suppose. Well, I won't hold your heritage against you, but you may want to keep your head down. Not everyone is as understanding of oddities as I am.~ */
  IF ~~ THEN REPLY #40696 /* ~Raiding parties?~ */ GOTO 62
  IF ~~ THEN REPLY #40697 /* ~Who are you calling an oddity?~ */ GOTO 63
  IF ~~ THEN REPLY #40698 /* ~I'll take that to heart, thank you. What can you tell me about Easthaven?~ */ GOTO 0
  IF ~~ THEN REPLY #40699 /* ~I must be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 62 // from: 61.0 63.0 65.1
  SAY #40700 /* ~Oh, you know how it goes. Band of orcs rides into a town, steals some of the women, and then a year goes by and suddenly there's a few more orcs running around.~ */
  IF ~~ THEN REPLY #40701 /* ~My parents had a loving relationship, but they did endure some speculation in the city.~ */ GOTO 64
  IF ~~ THEN REPLY #40702 /* ~You don't see many civilized half-orcs around here, do you? Is that why you called me an oddity?~ */ GOTO 63
  IF ~~ THEN REPLY #40703 /* ~Uh... no. Actually, I wanted to ask you about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #40704 /* ~I'm afraid I must be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 63 // from: 61.1 62.1 64.1
  SAY #40705 /* ~I mean no disrespect, of course; I only mean to say that you won't find many half-orcs around these parts. People can be downright close-minded, if you ask me; we could do with a half-orc's strength some days when the wood needs hauling, or when someone's house gets buried in the snow and needs to be shoveled out. Are you good with a shovel?~ */
  IF ~~ THEN REPLY #40706 /* ~I can be, I suppose. What were you saying about raiding parties?~ */ GOTO 62
  IF ~~ THEN REPLY #40707 /* ~Are you saying I'm only good for manual labor?~ */ GOTO 65
  IF ~~ THEN REPLY #40708 /* ~I don't think I'm going to dignify that with a response. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 64 // from: 62.0
  SAY #40709 /* ~People can be just awful, can't they? Not me, though; a person's actions are more important than where they came from, no matter who they are!~ */
  IF ~~ THEN REPLY #40710 /* ~Quite right. I was wondering if you could tell me a bit about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #40711 /* ~Hang on a minute. A second ago you called me an oddity. What was that about?~ */ GOTO 63
  IF ~~ THEN REPLY #40712 /* ~I think I'll be going, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 65 // from: 63.1
  SAY #40713 /* ~No, of course not. But you must admit, your physique does lend itself to a...certain kind of employment. I'm not saying you SHOULD be a farmer, gods know this would be the last logical place for it, I'm only saying that if you WANTED to till fields and chop wood, you would have a distinct advantage over the local fare.~ */
  IF ~~ THEN REPLY #40714 /* ~I'll keep that in mind. Could you tell me a bit about Easthaven?~ */ GOTO 0
  IF ~~ THEN REPLY #40715 /* ~I see. What was that about raiding parties?~ */ GOTO 62
  IF ~~ THEN REPLY #40716 /* ~Thank you for the vote of confidence. I'll be going now.~ */ EXIT
END

IF WEIGHT #16 ~  NumberOfTimesTalkedTo(0)
RandomNum(3,1)
~ THEN BEGIN 66 // from:
  SAY #7416 /* ~Haven't seen you in town before. You come from the south?~ */
  IF ~~ THEN REPLY #7417 /* ~Yes. I wanted to ask you some things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #7418 /* ~Of course. I am a visitor to this town, and there are things I would know.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #17 ~  NumberOfTimesTalkedTo(0)
RandomNum(3,2)
~ THEN BEGIN 67 // from:
  SAY #17492 /* ~Yes? Can I help you with something?~ */
  IF ~~ THEN REPLY #7417 /* ~Yes. I wanted to ask you some things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #7418 /* ~Of course. I am a visitor to this town, and there are things I would know.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #18 ~  NumberOfTimesTalkedTo(0)
RandomNumLT(3,4)
~ THEN BEGIN 68 // from:
  SAY #17497 /* ~I heard there were new faces in town. Did you come with the caravan?~ */
  IF ~~ THEN REPLY #7417 /* ~Yes. I wanted to ask you some things about Easthaven.~ */ GOTO 0
  IF ~~ THEN REPLY #7418 /* ~Of course. I am a visitor to this town, and there are things I would know.~ */ GOTO 0
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END
