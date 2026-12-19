// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW04~

IF ~NumTimesTalkedTo(0)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 0 // from:
  SAY #52335 /* ~Greetings, lovely female. I am Szordrin, the manager of the fighting pit... entertainment for us all and a chance to gain Lolth's favor. ~ */
  IF ~~ THEN GOTO 2
END

IF ~NumTimesTalkedTo(0)
Gender(LastTalkedToBy,MALE)~ THEN BEGIN 1 // from:
  SAY #52339 /* ~Greetings, fellow male. I am Szordrin, manager of the fighting pit. Here the courageous battle enslaved beasts for the glory of Lolth... and our entertainment.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #52341 /* ~You seem a hardy type. There are several dread beasts that have been captured and await your deathblow, if you dare.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #52345 /* ~You are a Nasadran, yes? Recently arrived? I have heard of you. There are many here who would desire to see if you fight as well as they say.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #52346 /* ~Of course, if you are pale and cowardly, you need not make the attempt. The Spider Queen, however, respects only those who are strong.~ */
  IF ~~ THEN REPLY #52347 /* ~What, exactly, is involved in this pit fight?~ */ GOTO 5
  IF ~~ THEN REPLY #52348 /* ~What sort of "beasts" would I be fighting?~ */ GOTO 7
  IF ~~ THEN REPLY #52349 /* ~Very well... I'll fight in your pit, Szordrin.~ */ GOTO 8
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52350 /* ~No, I don't have time for this.~ */ GOTO 10
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52351 /* ~No, I don't have time for this.~ */ GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 4.0 7.0 12.0
  SAY #52355 /* ~It is a simple matter, <MALEFEMALE>. I open the door for a short time. You enter before I close it. Once inside, I have the beast pushed in to fight you.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #52356 /* ~If you win, you come out and collect 250 gp as a reward... and the satisfaction of a glorious battle. You lose... the slave feasts on your remains. Very simple.~ */
  IF ~~ THEN REPLY #52357 /* ~What sort of "beasts" would I be fighting?~ */ GOTO 7
  IF ~~ THEN REPLY #52358 /* ~Very well... I'll fight in your pit, Szordrin.~ */ GOTO 8
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52360 /* ~No, I don't have time for this.~ */ GOTO 10
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52361 /* ~No, I don't have time for this.~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 4.1 6.0 12.1
  SAY #52362 /* ~We capture our foes in skirmishes in the dark tunnels, <MALEFEMALE>. Shark-fiends, devourers, eye tyrants... it depends on who survives longest, really.~ */
  IF ~~ THEN REPLY #52364 /* ~How does the pit fight work, then?~ */ GOTO 5
  IF ~~ THEN REPLY #52366 /* ~Very well... I'll fight in your pit, Szordrin.~ */ GOTO 8
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52380 /* ~No, I don't have time for this.~ */ GOTO 10
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52382 /* ~No, I don't have time for this.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 4.2 6.1 7.1 12.2
  SAY #52386 /* ~It is gratifying to see such steel in you, <MALEFEMALE>. You shall first battle an umber hulk, a creature of not inconsiderable size. It is... angry.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #52395 /* ~I shall open the gate for you now. Go in quickly. If you survive, come and speak to me once you are done for your reward. Go, then! For Mother Lolth!~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","GLOBAL",1)
Unlock("Gate1")
OpenDoor("Gate1")
SetGlobal("PitOpen","AR2202",1)
SetGlobalTimer("PitShut","GLOBAL",4)~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.3 6.2 7.2
  SAY #52398 /* ~As you wish, female. May the Spider Queen smile on your path and be merciless with your enemies.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.4 6.3 7.3
  SAY #52402 /* ~Then you are a pathetic excuse for a drow, male. Go and quiver in a corner and pray to the Spider Queen that she gift you with a proper backbone one day.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PitFight","GLOBAL",0)~ THEN BEGIN 12 // from:
  SAY #52408 /* ~Greetings once again. Have you changed your mind about showing your skills, <MALEFEMALE>? We have not had a worthy drow in some time in here.~ */
  IF ~~ THEN REPLY #52409 /* ~Tell me what's involved in the pit fighting.~ */ GOTO 5
  IF ~~ THEN REPLY #52410 /* ~Exactly what would I be fighting?~ */ GOTO 7
  IF ~~ THEN REPLY #52411 /* ~Yes... I'll fight in your pit, Szordrin.~ */ GOTO 8
  IF ~~ THEN REPLY #52412 /* ~No, I haven't changed my mind.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.3
  SAY #52413 /* ~Then why bother me? I am here to care for the pits, not to answer questions. There are plenty of drow here full of black mead to do that for you.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PitFight","GLOBAL",1)
!Dead("udumber")~ THEN BEGIN 14 // from:
  SAY #52414 /* ~I see that the umber hulk has not been defeated. Would you like me to open up the gate for you again? Give you another opportunity for glory, <MALEFEMALE>?~ */
  IF ~~ THEN REPLY #52415 /* ~Sure. Open the gate and let me in.~ */ GOTO 15
  IF ~~ THEN REPLY #52416 /* ~What do I get for doing this again?~ */ GOTO 16
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52417 /* ~No, I'm not interested.~ */ GOTO 17
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52422 /* ~No, I'm not interested.~ */ GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 14.0 16.0 21.0 23.0 26.0 28.0
  SAY #52418 /* ~Very well! I shall alert the tavern that a glorious battle is about to begin! Prepare yourself, <MALEFEMALE>... the gate will only open a short time.~ */
  IF ~~ THEN DO ~Unlock("Gate1")
OpenDoor("Gate1")
SetGlobal("PitOpen","AR2202",1)
SetGlobalTimer("PitShut","GLOBAL",4)~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #52419 /* ~Hmph. Speak to me after the battle, and I shall award you 250 gp for entertaining the patrons. Of course, it is the Demon Queen you truly hope to impress.~ */
  IF ~~ THEN REPLY #52420 /* ~Very well... I'll fight in your pit.~ */ GOTO 15
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52421 /* ~Actually, I'm not interested at the moment.~ */ GOTO 17
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52425 /* ~Actually, I'm not interested at the moment.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 14.2 16.1 23.1 28.1
  SAY #52423 /* ~As you wish, female. I cannot fault you for refusing to lower yourself by entertaining us petty males. Lolth's blessing on you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 14.3 16.2 23.2 28.2
  SAY #52424 /* ~Cowardly grub. Fine, fine... go and drink your black mead, if that's all you're worth.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PitFight","GLOBAL",1)
Dead("udumber")~ THEN BEGIN 19 // from:
  SAY #52426 /* ~Ahhh, the glory is yours, <MALEFEMALE>! I am sure the Queen of the Demonweb Pits smiles upon you! An umber hulk is no mean opponent!~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","GLOBAL",2)
GiveGoldForce(250)~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #52427 /* ~Here is the reward. Now... should you wish to continue to show your prowess, there is another slave who awaits bloodletting at your hands, <MALEFEMALE>...~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #52428 /* ~A dreaded nabassu of the lower planes... captured by the Handmaidens for crossing a matron mother and sent to fight in the pits. What say you, <MALEFEMALE>?~ */
  IF ~~ THEN REPLY #52429 /* ~Yes, I will fight the nabassu in your pit.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",1)~ GOTO 15
  IF ~~ THEN REPLY #52430 /* ~Not right now. Perhaps another time.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #52431 /* ~As you desire, <MALEFEMALE>. Already the patrons are impressed with your skills... we look forward to another display soon. Do come again.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PitFight","GLOBAL",2)
!Dead("udnaba")~ THEN BEGIN 23 // from:
  SAY #52432 /* ~Shall I open the gate for you once more? The nabassu awaits the sight of your flesh... and somehow, I am sure it laughs at you, <MALEFEMALE>.~ */
  IF ~~ THEN REPLY #52433 /* ~Yes. Open the gate, Szordrin.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",1)~ GOTO 15
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52434 /* ~No, I'm not interested.~ */ GOTO 17
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52435 /* ~No, I'm not interested.~ */ GOTO 18
END

IF ~Global("PitFight","GLOBAL",2)
Dead("udnaba")~ THEN BEGIN 24 // from:
  SAY #52436 /* ~You have defeated the nabassu? Praise to you, <MALEFEMALE>! We were very entertained by your struggle... here is 500 gp for your display.~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","GLOBAL",3)
GiveGoldForce(500)~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #52438 /* ~Dare you continue? There is a prince amongst the shark-fiends... the ones called "sahuagin." A strong one captured with difficulty during a raid on their city.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #52439 /* ~It is a strong fighter, this one... but then so are you. Perhaps you will succeed where others have failed. What do you say, <MALEFEMALE>?~ */
  IF ~~ THEN REPLY #52440 /* ~I'll do it. Open up the gate, Szordrin.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",2)~ GOTO 15
  IF ~~ THEN REPLY #52441 /* ~No, not right now. Perhaps another time.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #52442 /* ~Ah, I see, I see. You need rest to recover from your wounds, perhaps? Understandable. We look forward to further displays of your prowess another time.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PitFight","GLOBAL",3)
!Dead("udsaha")~ THEN BEGIN 28 // from:
  SAY #52443 /* ~Have you decided to fight the shark-fiend, <MALEFEMALE>? We have been entertained greatly by your struggles so far; it would be a shame to have them cease.~ */
  IF ~~ THEN REPLY #52444 /* ~Yes, I'll fight it. Open up the gate, Szordrin.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",2)~ GOTO 15
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #52445 /* ~No, I'm not interested right now.~ */ GOTO 17
  IF ~Gender(LastTalkedToBy,MALE)~ THEN REPLY #52446 /* ~No, I'm not interested right now.~ */ GOTO 18
END

IF ~Global("PitFight","GLOBAL",3)
Dead("udsaha")~ THEN BEGIN 29 // from:
  SAY #52447 /* ~The shark-fiend is defeated! The Spider Queen smiles on you this day! Many weak drow were slaughtered by the beast... it is good to see it put in its place! ~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","GLOBAL",4)
GiveGoldForce(750)~ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #52448 /* ~You have proven yourself amongst us, <MALEFEMALE>. For such a show, I give you 750 gp. Take it and know you are worthy of Lolth's favor.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #52449 /* ~There is no need to continue. The, ah... the only slave left is one nobody has been able to defeat. It would be a waste to see you killed by such, <MALEFEMALE>.~ */
  IF ~~ THEN REPLY #52452 /* ~What slave is that? What type of creature?~ */ GOTO 33
  IF ~~ THEN REPLY #52453 /* ~I will be on my way, then.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.1 34.1 37.2
  SAY #52454 /* ~Of course, no one could fault you for such a decision. Walk with pride, <MALEFEMALE>... you have fought well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.0 37.0
  SAY #52455 /* ~It is... an eye tyrant, <MALEFEMALE>, nemesis of the Underdark. Captured four years ago by a party of vengeful drow, and it has never been defeated in the pits.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #52456 /* ~It has many deadly powers. Only the bravest warriors have dared it, and have died. There is no need to fight, <MALEFEMALE>... unless you wish to...~ */
  IF ~~ THEN REPLY #52457 /* ~I'll fight it, Szordrin. Open up the gate.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",3)~ GOTO 35
  IF ~~ THEN REPLY #52458 /* ~I see. Perhaps another time, then.~ */ GOTO 32
END

IF ~~ THEN BEGIN 35 // from: 34.0 37.1
  SAY #52459 /* ~You are sure? Excellent! ATTENTION ALL: A most BRAVE drow <MALEFEMALE> has agreed to take on the most horrid of our battle slaves! The fearsome EYE TYRANT!~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #52460 /* ~I shall open up the gate for you... move quickly, as I will not keep them open long. Lolth's favor to you, <MALEFEMALE>!~ */
  IF ~~ THEN DO ~Unlock("Gate1")
OpenDoor("Gate1")
SetGlobal("PitOpen","AR2202",1)
SetGlobalTimer("PitShut","GLOBAL",4)~ EXIT
END

IF ~Global("PitFight","GLOBAL",4)
!Dead("udbeho02")~ THEN BEGIN 37 // from:
  SAY #52461 /* ~Greetings, potent one. You... you have not decided to take on the last of our battle slaves, have you? The Spider Queen would be most impressed if you did!~ */
  IF ~~ THEN REPLY #52462 /* ~What sort of creature would I be facing?~ */ GOTO 33
  IF ~~ THEN REPLY #52463 /* ~Yes, I'll fight it. Open the gates.~ */ DO ~SetGlobal("ar2202PitFight","GLOBAL",3)~ GOTO 35
  IF ~~ THEN REPLY #52464 /* ~No, I don't think so.~ */ GOTO 32
END

IF ~Global("PitFight","GLOBAL",4)
Dead("udbeho02")~ THEN BEGIN 38 // from:
  SAY #52465 /* ~You... you have killed the eye tyrant? Truly you are worthy of any lauds Mother Lolth might lay down upon you! Here... 1,000 gp as a reward for the sight!~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","GLOBAL",5)
GiveGoldForce(1000)~ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #52466 /* ~I see now why the House Despana shows you such attentions. Despite being Nasadran, a <MALEFEMALE> of your potency would be a worthy addition to any House!~ */
  IF ~~ THEN GOTO 40
END

IF ~Global("PitFight","GLOBAL",5)~ THEN BEGIN 40 // from: 39.0
  SAY #52467 /* ~Unfortunately, there are no other battle slaves in my pen... none a worthy foe for you. Perhaps if you return at another time. I'll see what I can collect, yes?~ */
  IF ~~ THEN REPLY #52468 /* ~Fine. Tell me what you know of House Despana, then.~ */ GOTO 41
  IF ~~ THEN REPLY #52469 /* ~Do you know anything about dragons in the area?~ */ GOTO 43
  IF ~~ THEN REPLY #52470 /* ~I've heard the drow army here is "busy." Any idea what they're doing?~ */ GOTO 46
  IF ~~ THEN REPLY #52471 /* ~Perhaps you can enter the pit, and I'll fight you instead.~ */ GOTO 48
  IF ~~ THEN REPLY #52472 /* ~Fine. I'll be on my way, then.~ */ GOTO 49
END

IF ~~ THEN BEGIN 41 // from: 40.0 45.0 47.0
  SAY #52473 /* ~Despana? A potent House, led by Matron Mother Ardulace. Some say it shall one day be the most powerful in Ust Natha... but Mother Lolth can be fickle.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #52474 /* ~It is said the matron mother has shown an interest in refugees from Ched Nasad, which I can only presume means you. Your battle prowess must be the reason.~ */
  IF ~~ THEN REPLY #52475 /* ~Do you know anything about dragons in the area?~ */ GOTO 43
  IF ~~ THEN REPLY #52476 /* ~I've heard the drow army here is "busy." Any idea what they're doing?~ */ GOTO 46
  IF ~~ THEN REPLY #52477 /* ~Perhaps you can enter the pit, and I'll fight you instead.~ */ GOTO 48
  IF ~~ THEN REPLY #52478 /* ~I'll be on my way, then.~ */ GOTO 49
END

IF ~~ THEN BEGIN 43 // from: 40.1 42.0 47.1
  SAY #52479 /* ~Rumors of dragonkind come and go. Some even say the matrons have made trade with the dreaded shadow dragons of the nether regions.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #52480 /* ~The only one we know for sure of here is the fearsome silver beast that hunts the drow parties that even go near the ancient passages of our first descent.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #52481 /* ~I know little enough of it. Perhaps one of the storytellers here might be able to inform you better... if you are interested enough, that is.~ */
  IF ~~ THEN REPLY #52482 /* ~Tell me what you know of House Despana, then.~ */ GOTO 41
  IF ~~ THEN REPLY #52483 /* ~I've heard the drow army here is "busy." Any idea what they're doing?~ */ GOTO 46
  IF ~~ THEN REPLY #52484 /* ~Perhaps you can enter the pit, and I'll fight you instead.~ */ GOTO 48
  IF ~~ THEN REPLY #52485 /* ~I'll be on my way, then.~ */ GOTO 49
END

IF ~~ THEN BEGIN 46 // from: 40.2 42.1 45.1
  SAY #52486 /* ~There are whispers of a great bloodletting planned upon our hated betrayers of the surface world... or perhaps war is to be made on the devourers.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #52487 /* ~Regardless, you are correct... the matron mothers are hoarding warriors and mages. Until they say what they are doing, however, no one will truly know.~ */
  IF ~~ THEN REPLY #52488 /* ~Tell me what you know of House Despana, then.~ */ GOTO 41
  IF ~~ THEN REPLY #52489 /* ~Do you know anything about dragons in the area?~ */ GOTO 43
  IF ~~ THEN REPLY #52490 /* ~Perhaps you can enter the pit, and I'll fight you instead.~ */ GOTO 48
  IF ~~ THEN REPLY #52491 /* ~I'll be on my way, then.~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 40.3 42.2 45.2 47.2
  SAY #52492 /* ~Er... I am no match for your skills, <MALEFEMALE>. If you are so desperate for blood, I will go to the pens and see if there is anything more... suited for you.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 40.4 42.3 45.3 47.3
  SAY #52493 /* ~As you desire, <MALEFEMALE>. May the Mother Lolth smile upon your path.~ */
  IF ~~ THEN EXIT
END
