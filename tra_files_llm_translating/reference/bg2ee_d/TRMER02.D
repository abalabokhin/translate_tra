// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRMER02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRMER02~

IF ~!Dead("cefald01")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 0 // from:
  SAY #43351 /* ~Greetings, patron. Not local, eh? Be careful around here... people won't be pleased to see you, what with the animal attacks and all.~ */
  IF ~~ THEN REPLY #43352 /* ~Tell me about these animal attacks.~ */ GOTO 1
  IF ~~ THEN REPLY #43353 /* ~Why wouldn't people be happy? I thought this was a trading town?~ */ GOTO 6
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43354 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43356 /* ~I'd like to see your services, please.~ */ GOTO 8
  IF ~~ THEN REPLY #43355 /* ~I'll be on my way.~ */ GOTO 9
END

IF ~~ THEN BEGIN 1 // from: 0.0 6.0 7.1 13.0
  SAY #43357 /* ~You don't know about the attacks? I assumed the militia would have told you... ah, no matter. Indeed, Trademeet has been under attack for weeks.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43358 /* ~Hungry wolves, we thought at first. A bear wandering too close to town. My brother-in-law was nearly mauled by a jaguar while traveling through the woods.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43359 /* ~But it started to happen more and more. Animals came in packs, and even the plants writhed and grabbed at us. Awful, it is. There is a dark force at work here.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #43360 /* ~Most blame the druids of the local grove, but I don't know. We've always gotten along fine with them before. But they haven't come to deny the charge either.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #43361 /* ~In fact, a druid was seen during an attack, controlling the animals... or so they say. They arrested him, sure enough. The entire town's expecting a hanging.~ */
  IF ~~ THEN REPLY #43362 /* ~They arrested a druid? Where would he be?~ */ GOTO 10
  IF ~~ THEN REPLY #43363 /* ~Why would people be frightened of me, then, if they suspect the druid grove of all this?~ */ GOTO 6
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43364 /* ~I'd like to see your services, please.~ */ GOTO 8
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43365 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~~ THEN REPLY #43366 /* ~I'll be going, then.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 0.1 5.1 7.2 10.1 13.1 14.0
  SAY #43367 /* ~People aren't sure of who's behind all this evil. They suspect the druid grove, but they see spies and dark magic everywhere. I'm just saying be careful.~ */
  IF ~~ THEN REPLY #43368 /* ~Tell me about these animal attacks, then.~ */ GOTO 1
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43369 /* ~I'd like to see your services, please.~ */ GOTO 8
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43370 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~~ THEN REPLY #43371 /* ~I'll be on my way.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 0.2 5.3 6.2 10.2 14.2
  SAY #43372 /* ~Sorry... since those Dao genies arrived, none of the merchants have been able to get supplies. And Trademeet's almost out of food!~ */
  IF ~~ THEN REPLY #43373 /* ~Genies? Why would you have no supplies because of them?~ */ GOTO 11
  IF ~~ THEN REPLY #43374 /* ~Tell me about these animal attacks.~ */ GOTO 1
  IF ~~ THEN REPLY #43375 /* ~Why would people here be unhappy to see me? I thought this was a trading town?~ */ GOTO 6
  IF ~~ THEN REPLY #43376 /* ~I'll be going, then.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 0.3 5.2 6.1 10.3 14.1
  SAY #43377 /* ~Certainly. I understand that you're the reason I have anything on my shelves at all, so you're more than welcome to buy as you please.~ */
  IF ~~ THEN DO ~StartStore("trmer02",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.4 5.4 6.3 7.3 10.4 13.2 14.3
  SAY #43378 /* ~All right, then. Be careful on the streets, <SIRMAAM>... you never know when those creatures will attack next.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.0
  SAY #43379 /* ~We don't keep many prisoners here, but the ones we have are usually kept in the High Merchant's manor... until they're sent to Athkatla, that is. ~ */
  IF ~~ THEN REPLY #43380 /* ~The High Merchant?~ */ GOTO 14
  IF ~~ THEN REPLY #43381 /* ~Why would people be frightened of me, then, if they suspect the druid grove of all this?~ */ GOTO 6
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43382 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43383 /* ~I'd like to see your services, please.~ */ GOTO 8
  IF ~~ THEN REPLY #43384 /* ~I'll be on my way.~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 7.0
  SAY #43385 /* ~They've bribed all the caravans to go only to them. They're in those tents outside of the town, if you want to buy something... but the prices are outlandish.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #43386 /* ~They're not interested in real commerce. As I understand it, they want something from the High Merchant. They're holding the town ransom until they get it.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #43387 /* ~I don't know much about them, really. Guildmistress Busya knows far more, and she's hopping mad about them, too. Talk to her if you're curious, I suppose.~ */
  IF ~~ THEN REPLY #43388 /* ~Tell me about these animal attacks.~ */ GOTO 1
  IF ~~ THEN REPLY #43389 /* ~Why would people here be unhappy to see me? I thought this was a trading town?~ */ GOTO 6
  IF ~~ THEN REPLY #43390 /* ~I'll be going, then.~ */ GOTO 9
END

IF ~~ THEN BEGIN 14 // from: 10.0
  SAY #43391 /* ~Yup. That would be Lord Logan Coprith, brother to the Lady of Riatavin herself. He is the mayor of Trademeet and a good man, so I hear.~ */
  IF ~~ THEN REPLY #43393 /* ~Why would people be frightened of me, then, if they suspect the druid grove of all this?~ */ GOTO 6
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43394 /* ~I'd like to see your services, please.~ */ GOTO 8
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43395 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~~ THEN REPLY #43396 /* ~I'll be on my way.~ */ GOTO 9
END

IF ~!Dead("cefald01")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 15 // from:
  SAY #43397 /* ~I have no desire for suspicious strangers to be seen near me. That's all I need... an angry crowd gathering here. Away with you—I will sell you nothing!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")~ THEN BEGIN 16 // from:
  SAY #43398 /* ~Greetings! A hero of our town in my very own shop! I am pleased to see you and offer you my own personal thanks for what you've done for us.~ */
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #43399 /* ~Could I see your services, please?~ */ GOTO 17
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #43400 /* ~Could I see your services, please?~ */ GOTO 18
  IF ~~ THEN REPLY #43401 /* ~I'll be on my way.~ */ GOTO 22
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #43402 /* ~You certainly may! Now that we've the caravans coming into town once again, Trademeet is once again an appropriate name for our town, heh.~ */
  IF ~~ THEN DO ~StartStore("trmer02",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #43405 /* ~Hm. I'd like to help you, seeing as how you saved us from the druids, and all... but I'm afraid I can't. I literally have nothing to sell you.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #43406 /* ~The genies from Calimshan that set up their tents outside the town gate... they're getting all the supplies from outside of town. Bribed them, I would suppose.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #43407 /* ~I hear they made a demand of the mayor, and they'll keep hold of our trade until the demand is met. You can go buy from them, but their prices are outlandish. ~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #43408 /* ~I don't know much else about them, other than that Guildmistress Busya wants them gone. I'd go speak to her, if you're curious about it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 16.2
  SAY #43409 /* ~Fare you well, then.~ */
  IF ~~ THEN EXIT
END
