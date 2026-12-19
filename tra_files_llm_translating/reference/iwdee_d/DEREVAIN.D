// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEREVAIN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEREVAIN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #386 /* ~Well met, friend. I am Erevain Blacksheaf of Evereska. It has been many moons since I have seen friendly faces. Despite the dreary nature of our current locale, Easthaven is a welcome sight for these elven eyes.~ */
  IF ~~ THEN REPLY #399 /* ~Hello. I'm <GABBER>. Tell me, Erevain, have you seen much in your travels?~ */ DO ~SetGlobal("Erevain_Met","GLOBAL",1)
~ GOTO 1
  IF ~  !Race(LastTalkedToBy,ELF)
~ THEN REPLY #400 /* ~An elf, eh? What in the Nine Hells are you doing up here?~ */ DO ~SetGlobal("Erevain_Met","GLOBAL",1)
~ GOTO 2
  IF ~  Race(LastTalkedToBy,ELF)
~ THEN REPLY #401 /* ~Well met, brother. How goes your journey?~ */ DO ~SetGlobal("Erevain_Met","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #402 /* ~What's wrong with the locale? There's nothing wrong with a little bit of chilly weather.~ */ DO ~SetGlobal("Erevain_Met","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #403 /* ~Yeah, she's a beaut, isn't she? Well, I must be off. Farewell.~ */ DO ~SetGlobal("Erevain_Met","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #34504 /* ~When I set out from Evereska, I was used to a peaceful life. I had no idea what wonders and horrors the life of adventure would bring to my ever-changing doorstep. I'm glad I didn't go on the Retreat twenty years ago.~ */
  IF ~  CheckStatLT(LastTalkedToBy,9,CHR)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #405 /* ~Hmph! That's why it's called "adventure," stupid elf-person.~ */ GOTO 4
  IF ~~ THEN REPLY #406 /* ~Horror, eh? Let me tell you about horror. Have you ever sliced a man from his belly to his throat? Or watched a man gasp his last breath as you hold his pulsating heart in your hand? Well... have you?~ */ DO ~IncrementGlobal("Chaotic_Erevain_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 5
  IF ~~ THEN REPLY #407 /* ~There doesn't seem to be much adventure around here, friend.~ */ GOTO 7
  IF ~~ THEN REPLY #408 /* ~Do you know of any other adventurers in Easthaven?~ */ GOTO 12
  IF ~  !Race(LastTalkedToBy,ELF)
~ THEN REPLY #409 /* ~What is "the Retreat"?~ */ GOTO 6
  IF ~~ THEN REPLY #411 /* ~Well, it was nice talking to you, but I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #388 /* ~Yes, I am an elf. I am "up here" because I have decided to explore the world before participating in the Retreat.~ */
  IF ~  !Race(LastTalkedToBy,ELF)
~ THEN REPLY #412 /* ~What is "the Retreat"?~ */ GOTO 6
  IF ~  CheckStatLT(LastTalkedToBy,9,CHR)
~ THEN REPLY #413 /* ~Yeah, yeah, yeah. The Retreat. I gotcha. So... hear any good rumors lately?~ */ GOTO 9
  IF ~  CheckStatGT(LastTalkedToBy,8,CHR)
~ THEN REPLY #414 /* ~Being a traveler, you must hear a lot of interesting things. Have you heard anything interesting lately?~ */ GOTO 9
  IF ~  CheckStatLT(LastTalkedToBy,6,CHR)
CheckStatLT(LastTalkedToBy,6,INT)
CheckStatLT(LastTalkedToBy,6,WIS)
~ THEN REPLY #417 /* ~Ooooh! Ooooh! An elf! Are you a Bladesinger? Can you wield two weapons at the same time? Can you dodge Fireballs and sleep upside-down in trees? Ooooh! Ooooh! Tell me you can!~ */ GOTO 8
  IF ~  CheckStatLT(LastTalkedToBy,9,CHR)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #418 /* ~So you came to Icewind Dale? Elf, you're stupid. This place is stupid too.~ */ GOTO 4
  IF ~~ THEN REPLY #419 /* ~Good luck with your travels. It was nice talking to you, but I have to go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #389 /* ~Ah, I suppose it's fine. I'm just used to the sunny climate of my homeland. This place is like an icy anvil where the hammer of Auril smashes down upon us, leaving the landscape barren and the horizon foreboding in every direction.~ */
  IF ~  CheckStatLT(LastTalkedToBy,9,CHR)
~ THEN REPLY #420 /* ~Yeah, yeah, yeah. It's not fun. I gotcha. So... hear any good rumors lately?~ */ GOTO 9
  IF ~  CheckStatGT(LastTalkedToBy,8,CHR)
~ THEN REPLY #421 /* ~True, true. Being a traveler, you must hear a lot of interesting things. Have you heard anything interesting lately?~ */ GOTO 9
  IF ~~ THEN REPLY #422 /* ~Yeah, I suppose you're right. I have to be getting back to the "icy anvil" myself. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.4 6.0 7.1 8.1 10.0
  SAY #390 /* ~Answer me, Corellon... why do I always have to get the idiots?~ */
  IF ~  CheckStatLT(LastTalkedToBy,6,INT)
~ THEN REPLY #423 /* ~Who you calling id-jut?! I are saying fare-well.~ */ DO ~SetGlobal("Erevain_Jerk","GLOBAL",1)
~ EXIT
  IF ~  CheckStatGT(LastTalkedToBy,5,INT)
~ THEN REPLY #424 /* ~Yeah? I'm an idiot? Well... you're a little pointy-eared tree-hugger! Elfy! Ha! Yeah! How do you like THAT, Mister Elfy Elf-Face? Farewell... elfy.~ */ DO ~SetGlobal("Erevain_Jerk","GLOBAL",1)
~ EXIT
  IF ~  CheckStatGT(LastTalkedToBy,5,INT)
~ THEN REPLY #425 /* ~Oh, so I'm an idiot, am I? Why don't you step a little closer and say that? Let's see what you're made of, pansy.~ */ DO ~SetGlobal("Erevain_Jerk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #391 /* ~Uh... no. I can't say that I have. I think I have to be going now. It was... nice talking to you, friend. Sweet water and light laughter... I guess.~ */
  IF ~~ THEN REPLY #426 /* ~Walk in darkness, "friend." Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.4 2.0
  SAY #34505 /* ~The Retreat is the gradual migration of Tel'Quessir to the isle of Evermeet. It should only take a few hundred years for all of the People to complete the migration. Until then, I've decided to explore the rest of Faerûn.~ */
  IF ~  CheckStatLT(LastTalkedToBy,8,CHR)
!Race(LastTalkedToBy,ELF)
~ THEN REPLY #427 /* ~That sounds stupid. Elves are such dummies.~ */ GOTO 4
  IF ~~ THEN REPLY #428 /* ~Interesting. Hear any good rumors on your way here?~ */ GOTO 9
  IF ~~ THEN REPLY #429 /* ~Do you know of any other adventurers in Easthaven?~ */ GOTO 12
  IF ~~ THEN REPLY #430 /* ~I wish you well on your travels. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2 12.1
  SAY #393 /* ~You'd be surprised. Adventure can leap out at you in the most unlikely form and at the most unexpected time.~ */
  IF ~~ THEN REPLY #431 /* ~Hmm. Thanks for the advice. Have any other information to share?~ */ GOTO 9
  IF ~  CheckStatLT(LastTalkedToBy,12,WIS)
~ THEN REPLY #432 /* ~Yeah, whatever. Anyone tries to pull one over on me and I'll take 'em out so quickly I'll be a LEGEND in these parts. Move over, heroes, there's a new shire-reeve in town. I'm so fast I can practically dance on the tip of a sword. WHOOSH! WHOOSH! Watch me go!~ */ GOTO 4
  IF ~~ THEN REPLY #433 /* ~I'll keep that in mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.3
  SAY #34506 /* ~Grrrr. GRRRRR. NO! NO! NO! NOOOOOO! Why does everyone keep asking me that?!~ */
  IF ~~ THEN REPLY #434 /* ~Uh oh. Farewell.~ */ DO ~SetGlobal("Erevain_Jerk","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #435 /* ~Pray to your fruity gods, elfboy. It's time for your head to "retreat" from your body.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 2.1 2.2 3.0 3.1 6.1 7.0 10.1 12.0
  SAY #395 /* ~Well, I haven't heard any rumors lately. However, when I traveled through Kuldahar, I had a strange feeling about something in that valley. It's more than just the weather that bothered me. Something seemed amiss in the mountains, the trees, even the clouds in the sky. Something was out of place. Something was... wrong.~ */
  IF ~  CheckStatGT(LastTalkedToBy,9,WIS)
~ THEN REPLY #436 /* ~Now that you mention it, something does seem out of place. I can't quite put my finger on it, but... yes. Something's been odd about the weather. Be careful in your travels. Farewell.~ */ EXIT
  IF ~  CheckStatLT(LastTalkedToBy,10,WIS)
~ THEN REPLY #440 /* ~Eh? I haven't noticed anything. Thanks for talking, though. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #441 /* ~Interesting. Thanks for the advice. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Erevain_Jerk","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #396 /* ~Well met again, friends.~ */
  IF ~  !Race(LastTalkedToBy,ELF)
~ THEN REPLY #442 /* ~I'm not your friend, elfling.~ */ GOTO 4
  IF ~~ THEN REPLY #34507 /* ~Greetings. Have you heard any rumors in your travels?~ */ GOTO 9
  IF ~~ THEN REPLY #34508 /* ~Well met, Erevain. Just thought I'd greet you in passing. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Erevain_Jerk","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #397 /* ~Oh. You again. Leave me alone, please. I'm not interested in talking to you.~ */
  IF ~~ THEN REPLY #445 /* ~Uh... farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 1.3 6.2
  SAY #398 /* ~Yes. I've heard the locals are forming an expedition into the Kuldahar Pass to investigate some problems there. I won't be going with them, though I may pass through the area.~ */
  IF ~~ THEN REPLY #446 /* ~Interesting. Have any information to share?~ */ GOTO 9
  IF ~~ THEN REPLY #447 /* ~There doesn't seem to be much adventure around here, friend.~ */ GOTO 7
  IF ~~ THEN REPLY #448 /* ~Thanks for the information. Farewell, Erevain.~ */ EXIT
END
