// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHPHREY.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHPHREY~

IF ~  Global("OHH_phreya","OH7300",0)
IfValidForPartyDialogue("hexxat")
~ THEN BEGIN 0 // from:
  SAY #85423 /* ~What is this? Do my eyes deceive me? Is that you, Hexxat?~ [OH85423] */
  IF ~~ THEN REPLY #85382 /* ~Hexxat? You know this woman?~ */ DO ~SetGlobal("OHH_phreya","OH7300",1)
AddJournalEntry(86483,INFO)
~ EXTERN ~HEXXA25J~ 179
  IF ~~ THEN REPLY #85383 /* ~Who are you?~ */ DO ~SetGlobal("OHH_phreya","OH7300",1)
AddJournalEntry(86483,INFO)
~ GOTO 3
  IF ~~ THEN REPLY #85384 /* ~She knows who you are—I don't want to know who she is.~ */ DO ~SetGlobal("OHH_phreya","OH7300",1)
AddJournalEntry(86483,INFO)
~ GOTO 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #85424 /* ~You wouldn't, of course. I was after your time—or I thought I was.~ [OH85424] */
  IF ~~ THEN REPLY #85385 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #85386 /* ~What are you saying?~ */ GOTO 2
  IF ~~ THEN REPLY #85387 /* ~Your time is over now.~ */ GOTO 13
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #85426 /* ~My name is Phreya. Like Hexxat, I was an agent of her so-called "L." Like her, I was abandoned—though it seems she was not so abandoned as I'd been led to believe...~ [OH85426] */
  IF ~~ THEN REPLY #85388 /* ~How do you know Hexxat?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #85389 /* ~You've not been abandoned, Phreya. In fact, we are here to rescue you.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #85389 /* ~You've not been abandoned, Phreya. In fact, we are here to rescue you.~ */ GOTO 5
  IF ~~ THEN REPLY #85390 /* ~Your grudge is with L, not Hexxat. Let us pass.~ */ GOTO 14
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0
  SAY #85427 /* ~Phreya. Another of L's lost agents. Though it seems we've both been found again, haven't we, Hexxat? And "lost" isn't really the word for it—not when you could use "abandoned."~ [OH85427] */
  IF ~~ THEN REPLY #85391 /* ~How do you know Hexxat?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #85392 /* ~You've not been abandoned, Phreya. In fact, we are here to rescue you.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #85392 /* ~You've not been abandoned, Phreya. In fact, we are here to rescue you.~ */ GOTO 5
  IF ~~ THEN REPLY #85393 /* ~Your grudge is with L, not Hexxat. Let us pass.~ */ GOTO 14
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.1
  SAY #85428 /* ~You are here to save me? You're late, then. Far too late.~ [OH85428] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.2
  SAY #85329 /* ~I'm not convinced.~ */
  IF ~~ THEN REPLY #85394 /* ~We will, soon. For the moment, just wait here. When we've disposed of the lich, we'll return for you.~ */ GOTO 9
  IF ~~ THEN REPLY #85395 /* ~Your rescue is just the first part of our mission. Before we can leave, we must eliminate the lich.~ */ GOTO 6
  IF ~~ THEN REPLY #85396 /* ~We cannot. Not while the lich yet lives. Do you know where we can find it?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2
  SAY #85430 /* ~Deceiver! You're here to destroy Korkorran, not save me.~ [OH85430] */
  IF ~~ THEN REPLY #85397 /* ~We can do both.~ */ GOTO 8
  IF ~~ THEN REPLY #85398 /* ~All right, you got me.~ */ GOTO 8
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #85399 /* ~Some people are beyond saving.~ */ GOTO 7
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #85399 /* ~Some people are beyond saving.~ */ EXTERN ~DORN25J~ 212
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #85431 /* ~Count yourself among them!~ [OH85431] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1
  SAY #85432 /* ~L has sent you to your doom! You'll not leave this place alive!~ [OH85432] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #85433 /* ~Damn you! You offer me hope with one hand and pull it away with the other. Korkorran's power rivals L's—you cannot defeat him. You'll be trapped here forever, the same as me.~ [OH85433] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_w","OH7300",1)
SetGlobal("OHH_phreya","OH7300",2)
SetGlobal("OHH_phreyaskip","OH7300",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.0 3.0
  SAY #85434 /* ~All who serve L know Hexxat. She's Cabrina's favorite cautionary tale. Or she was. Ha! Perhaps I have that honor now.~ [OH85434] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 14.0
  SAY #85435 /* ~I see you finally obtained Dragomir's Casque. A pity you didn't do so in time for it to help me here.~ [OH85435] */
  IF ~~ THEN REPLY #85400 /* ~You can't seriously hold that against her.~ */ GOTO 15
  IF ~~ THEN REPLY #85401 /* ~If you'd gone to get it yourself, you could have saved a lot of people a lot of trouble, Phreya.~ */ GOTO 16
  IF ~~ THEN REPLY #85402 /* ~We're here to help you now—if you'll let us.~ */ GOTO 18
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #85403 /* ~There's only one thing we can do to help you now, monster.~ */ EXTERN ~HEXXA25J~ 181
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #85403 /* ~There's only one thing we can do to help you now, monster.~ */ EXTERN ~DORN25J~ 212
END

IF ~~ THEN BEGIN 12 // from: 0.2
  SAY #85436 /* ~Your loss—the first of two you'll have this night.~ [OH85436] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.2
  SAY #85437 /* ~You think so? We'll see. We'll see.~ [OH85437] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 2.3 3.3
  SAY #85438 /* ~That's where you're wrong.~ [OH85438] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 15 // from: 11.0
  SAY #85439 /* ~You think not? Tell me, Hexxat, how would you feel, being assigned a job but not supplied the proper tools? You didn't just fail L, you failed me. Look at me now!~ [OH85439] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 180
END

IF ~~ THEN BEGIN 16 // from: 11.1
  SAY #85441 /* ~I did as L bid me. Nothing more or less.~ [OH85441] */
  IF ~~ THEN REPLY #85404 /* ~A professional to the end.~ */ GOTO 17
  IF ~~ THEN REPLY #85405 /* ~He bid you block our way? THAT's weird.~ */ GOTO 18
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #85406 /* ~More fool you, then.~ */ GOTO 17
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #85406 /* ~More fool you, then.~ */ EXTERN ~DORN25J~ 212
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.2
  SAY #85444 /* ~I was a fool to trust L. You're no better.~ [OH85444] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 11.2 16.1
  SAY #85445 /* ~Your friend is amusing, Hexxat. I'm sure it serves <PRO_HIMHER> well in the world above. Let's see how <PRO_HESHE> serves you down here.~ [OH85445] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #85448 /* ~This isn't over, Hexxat. It's barely even begun.~ [OH85448] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_q","OH7300",1)
SetGlobal("OHH_phreyaskip","OH7300",1)
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",0)
!IfValidForPartyDialogue("hexxat")
~ THEN BEGIN 20 // from:
  SAY #85460 /* ~Well, well. Another fly has wandered into Korkorran's web.~ [OH85460] */
  IF ~~ THEN REPLY #85470 /* ~My name is <CHARNAME>. Who are you?~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ GOTO 21
  IF ~~ THEN REPLY #85471 /* ~Bloody hell, not more webs. The Tomb of the Unproved was bad enough.~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ GOTO 24
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #85472 /* ~This fly has a murderous half-orc with <PRO_HIMHER>.~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ EXTERN ~DORN25J~ 213
  IF ~~ THEN REPLY #85473 /* ~This fly is heavily armed.~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ GOTO 27
  IF ~~ THEN REPLY #85474 /* ~This fly knows magic.~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ GOTO 27
  IF ~~ THEN REPLY #85475 /* ~This fly knows <PRO_HISHER> way around spiders.~ */ DO ~SetGlobal("OHH_phreya","OH7300",2)
~ GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #85462 /* ~Phreya. What are you doing here, <CHARNAME>?~ [OH85462] */
  IF ~~ THEN REPLY #85476 /* ~I've come to kill a lich.~ */ GOTO 22
  IF ~~ THEN REPLY #85477 /* ~Raiding a tomb.~ */ GOTO 22
  IF ~~ THEN REPLY #85478 /* ~First, I'm killing you. Then... well, long-term planning is not a strength of mine.~ */ GOTO 28
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 24.0 24.1
  SAY #85463 /* ~What a coincidence! I came here to do the same thing.~ [OH85463] */
  IF ~~ THEN REPLY #85479 /* ~We should work together then.~ */ GOTO 23
  IF ~~ THEN REPLY #85480 /* ~You don't say? How's that working out for you?~ */ GOTO 26
  IF ~~ THEN REPLY #85481 /* ~It's unfortunate for you that I prefer to work without competition.~ */ GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #85464 /* ~If you'd asked me that some time ago, I might have agreed. As it is, my purpose here has changed somewhat.~ [OH85464] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 20.1
  SAY #85465 /* ~What are you doing here?~ [OH85465] */
  IF ~~ THEN REPLY #85482 /* ~I've come to kill a lich.~ */ GOTO 22
  IF ~~ THEN REPLY #85483 /* ~Looting, mostly. ~ */ GOTO 22
  IF ~~ THEN REPLY #85484 /* ~Beyond killing you, I haven't given it much thought.~ */ GOTO 28
END

IF ~~ THEN BEGIN 25 // from: 22.2
  SAY #85466 /* ~This could've been the start of a beautiful friendship.~ [OH85466] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 22.1
  SAY #85467 /* ~It's getting better by the moment.~ [OH85467] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 20.3 20.4 20.5
  SAY #85468 /* ~See how well that serves you here!~ [OH85468] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 21.2 24.2
  SAY #85469 /* ~No point planning for a future you don't have.~ [OH85469] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreyaskip","OH7300",1)
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",3)
IfValidForPartyDialogue("hexxat")
!HasItemEquipedReal("ohhcloak","hexxat")
~ THEN BEGIN 29 // from:
  SAY #85485 /* ~Go back, Hexxat. Haven't you spent enough time among the dead? How much more are you prepared to lose?~ [OH85485] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 18
END

IF ~~ THEN BEGIN 30 // from:
  SAY #85486 /* ~I was like you once, Hexxat. Ready to do anything—sacrifice anyone—to get the job done. Look at where it got me. Look at where it got US.~ [OH85486] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 19
END

IF ~~ THEN BEGIN 31 // from:
  SAY #85487 /* ~Did I? Did you? Death is one thing; I could accept that. But I didn't die, and you didn't stay dead. How could we predict that? How do you prepare for unending torment?~ [OH85487] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",4)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",4)
!Global("OHH_phreyatookcloak","OH7300",1)
~ THEN BEGIN 32 // from:
  SAY #85488 /* ~You have no idea how hard it will get, Hexxat. You can't know. But you'll find out soon enough.~ [OH85488] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",5)
SetGlobal("OHH_phreyamove2","OH7300",1)
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",3)
!IfValidForPartyDialogue("hexxat")
~ THEN BEGIN 33 // from:
  SAY #85491 /* ~Turn back, <PRO_RACE>. It's not too late... not yet...~ [OH85491] */
  IF ~~ THEN REPLY #85495 /* ~I'll turn back when I've destroyed the lich, no sooner.~ */ GOTO 34
  IF ~~ THEN REPLY #85496 /* ~I've nowhere to go but forward.~ */ GOTO 35
  IF ~~ THEN REPLY #85497 /* ~Words are cheap, witch.~ */ GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #85492 /* ~Bold words. But actions are what count.~ [OH85492] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",5)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.1
  SAY #85493 /* ~Believe me when I say you can always go down.~ [OH85493] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",5)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 33.2
  SAY #85494 /* ~When you're alone, words are precious things. More precious than some people's lives.~ [OH85494] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",5)
Enemy()
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",3)
IfValidForPartyDialogue("hexxat")
HasItemEquipedReal("ohhcloak","hexxat")
~ THEN BEGIN 37 // from:
  SAY #85498 /* ~Go back, Hexxat. Haven't you spent enough time among the dead? How much more are you prepared to lose?~ [OH85498] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #85499 /* ~I was like you once, Hexxat. Ready to do anything—sacrifice anyone—to get the job done. Look where it got me. Look where it got US.~ [OH85499] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #85500 /* ~Death is one thing; I could accept that. But I didn't die, and you didn't stay dead. How could we predict that? How do you prepare for unending torment?~ [OH85500] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",4)
SetGlobal("OHH_phreyatookcloak","OH7300",1)
ActionOverride("hexxat",GiveItem("ohhcloak","ohhphrey"))
Enemy()
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",4)
Global("OHH_phreyatookcloak","OH7300",1)
~ THEN BEGIN 40 // from:
  SAY #85501 /* ~You have no idea how hard it will get, Hexxat. You can't know. But you'll find out soon enough.~ [OH85501] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",5)
SetGlobal("OHH_phreyamove2","OH7300",1)
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",6)
~ THEN BEGIN 41 // from:
  SAY #85523 /* ~How are you, Hexxat? Not too cold, I hope. This place does have a rather chilling effect, especially for someone who's lost their cloak.~ [OH85523] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",7)
Enemy()
~ EXTERN ~HEXXA25J~ 203
END

IF ~  Global("OHH_phreya","OH7300",7)
~ THEN BEGIN 42 // from:
  SAY #85524 /* ~I hate to say it, but neither of us is walking away from this.~ [OH85524] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",8)
~ EXIT
END

IF ~  Global("OHH_phreya","OH7300",9)
~ THEN BEGIN 43 // from:
  SAY #85527 /* ~Why are you doing this, Hexxat? Really. What could L have done to earn such loyalty?~ [OH85527] */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #85528 /* ~This is the man who sent you into a vampire's embrace. Who left you to rot in Dragomir's Tomb for centuries!~ [OH85528] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #85529 /* ~You can't trust him any further than you can Korkorran. You know that, right?~ [OH85529] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",10)
Enemy()
~ EXTERN ~HEXXA25J~ 204
END

IF ~  Global("OHH_phreya","OH7300",10)
~ THEN BEGIN 46 // from:
  SAY #85530 /* ~And your friend? Does <PRO_HESHE> trust L too?~ [OH85530] */
  IF ~~ THEN REPLY #85542 /* ~I trust Hexxat.~ */ DO ~SetGlobal("OHH_phreya","OH7300",11)
~ GOTO 48
  IF ~~ THEN REPLY #85543 /* ~Not even a little, but it matters not. Where Hexxat goes, I will follow.~ */ DO ~SetGlobal("OHH_phreya","OH7300",11)
~ GOTO 48
  IF ~~ THEN REPLY #85544 /* ~Does it matter?~ */ DO ~SetGlobal("OHH_phreya","OH7300",11)
~ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.2
  SAY #85531 /* ~No, I suppose it doesn't.~ [OH85531] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.0 46.1
  SAY #85532 /* ~Ha! You're a fool, <PRO_RACE>. You have no idea what price has been paid by people who trusted Hexxat.~ [OH85532] */
  IF ~~ THEN REPLY #85545 /* ~It'll take more than your words to turn me against her.~ */ GOTO 50
  IF ~  !Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85546 /* ~I don't believe you.~ */ GOTO 50
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85546 /* ~I don't believe you.~ */ EXTERN ~HEXXA25J~ 205
  IF ~~ THEN REPLY #85547 /* ~You think I care what price they paid?~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.3
  SAY #85533 /* ~You should. Sooner or later, you'll pay it too.~ [OH85533] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.0 48.1
  SAY #85534 /* ~Killing you now would have saved you disappointment later.~ [OH85534] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from:
  SAY #85535 /* ~You've still got it, Hexxat. But what you've got I can take away.~ [OH85535] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_phreya","OH7300",13)
~ THEN BEGIN 52 // from:
  SAY #85632 /* ~Congratulations, Hexxat. You've made it as far as I did. But I'm afraid you'll go no further.~ [OH85632] */
  IF ~~ THEN EXTERN ~OHHDECOY~ 0
END

IF ~~ THEN BEGIN 53 // from:
  SAY #85633 /* ~There is no deception here, Hexxat. All secrets will be stripped away by Korkorran.~ [OH85633] */
  IF ~~ THEN EXTERN ~OHHDECOY~ 3
END

IF ~~ THEN BEGIN 54 // from:
  SAY #85634 /* ~A professional, right up to the end. I was the same.~ [OH85634] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 220
END

IF ~~ THEN BEGIN 55 // from:
  SAY #85635 /* ~Run along now. Give my regards to L.~ [OH85635] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from:
  SAY #85636 /* ~They've come for the same reason I did, master. Show them the same mercy you showed me.~ [OH85636] */
  IF ~~ THEN DO ~ActionOverride("OHHDECOY",Enemy())
Enemy()
~ EXIT
END
