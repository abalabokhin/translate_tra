// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLEHLAND.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLEHLAND~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8401 /* ~Greetings, SAH! Welcome! Welcome! Don't be taken back by all the wonderful items I have for sale. Come! Come! My name is Lehland, and I'm the proprietor of this establishment.~ */
  IF ~~ THEN REPLY #8402 /* ~Well met. I am called <GABBER>. No insult intended but your "establishment" doesn't seem to be able to service anyone.~ */ GOTO 1
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #8476 /* ~Um... Lehland, I'm a woman, not a man. I'd appreciate it if you didn't call me "sah."~ */ GOTO 12
  IF ~~ THEN REPLY #8403 /* ~Lehland, I'd like to browse some of your fine goods.~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8404 /* ~I don't understand. Why do you tend shop in this destroyed fortress? The Severed Hand was destroyed hundreds of years ago.~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 10.1 12.0
  SAY #8405 /* ~Surely you jest, SAH! Why my store has some of the FINEST wares from across the land! Just look around! Look at that rug hanging on the west wall. Quality of this caliber can only be found from the far reaches of the east.~ */
  IF ~~ THEN REPLY #8406 /* ~Hmmm, perhaps you can show me some of your other quality wares.~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8407 /* ~Can you tell me about the elves of the Hand?~ */ GOTO 3
  IF ~~ THEN REPLY #8408 /* ~I see. I think I'll come back and check your selection then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3 10.3 12.2
  SAY #8409 /* ~Have you been sipping too much elven wine, SAH? The *Severed Hand*? What in Corellon's name is that, SAH? Is that what you southerners call the Hand of the Seldarine? Destroyed? SAH, I do not mean to be insulting, but if you look outside my store, you will see many elves, alive and well, going about their daily business.~ */
  IF ~~ THEN REPLY #8410 /* ~Tell me about the other elves in the Hand.~ */ GOTO 3
  IF ~~ THEN REPLY #8411 /* ~I'd like to see those finer goods you were speaking of.~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8412 /* ~I think *you're* the one that's been hitting the elven wine.~ */ GOTO 4
  IF ~~ THEN REPLY #8413 /* ~Uh, I think I'll go see what they're doing myself. Be well, Lehland.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #8414 /* ~Of course, SAH! As you have probably noticed, The Hand of the Seldarine is more of a fortress. We are always in constant preparation for battle against the dark horde of the North. As you have seen, the levels below house the majority of the elven forces.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #8415 /* ~SAH! I would kindly ask you to take your business elsewhere until you can speak in a more civilized manner! Good day.~ */
  IF ~~ THEN REPLY #8416 /* ~Farewell, Lehland.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 6.0 7.0 8.0 9.0 11.0
  SAY #8417 /* ~Some would call Corellon Tower the place where many, if not all, of the important decisions are made regarding the Ar'Tel'Quessir of the North. As of late, most of our time has been spent in preparing a defense against the horde—almost as if the fight was going to be taken to our front door. But fear not, SAH! The Ar'Tel'Quessir of the North will crush the Horde long before their feet touch this fortress.~ */
  IF ~~ THEN REPLY #8418 /* ~Tell me about Shevarash Tower.~ */ GOTO 6
  IF ~~ THEN REPLY #8419 /* ~Can you tell me about Sehanine Tower?~ */ GOTO 7
  IF ~~ THEN REPLY #8420 /* ~I'm interested in hearing about Labelas Tower.~ */ GOTO 8
  IF ~~ THEN REPLY #8421 /* ~Solonor Tower—tell me what you know of it.~ */ GOTO 9
  IF ~~ THEN REPLY #8422 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.1 8.1 9.1 11.1
  SAY #8424 /* ~In Shevarash Tower, you will find where the armed forces of the Ar'Tel'Quessir of the North train and equip themselves for battle. From blade to bow, Kaylessa takes every elf and hones them to do battle with the horde. Perhaps she can give you a few lessons as well, SAH.~ */
  IF ~~ THEN REPLY #8425 /* ~Tell me about Corellon Tower.~ */ GOTO 5
  IF ~~ THEN REPLY #8426 /* ~Can you tell me about Sehanine Tower?~ */ GOTO 7
  IF ~~ THEN REPLY #8427 /* ~I'm interested in hearing about Labelas Tower.~ */ GOTO 8
  IF ~~ THEN REPLY #8428 /* ~Solonor Tower—tell me what you know of it.~ */ GOTO 9
  IF ~~ THEN REPLY #8429 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.1 8.2 9.2 11.2
  SAY #8431 /* ~Deep within Sehanine Tower is where we enchant the weapons and armor used against the horde. It is one of our most heavily guarded towers to ensure that the craft as well as its items do not fall in the wrong hands. If that were to happen, it could easily turn the tide of the war against us.~ */
  IF ~~ THEN REPLY #8425 /* ~Tell me about Corellon Tower.~ */ GOTO 5
  IF ~~ THEN REPLY #8433 /* ~Can you tell me about Shevarash Tower?~ */ GOTO 6
  IF ~~ THEN REPLY #8420 /* ~I'm interested in hearing about Labelas Tower.~ */ GOTO 8
  IF ~~ THEN REPLY #8421 /* ~Solonor Tower—tell me what you know of it.~ */ GOTO 9
  IF ~~ THEN REPLY #8422 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.2 7.2 9.3 11.3
  SAY #8439 /* ~As you wish, SAH! Labelas Tower is where the wizards of the Hand spend their time if they are not busy within Sehanine Tower. Inside is one of the most extensive libraries covering elven history and lore in the realms. Located on the highest level of the tower is one of our pinnacle achievements, the Astrolabe. There, Larrel and his wizards study everything regarding time and the stars.~ */
  IF ~~ THEN REPLY #8425 /* ~Tell me about Corellon Tower.~ */ GOTO 5
  IF ~~ THEN REPLY #8433 /* ~Can you tell me about Shevarash Tower?~ */ GOTO 6
  IF ~~ THEN REPLY #8447 /* ~I'm interested in hearing about Sehanine Tower.~ */ GOTO 7
  IF ~~ THEN REPLY #8421 /* ~Solonor Tower—tell me what you know of it.~ */ GOTO 9
  IF ~~ THEN REPLY #8422 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.3 6.3 7.3 8.3 11.4
  SAY #8451 /* ~Within this tower is where our devout priests reside. They provide various clerical services to us as well as tend to the sick and wounded. If you should ever need their services, they are at your disposal, SAH.~ */
  IF ~~ THEN REPLY #8425 /* ~Tell me about Corellon Tower.~ */ GOTO 5
  IF ~~ THEN REPLY #8433 /* ~Can you tell me about Shevarash Tower?~ */ GOTO 6
  IF ~~ THEN REPLY #8447 /* ~I'm interested in hearing about Sehanine Tower.~ */ GOTO 7
  IF ~~ THEN REPLY #8455 /* ~Labelas Tower—tell me what you know of it.~ */ GOTO 8
  IF ~~ THEN REPLY #8422 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #8458 /* ~Welcome back, SAH! I see you've returned to purchase some of my fine goods!~ */
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #8476 /* ~Um... Lehland, I'm a woman, not a man. I'd appreciate it if you didn't call me "sah."~ */ GOTO 12
  IF ~~ THEN REPLY #8459 /* ~We meet again, Lehland. No further insult intended, but your "establishment" *still* doesn't seem to be able to service anyone.~ */ GOTO 1
  IF ~~ THEN REPLY #8403 /* ~Lehland, I'd like to browse some of your fine goods.~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8461 /* ~I don't understand. Why do you tend shop in this destroyed fortress? The Severed Hand was destroyed hundreds of years ago.~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.0
  SAY #8463 /* ~The level you are standing on is a commons area where you will find our festhall, tavern, and the store of yours truly, me. From this level, you can obviously see the five towers that protrude from here: Corellon Tower, Shevarash Tower, Sehanine Tower, Labelas Tower, and Solonor Tower.~ */
  IF ~~ THEN REPLY #8425 /* ~Tell me about Corellon Tower.~ */ GOTO 5
  IF ~~ THEN REPLY #8433 /* ~Can you tell me about Shevarash Tower?~ */ GOTO 6
  IF ~~ THEN REPLY #8466 /* ~What do you know about Sehanine Tower?~ */ GOTO 7
  IF ~~ THEN REPLY #8420 /* ~I'm interested in hearing about Labelas Tower.~ */ GOTO 8
  IF ~~ THEN REPLY #8421 /* ~Solonor Tower—tell me what you know of it.~ */ GOTO 9
  IF ~~ THEN REPLY #8422 /* ~Can I see what you have for sale?~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8470 /* ~I will go see the towers for myself. Thank you, Lehland.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 0.1 10.0
  SAY #8471 /* ~A clever jest indeed, SAH! The title is irrespective of sex—it is used for ALL southerners, whether they swing a sword beneath their belt or not. Please accept my apologies, and take no offense at my words, SAH! I invite you to look through my shop, see if anything catches your eye.~ */
  IF ~~ THEN REPLY #8472 /* ~No insult intended, Lehland, but your "establishment" doesn't seem to be able to service anyone.~ */ GOTO 1
  IF ~~ THEN REPLY #8403 /* ~Lehland, I'd like to browse some of your fine goods.~ */ DO ~StartStore("SHLehlan",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8404 /* ~I don't understand. Why do you tend shop in this destroyed fortress? The Severed Hand was destroyed hundreds of years ago.~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END
