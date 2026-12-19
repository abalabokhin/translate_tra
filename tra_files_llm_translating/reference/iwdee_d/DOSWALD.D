// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DOSWALD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOSWALD~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #5695 /* ~Oh... hello there. I didn't see you come in. What can I do for you?~ */
  IF ~  Global("Know_Oswald","GLOBAL",0)
~ THEN REPLY #8618 /* ~Who are you?~ */ GOTO 1
  IF ~  Global("Know_Oswald","GLOBAL",1)
~ THEN REPLY #8619 /* ~Are you the one they call Fiddlebender?~ */ GOTO 1
  IF ~~ THEN REPLY #8625 /* ~What is this place?~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #8626 /* ~Nothing, thanks. Sorry to disturb you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #8627 /* ~Of course, introductions. How rude of me. Sometimes I just get so wrapped up in my work. The name's Oswald... Oswald Fiddlebender.~ */
  IF ~~ THEN REPLY #8628 /* ~What is this place?~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #8629 /* ~Your work? What is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 5.1 5.2 12.1 14.0 31.0 33.0
  SAY #8631 /* ~Why, this ship is my home. At least it has been since I crashed here over a year ago. I know, I know... she's not much to look at, but some day I'll have her back in one piece and in the air once more.~ */
  IF ~~ THEN REPLY #8632 /* ~In the air? You mean this contraption can actually fly?~ */ GOTO 3
  IF ~~ THEN REPLY #8633 /* ~I see. What is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #8635 /* ~Of course it can... or at least it could once. You should have seen it. It was amazing! It was like sailing on a sea of clouds. She is my greatest invention yet, you know.~ */
  IF ~~ THEN REPLY #8636 /* ~A flying boat, eh? That *is* truly amazing.~ */ GOTO 4
  IF ~~ THEN REPLY #8637 /* ~Why would you build such a strange device?~ */ GOTO 8
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8639 /* ~I'm glad you think so. I call it an *air* *ship*. Isn't that wonderful? Airship... as in it is a ship that floats upon the air. Get it? It's really quite clever when you think about it.~ */
  IF ~~ THEN REPLY #8640 /* ~Yes, clever. Why would you build such a strange device?~ */ GOTO 8
  IF ~  Global("Know_Work","GLOBAL",0)
~ THEN REPLY #8641 /* ~Tell me, what is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~  Global("Know_Work","GLOBAL",1)
~ THEN REPLY #8642 /* ~Tell me again, what is it that you do here?~ */ GOTO 5
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.1 4.1 4.2 11.0 11.1 14.1 31.1 33.1
  SAY #8644 /* ~I am an inventor, of sorts. I make things. Things that are meant to improve the lives of others. Like this ship, for instance. I also dabble in alchemy. Would you care to sample some of the potions I have concocted?~ */
  IF ~~ THEN REPLY #8645 /* ~Sure. What sort of potions do you have?~ */ GOTO 6
  IF ~  Global("Know_Airship","GLOBAL",0)
~ THEN REPLY #8646 /* ~No thanks. Tell me about this ship of yours.~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Airship","GLOBAL",1)
~ THEN REPLY #8647 /* ~Tell me again about this ship of yours.~ */ GOTO 2
  IF ~~ THEN REPLY #8648 /* ~Maybe some other time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8649 /* ~I have all kinds. Currently, I am working on a special brew for the farmers of Kuldahar, something that will help protect their livestock from the bitter cold front that seems to have settled upon the valley. Several farmers were kind enough to donate some cows to serve as test subjects for my experiments.~ */
  IF ~~ THEN REPLY #8650 /* ~You're feeding experimental potions to these cows? Don't you think that is kind of cruel?~ */ GOTO 7
  IF ~~ THEN REPLY #8651 /* ~I see. Do you have any potions that we might find useful?~ */ GOTO 12
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #8654 /* ~Nonsense. I would never hurt these animals. In fact, I've come to think of them as my friends. Besides, without my help, they would all freeze to death.~ */
  IF ~~ THEN REPLY #8651 /* ~I see. Do you have any potions that we might find useful?~ */ GOTO 12
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1 4.0
  SAY #8656 /* ~The passes through the Spine of the World are fraught with many dangers. The caravans that travel between the southlands and the Ten Towns must brave not only the treacherous terrain, but all the nasty creatures that inhabit it as well. I simply sought to find an alternative route through the mountains—or, in this case, over them.~ */
  IF ~~ THEN REPLY #8657 /* ~So how did you end up in Kuldahar?~ */ GOTO 9
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8659 /* ~Yes... well, that's a rather embarrassing story. You see, when I attempted the crossing on the Airship's maiden voyage, I was the only one onboard. I had a bit of... ahem... trouble convincing anyone back in Bryn Shander to crew with me.~ */
  IF ~~ THEN REPLY #8660 /* ~Go on. I'm listening.~ */ GOTO 10
  IF ~~ THEN REPLY #8661 /* ~On second thought, I'm really not in the mood for a story. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8664 /* ~Anyhow, I managed to get the ship airborne and was making excellent progress over the mountains. It really was a magnificent view! The billowing clouds, the snow-capped peaks that shimmered like diamonds in the sunlight... I guess I was so enamored by the beauty of it all that I didn't notice that outcropping of rock until it was too late.~ */
  IF ~~ THEN REPLY #8665 /* ~You hit the mountain? What happened next?~ */ GOTO 11
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8667 /* ~Well, the collision ripped the bottom of the ship wide open. The steering mechanism was badly damaged and the ship began to lose altitude. I tried desperately to keep it aloft, but down we came, falling from the sky like a stone. It is by sheer luck that I crashed here in the town of Kuldahar.~ */
  IF ~  Global("Know_Work","GLOBAL",0)
~ THEN REPLY #8669 /* ~Lucky indeed. Tell me, what is it you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~  Global("Know_Work","GLOBAL",1)
~ THEN REPLY #8670 /* ~Lucky indeed. Tell me again, what is it you do here?~ */ GOTO 5
  IF ~~ THEN REPLY #8634 /* ~Interesting. Well, I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.1 7.0
  SAY #8672 /* ~Most certainly. I'd be more than happy to supply you with whatever potions you might need... at a fair price, of course.~ */
  IF ~~ THEN REPLY #8673 /* ~Very well. Let's see what you have.~ */ DO ~StartStore("KUOswald",LastTalkedToBy)
~ EXIT
  IF ~  Global("Know_Airship","GLOBAL",0)
~ THEN REPLY #8674 /* ~On second thought, forget it. However, I would like to hear about this ship of yours.~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 14 22 19 16 15 even though they appear after this state */
~  Global("Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #8676 /* ~I'm afraid I must ask you to leave. Murderers are not welcome in my home. Leave now, for I have nothing more to say to you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 22 19 16 15 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #8679 /* ~Ah, welcome back, travelers. You're looking a little worse for wear today. Perhaps one of my potions could put a little color in your cheeks, eh?~ */
  IF ~  Global("Know_Airship","GLOBAL",0)
~ THEN REPLY #8680 /* ~No thanks. Tell me about this ship of yours.~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Work","GLOBAL",0)
~ THEN REPLY #8681 /* ~No thanks. Tell me, what is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #8682 /* ~Sure. Let's see what you have.~ */ DO ~StartStore("KUOswald",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("cdtools")
Global("CDOswaldItem","MYAREA",1)
~ THEN REPLY #40510 /* ~Are you still interested in these tools?~ */ GOTO 34
  IF ~  PartyHasItem("beltgon")
Global("CDOswaldItem","MYAREA",3)
~ THEN REPLY #40527 /* ~Did you still want to borrow the Girdle of Gond?~ */ GOTO 35
  IF ~  PartyHasItem("beltgon")
Global("CDOswaldItem","MYAREA",6)
~ THEN REPLY #40540 /* ~You can still upgrade the Girdle of Gond, right?~ */ GOTO 39
  IF ~  PartyHasItem("beltgon")
Global("CDOswaldItem","MYAREA",7)
~ THEN REPLY #40540 /* ~You can still upgrade the Girdle of Gond, right?~ */ GOTO 40
  IF ~~ THEN REPLY #8683 /* ~No potions today, Oswald. Farewell.~ */ EXIT
END

IF WEIGHT #1 ~  Global("Kuldahar_Murder","GLOBAL",0)
Global("CDOswaldItem","MYAREA",0)
PartyHasItem("cdtools")
~ THEN BEGIN 15 // from:
  SAY #40405 /* ~I couldn't help notice that wooden box in your pack. May I take a closer look at it?~ */
  IF ~~ THEN REPLY #40489 /* ~Here you go.~ */ GOTO 24
  IF ~~ THEN REPLY #40490 /* ~Why do you want to see it?~ */ GOTO 24
END

IF WEIGHT #2 ~  Global("Kuldahar_Murder","GLOBAL",0)
PartyHasItem("beltgon")
Global("CDOswaldItem","MYAREA",2)
GlobalTimerExpired("CDOswaldTimer","MYAREA")
~ THEN BEGIN 16 // from:
  SAY #40513 /* ~Welcome back. I heard from Orrick that you bought the Girdle of Gond from him. I had my eye on that Girdle for some time but didn't act fast enough.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #40514 /* ~I have a proposal that may be beneficial to both of us, if you'll hear me out.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #40515 /* ~I wanted to examine the Girdle to see how it works—what enchantments have been used, how it's assembled—in the hopes that I may be able to make one myself.~ */
  IF ~~ THEN GOTO 35
END

IF WEIGHT #3 ~  Global("Kuldahar_Murder","GLOBAL",0)
GlobalGT("CDOswaldItem","MYAREA",3)
GlobalLT("CDOswaldItem","MYAREA",6)
GlobalTimerExpired("CDOswaldTimer","MYAREA")
~ THEN BEGIN 19 // from:
  SAY #40528 /* ~Thank you for loaning me your Girdle of Gond. I've learned a great deal more than I had thought I would.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #40529 /* ~So much, in fact, that I think I can make it work even better.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #40530 /* ~With a few more enchantments, I think I can incorporate some of the tools from that dusty old toolbox you sold to me.~ */
  IF ~  Global("CDOswaldItem","MYAREA",4)
~ THEN GOTO 39
  IF ~  Global("CDOswaldItem","MYAREA",5)
~ THEN GOTO 40
END

IF WEIGHT #4 ~  Global("Kuldahar_Murder","GLOBAL",0)
Global("CDOswaldItem","MYAREA",8)
GlobalTimerExpired("CDOswaldTimer","MYAREA")
~ THEN BEGIN 22 // from:
  SAY #40538 /* ~Hello again friends. I'm pleased to have your completed belt.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #40539 /* ~I've added more pouches and added some tools. You should be able to tackle better locks and traps now.~ */
  IF ~~ THEN DO ~SetGlobal("CDOswaldItem","MYAREA",9)
GiveItemCreate("cdgond",LastTalkedToBy,0,0,0)
~ GOTO 33
END

IF ~~ THEN BEGIN 24 // from: 15.0 15.1
  SAY #40491 /* ~It appears to be a collection of gnomish tools. There may be something there I could use to repair my airship.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #40492 /* ~Oh yes, look at this! Where did you find this?~ */
  IF ~~ THEN REPLY #40493 /* ~It was in a yeti cave.~ */ GOTO 27
  IF ~~ THEN REPLY #40494 /* ~That's none of your business.~ */ GOTO 26
  IF ~~ THEN REPLY #40495 /* ~Does it really matter?~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.1 25.2
  SAY #40496 /* ~I guess it doesn't really matter. I was merely curious.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.0 26.0
  SAY #40497 /* ~Yes, I think this could be very useful to me. And, I suspect, probably just deadweight for adventurers.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #40498 /* ~For the toolbox, I'm willing to part with some of my best potions. I think those may be more useful in your travels than some musty old toolbox.~ */
  IF ~~ THEN REPLY #40499 /* ~Sorry, Oswald, but I'd really rather have some gold.~ */ GOTO 29
  IF ~~ THEN REPLY #40500 /* ~I'm interested... but what kind of potions?~ */ GOTO 30
  IF ~~ THEN REPLY #40501 /* ~That sounds fair. You've got yourself a deal, Oswald.~ */ DO ~TakePartyItem("cdtools")
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn09",LastTalkedToBy,0,0,0)
GiveItemCreate("potn10",LastTalkedToBy,0,0,0)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",2)
~ GOTO 31
  IF ~~ THEN REPLY #40504 /* ~Sorry Oswald, I'm not interested.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 29 // from: 28.0 30.0 34.0
  SAY #40502 /* ~Ha! Think a bit of coin might be more useful! Fair enough, but I don't think I have as much coin to offer as potions. How does 150 gold sound?~ */
  IF ~~ THEN REPLY #40503 /* ~What potions, then, could you offer?~ */ GOTO 30
  IF ~~ THEN REPLY #40505 /* ~Agreed.~ */ DO ~TakePartyItem("cdtools")
GiveGoldForce(150)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",2)
~ GOTO 31
  IF ~~ THEN REPLY #40504 /* ~Sorry Oswald, I'm not interested.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 28.1 29.0
  SAY #40506 /* ~How about two potions of healing, a potion of invisibility, and a potion of heroism?~ */
  IF ~~ THEN REPLY #40499 /* ~Sorry, Oswald, but I'd really rather have some gold.~ */ GOTO 29
  IF ~~ THEN REPLY #40501 /* ~That sounds fair. You've got yourself a deal, Oswald.~ */ DO ~TakePartyItem("cdtools")
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn09",LastTalkedToBy,0,0,0)
GiveItemCreate("potn10",LastTalkedToBy,0,0,0)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",2)
~ GOTO 31
  IF ~~ THEN REPLY #40504 /* ~Sorry Oswald, I'm not interested.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 28.2 29.1 30.1 34.1
  SAY #40507 /* ~Excellent, excellent. Now is there anything else I can help you with? Something from my stock, perhaps?~ */
  IF ~  Global("Know_Airship","GLOBAL",0)
~ THEN REPLY #8680 /* ~No thanks. Tell me about this ship of yours.~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Work","GLOBAL",0)
~ THEN REPLY #8681 /* ~No thanks. Tell me, what is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #8682 /* ~Sure. Let's see what you have.~ */ DO ~StartStore("KUOswald",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8683 /* ~No potions today, Oswald. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 28.3 29.2 30.2 34.2
  SAY #40508 /* ~I don't think you'll get a better offer. Ask around, and if you change your mind, come back and see me.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 23.0 32.0 35.3 36.2 37.3 38.0 41.0 42.0
  SAY #40509 /* ~Is there anything else I can help you with? Something from my stock, perhaps?~ */
  IF ~  Global("Know_Airship","GLOBAL",0)
~ THEN REPLY #8680 /* ~No thanks. Tell me about this ship of yours.~ */ DO ~SetGlobal("Know_Airship","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Work","GLOBAL",0)
~ THEN REPLY #8681 /* ~No thanks. Tell me, what is it that you do here?~ */ DO ~SetGlobal("Know_Work","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #8682 /* ~Sure. Let's see what you have.~ */ DO ~StartStore("KUOswald",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #8683 /* ~No potions today, Oswald. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 14.3
  SAY #40511 /* ~Yes I am. My offer remains two potions of healing, a potion of invisibility, and a potion of heroism.~ */
  IF ~~ THEN REPLY #40499 /* ~Sorry, Oswald, but I'd really rather have some gold.~ */ GOTO 29
  IF ~~ THEN REPLY #40501 /* ~That sounds fair. You've got yourself a deal, Oswald.~ */ DO ~TakePartyItem("cdtools")
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn09",LastTalkedToBy,0,0,0)
GiveItemCreate("potn10",LastTalkedToBy,0,0,0)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",2)
~ GOTO 31
  IF ~~ THEN REPLY #40512 /* ~On second thought, I'm still not ready to sell these.~ */ GOTO 32
END

IF ~~ THEN BEGIN 35 // from: 14.4 18.0
  SAY #40516 /* ~If you would be willing to part with it for a day... let's call it a loan... I would be most grateful.~ */
  IF ~~ THEN REPLY #40517 /* ~Sure Oswald, if it'll help your studies.~ */ DO ~TakePartyItem("beltgon")
DestroyItem("beltgon")
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",5)
~ GOTO 38
  IF ~~ THEN REPLY #40518 /* ~I know too many gnomes. You're not going to take it apart, are you?~ */ GOTO 36
  IF ~~ THEN REPLY #40519 /* ~I'll need some collateral.~ */ GOTO 37
  IF ~~ THEN REPLY #40520 /* ~Sorry Oswald, I need this for my travels.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",3)
~ GOTO 33
END

IF ~~ THEN BEGIN 36 // from: 35.1 37.2
  SAY #40521 /* ~Oh, err, no, of course not.~ */
  IF ~~ THEN REPLY #40522 /* ~Well, then go ahead.~ */ DO ~TakePartyItem("beltgon")
DestroyItem("beltgon")
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",5)
~ GOTO 38
  IF ~~ THEN REPLY #40519 /* ~I'll need some collateral.~ */ GOTO 37
  IF ~~ THEN REPLY #40520 /* ~Sorry Oswald, I need this for my travels.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",3)
~ GOTO 33
END

IF ~~ THEN BEGIN 37 // from: 35.2 36.1
  SAY #40523 /* ~I'm afraid I don't have much I can spare at the moment. Would you take 50 gold?~ */
  IF ~~ THEN REPLY #40524 /* ~If that's all you have, just take the belt. I don't need the gold.~ */ DO ~TakePartyItem("beltgon")
DestroyItem("beltgon")
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
SetGlobal("CDOswaldItem","MYAREA",5)
~ GOTO 38
  IF ~~ THEN REPLY #40525 /* ~Yeah, 50 gold is fine.~ */ DO ~TakePartyItem("beltgon")
DestroyItem("beltgon")
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
GiveGoldForce(50)
SetGlobal("CDOswaldItem","MYAREA",4)
~ GOTO 38
  IF ~~ THEN REPLY #40518 /* ~I know too many gnomes. You're not going to take it apart, are you?~ */ GOTO 36
  IF ~~ THEN REPLY #40520 /* ~Sorry Oswald, I need this for my travels.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",3)
~ GOTO 33
END

IF ~~ THEN BEGIN 38 // from: 35.0 36.0 37.0 37.1
  SAY #40526 /* ~Thank you! A day should be enough to sort out your little secrets...~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 39 // from: 14.5 21.0
  SAY #40532 /* ~The spell components are pretty costly, though. I'd need at least 1600 gold to get it done.~ */
  IF ~  PartyGoldGT(1599)
~ THEN REPLY #40533 /* ~That sounds great. Let's do it.~ */ DO ~TakePartyGold(1600)
TakePartyItem("beltgon")
SetGlobal("CDOswaldItem","MYAREA",8)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
~ GOTO 42
  IF ~  PartyGoldLT(1600)
~ THEN REPLY #40534 /* ~That sounds interesting, but you'll have to give me some time to raise that much gold.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",6)
GiveItemCreate("beltgon",LastTalkedToBy,0,0,0)
~ GOTO 41
  IF ~  !Global("CDOswaldItem","MYAREA",6)
~ THEN REPLY #40535 /* ~No, I just want my Girdle back.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",6)
GiveItemCreate("beltgon",LastTalkedToBy,0,0,0)
~ GOTO 41
  IF ~  Global("CDOswaldItem","MYAREA",6)
~ THEN REPLY #40535 /* ~No, I just want my Girdle back.~ */ GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 14.6 21.1
  SAY #40531 /* ~The spell components are pretty costly, though. I'd need at least 1200 gold to get it done.~ */
  IF ~  PartyGoldGT(1199)
~ THEN REPLY #40533 /* ~That sounds great. Let's do it.~ */ DO ~TakePartyGold(1200)
TakePartyItem("beltgon")
SetGlobal("CDOswaldItem","MYAREA",8)
SetGlobalTimer("CDOswaldTimer","MYAREA",ONE_DAY)
~ GOTO 42
  IF ~  PartyGoldLT(1200)
~ THEN REPLY #40534 /* ~That sounds interesting, but you'll have to give me some time to raise that much gold.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",7)
GiveItemCreate("beltgon",LastTalkedToBy,0,0,0)
~ GOTO 41
  IF ~  !Global("CDOswaldItem","MYAREA",7)
~ THEN REPLY #40535 /* ~No, I just want my Girdle back.~ */ DO ~SetGlobal("CDOswaldItem","MYAREA",7)
GiveItemCreate("beltgon",LastTalkedToBy,0,0,0)
~ GOTO 41
  IF ~  Global("CDOswaldItem","MYAREA",7)
~ THEN REPLY #40535 /* ~No, I just want my Girdle back.~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 39.1 39.2 39.3 40.1 40.2 40.3
  SAY #40536 /* ~Well, then here's your Girdle back. If you change your mind, I'd love to do some tinkering.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 42 // from: 39.0 40.0
  SAY #40537 /* ~I'll begin immediately. Come back in a day or so and I'll have it ready.~ */
  IF ~~ THEN GOTO 33
END
