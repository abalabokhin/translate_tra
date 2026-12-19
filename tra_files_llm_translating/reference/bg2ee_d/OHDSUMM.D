// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDSUMM.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDSUMM~

IF ~  GlobalLT("OHD_Dorn_Gorge","OH5100",4)
~ THEN BEGIN 0 // from:
  SAY #75470 /* ~Ho there, travelers. What brings you to this blighted place?~ [OH75470] */
  IF ~~ THEN REPLY #75471 /* ~Now that we're here, I really couldn't tell you.~ */ GOTO 13
  IF ~~ THEN REPLY #75472 /* ~We seek the circle of summoning that can supposedly be found within a tree, which in turn can be found in a gorge.~ */ DO ~SetGlobal("OHD_Dorn_Gorge","OH5100",4)
~ GOTO 2
  IF ~~ THEN REPLY #75473 /* ~You call this lovely pastoral scene blighted? Are you mad, woman?~ */ DO ~SetGlobal("OHD_Dorn_Gorge","OH5100",4)
~ GOTO 3
  IF ~~ THEN REPLY #75474 /* ~Power. What else could attract such as us to such a place?~ */ DO ~SetGlobal("OHD_Dorn_Gorge","OH5100",4)
~ GOTO 2
END

IF ~  Global("OHD_Dorn_Gorge","OH5100",4)
~ THEN BEGIN 1 // from:
  SAY #75573 /* ~You again? You're still alive, so I assume you've yet to enter the gorge. Having second thoughts?~ [OH75573] */
  IF ~~ THEN REPLY #75574 /* ~I was hoping you could tell us more about what happened to the gorge.~ */ GOTO 37
  IF ~~ THEN REPLY #75575 /* ~I haven't even had first thoughts yet.~ */ GOTO 30
  IF ~~ THEN REPLY #75576 /* ~The only path I care to travel leads to the gorge.~ */ GOTO 29
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3
  SAY #75475 /* ~You aren't the first.~ [OH75475] */
  IF ~~ THEN REPLY #75476 /* ~We will be the last.~ */ GOTO 6
  IF ~~ THEN REPLY #75477 /* ~And those before us? I assume they met ends befitting such dire scenery?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #75478 /* ~I'm not mad. Perhaps you are blind?~ [OH75478] */
  IF ~~ THEN REPLY #75479 /* ~I prefer to think of myself as optimistic.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #75480 /* ~Well, there's little enough of that to be found in this place. I am Summerheigh. Welcome.~ [OH75480] */
  IF ~~ THEN REPLY #75481 /* ~Thank you, Summerheigh. I am <CHARNAME>. Have you lived here long?~ */ GOTO 14
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #75482 /* ~I can't say I was there, of course, but I suspect as much.~ [OH75482] */
  IF ~~ THEN REPLY #75483 /* ~I'm truly sorry to hear it.~ */ GOTO 9
  IF ~~ THEN REPLY #75484 /* ~We shall do what we can to avenge them, I promise you.~ */ GOTO 10
  IF ~~ THEN REPLY #75485 /* ~Then they were weak and deserved their fate.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 5.2
  SAY #75486 /* ~Such arrogance marks you as foolish or truly mighty.~ [OH75486] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75487 /* ~We're certainly one or the other. I'm not entirely certain which just yet...~ */ EXTERN ~DORNJ~ 469
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75487 /* ~We're certainly one or the other. I'm not entirely certain which just yet...~ */ GOTO 11
  IF ~~ THEN REPLY #75488 /* ~Call me a fool and you'll experience my might firsthand.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #75489 /* ~Your threats mean nothing to me. The gorge has already taken everything I valued.~ [OH75489] */
  IF ~~ THEN REPLY #75490 /* ~I'm truly sorry to hear that.~ */ GOTO 9
  IF ~~ THEN REPLY #75491 /* ~I care not what the gorge has taken, only what it has to give.~ */ GOTO 11
  IF ~~ THEN REPLY #75492 /* ~Tell me your tale, woman. If it entertains me, perhaps I'll spare your life.~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from:
  SAY #75495 /* ~But little joy.~ [OH75495] */
  IF ~~ THEN EXTERN ~DORNJ~ 468
END

IF ~~ THEN BEGIN 9 // from: 5.0 7.0
  SAY #75498 /* ~I appreciate the sentiment, stranger.~ [OH75498] */
  IF ~~ THEN REPLY #75499 /* ~I am <CHARNAME>. And you are?~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 5.1
  SAY #75509 /* ~It'll come to little enough, but I appreciate the thought.~ [OH75509] */
  IF ~~ THEN REPLY #75510 /* ~I am <CHARNAME>. And you are?~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 6.1 7.1
  SAY #75511 /* ~Only a fool would come to this place. And a greater fool still is the one who doesn't turn back.~ [OH75511] */
  IF ~~ THEN REPLY #75512 /* ~I guess you can consider me a great fool, then.~ */ GOTO 13
  IF ~~ THEN REPLY #75513 /* ~I'm comfortable being a fool; less so with being a great one.~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
  IF ~~ THEN REPLY #75514 /* ~And the one who dares to call me fool is the greatest fool of all.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #75515 /* ~Do what you will. It'll take more than that to intimidate me.~ [OH75515] */
  IF ~~ THEN DO ~AddJournalEntry(91278,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 0.0 7.2 9.0 10.0 11.0
  SAY #75516 /* ~My name is Summerheigh.~ [OH75516] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 4.0 13.0
  SAY #75517 /* ~I've lived here all my life.~ [OH75517] */
  IF ~~ THEN REPLY #75518 /* ~And a full life it looks to have been.~ */ GOTO 15
  IF ~~ THEN REPLY #75519 /* ~I'm sorry to hear it.~ */ GOTO 16
  IF ~~ THEN REPLY #75520 /* ~If you wish that life to continue, prithee skip to the part about the gorge.~ */ GOTO 20
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #75521 /* ~It's empty now. All that once filled me with joy has been twisted beyond recognition, corrupted by the foul creature trapped within the great tree or killed outright.~ [OH75521] */
  IF ~~ THEN REPLY #75522 /* ~You've suffered much.~ */ GOTO 16
  IF ~~ THEN REPLY #75523 /* ~Speaking of the foul creature trapped in the great tree...~ */ GOTO 19
  IF ~~ THEN REPLY #75524 /* ~By the gods, woman, get to the point.~ */ GOTO 22
END

IF ~~ THEN BEGIN 16 // from: 14.1 15.0
  SAY #75525 /* ~Sorrow abounds in the shade of that gnarled monstrosity.~ [OH75525] */
  IF ~~ THEN REPLY #75526 /* ~The tree?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #75527 /* ~The tree, aye. It wasn't always the misshapen thing you see before you. Once this was a place of light and peace. No longer.~ [OH75527] */
  IF ~~ THEN REPLY #75528 /* ~What happened?~ */ GOTO 22
END

IF ~~ THEN BEGIN 18 // from:
  SAY #75529 /* ~All who live here have suffered. We are all like the tree, spoiled and malformed, victims of the beast within it.~ [OH75529] */
  IF ~~ THEN REPLY #75530 /* ~This beast you speak of. What is it?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 15.1 18.0 20.0
  SAY #75531 /* ~I know not the exact nature of the fiend that lurks within the gorge. Perhaps someday, when I've had my fill of this life, I'll venture down into the darkness. For now, I know only the effect it had.~ [OH75531] */
  IF ~~ THEN REPLY #75532 /* ~Do you know how it came to be here?~ */ GOTO 22
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75533 /* ~Interesting. Less informative than I'd hoped, but like my friend Dorn here, I'm getting accustomed to taking action without knowing the entire picture.~ */ EXTERN ~DORNJ~ 473
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75534 /* ~Interesting. Less informative than I'd hoped, but I'm getting accustomed to taking action without knowing the entire picture.~ */ GOTO 22
  IF ~~ THEN REPLY #75535 /* ~If that's all you know, then you're of no use to us. ~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 14.2
  SAY #75537 /* ~You think to sway me with threats? End my life, I beg you. I've naught left to live for.~ [OH75537] */
  IF ~~ THEN REPLY #75538 /* ~I merely wish to know what we shall face within the gorge.~ */ GOTO 19
  IF ~~ THEN REPLY #75539 /* ~You make it mighty tempting. I'll consider your request while you finish with your tale.~ */ GOTO 22
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75540 /* ~If that is your wish.~ */ EXTERN ~DORNJ~ 474
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75540 /* ~If that is your wish.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.3 26.3 27.2 28.2
  SAY #75542 /* ~Do it, kill me, send me to my boy!~ [OH75542] */
  IF ~~ THEN DO ~AddJournalEntry(91278,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 15.2 17.0 19.0 19.2 20.1
  SAY #75543 /* ~My son, oh, my poor boy, Vernus... He sought a portal to the Beastlands.~ [OH75543] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75544 /* ~Did it work?~ */ EXTERN ~DORNJ~ 475
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75544 /* ~Did it work?~ */ GOTO 23
  IF ~~ THEN REPLY #75545 /* ~Obviously, it failed.~ */ GOTO 23
  IF ~~ THEN REPLY #75546 /* ~Show some dignity, woman. Your tears are of no use to us.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1 22.2 22.3
  SAY #75549 /* ~Vernus was an accomplished druid. I don't know what went wrong. My boy, my poor, poor boy...~ [OH75549] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #75550 /* ~Instead of the Beastlands, Vernus's portal reached into the Abyss. If I was only there to help him prepare—but I didn't know. I couldn't know...~ [OH75550] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75551 /* ~I'm sure you did everything you could for your son.~ */ EXTERN ~DORNJ~ 476
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75551 /* ~I'm sure you did everything you could for your son.~ */ GOTO 28
  IF ~~ THEN REPLY #75552 /* ~I won't let Vernus's loss be for nothing. What happened next?~ */ DO ~SetGlobal("OHD_Summerheigh2","GLOBAL",1)
~ GOTO 37
  IF ~~ THEN REPLY #75553 /* ~You couldn't know and I can't care. Get on with it.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.3
  SAY #75556 /* ~If my tale bores you, perhaps I should keep it to myself.~ [OH75556] */
  IF ~~ THEN REPLY #75557 /* ~I'm sorry, Summerheigh. The journey here was long and tiring. I shouldn't have snapped at you. Please continue.~ */ DO ~SetGlobal("OHD_Summerheigh2","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #75558 /* ~THANK you. Come on everyone, the gorge awaits.~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75559 /* ~You'll tell me what I want to know or suffer the consequences.~ */ EXTERN ~DORNJ~ 477
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75559 /* ~You'll tell me what I want to know or suffer the consequences.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.3
  SAY #75561 /* ~You have the manners of a wild boar. I'm done with you. Begone.~ [OH75561] */
  IF ~~ THEN REPLY #75562 /* ~I beg you to reconsider. Our manners are coarse, but our interests are aligned in this matter. In the best case scenario, we will kill the monster that plagues your beloved tree. In the worst, we die. You have nothing to lose.~ */ GOTO 27
  IF ~~ THEN REPLY #75563 /* ~Very well. Your story gave me the opportunity for a pleasant nap, but it's time we were on our way.~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75564 /* ~You may be done with us, old woman. But we're not quite finished with you.~ */ EXTERN ~DORNJ~ 478
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75564 /* ~You may be done with us, old woman. But we're not quite finished with you.~ */ GOTO 21
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #75566 /* ~That's true enough, though if you enter the gorge, there's nothing I can tell you that will alter your fate.~ [OH75566] */
  IF ~~ THEN REPLY #75567 /* ~Then I bid you good day.~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75568 /* ~And there's nothing you can say that will alter yours.~ */ EXTERN ~DORNJ~ 478
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75568 /* ~And there's nothing you can say that will alter yours.~ */ GOTO 21
END

IF ~~ THEN BEGIN 28 // from: 24.1
  SAY #75569 /* ~I cannot go on. Leave me to my sorrows, I beg you.~ [OH75569] */
  IF ~~ THEN REPLY #75570 /* ~As you wish, Summerheigh.~ */ DO ~AddJournalEntry(91281,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75571 /* ~I'll do one better than leave you to your sorrows, old woman—I'll end them.~ */ EXTERN ~DORNJ~ 479
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75571 /* ~I'll do one better than leave you to your sorrows, old woman—I'll end them.~ */ GOTO 21
END

IF ~~ THEN BEGIN 29 // from: 1.2
  SAY #75577 /* ~I wish you the best of luck, but I did the same for Vernus, my boy, my poor, doomed boy.~ [OH75577] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75579 /* ~When it comes to luck and traveling companions, I'm not choosy. I'll take what I can get, and thank you for it.~ */ EXTERN ~DORNJ~ 480
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75578 /* ~When it comes to luck, I'm not choosy. I'll take what I can get, and thank you for it. Farewell, Summerheigh.~ */ EXIT
  IF ~~ THEN REPLY #75580 /* ~I'll settle for luck, but I'd rather have knowledge. Is there anything more you can tell me about what happened after Vernus's death?~ */ GOTO 37
  IF ~~ THEN REPLY #75581 /* ~Only fools and weaklings count on luck. I know not which your Vernus was—perhaps both—but I assure you I am neither.~ */ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 1.1
  SAY #75584 /* ~Make these your last ones of this place. Leave me and Resurrection Gorge to our misery while you're still able.~ [OH75584] */
  IF ~~ THEN REPLY #75585 /* ~I'll consider your words carefully, Summerheigh. Goodbye.~ */ DO ~AddJournalEntry(91284,INFO)
~ EXIT
  IF ~~ THEN REPLY #75586 /* ~Would that I were able to let it go, good lady. But adventure calls from the gorge, and I am powerless to resist.~ */ GOTO 33
  IF ~~ THEN REPLY #75587 /* ~I go where I will, woman. And I choose to go into the gorge.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.2
  SAY #75588 /* ~Then you go to your doom.~ [OH75588] */
  IF ~~ THEN DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.3 34.2
  SAY #75589 /* ~My boy was neither fool nor weakling. You'll see if you enter the gorge—you'll meet your doom, just as he did.~ [OH75589] */
  IF ~~ THEN DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 30.1
  SAY #75590 /* ~Then you go to your doom.~ [OH75590] */
  IF ~~ THEN REPLY #75591 /* ~I would willingly sacrifice myself to save the gorge.~ */ GOTO 34
  IF ~~ THEN REPLY #75592 /* ~You are undoubtedly correct. But perhaps you could shed some light on the nature of that doom. Tell me what happened to your son, Summerheigh.~ */ GOTO 37
  IF ~~ THEN REPLY #75593 /* ~We shall see, old woman.~ */ DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #75594 /* ~Such a noble sentiment—! You remind me of my boy.~ [OH75594] */
  IF ~~ THEN REPLY #75595 /* ~Tell me more of him, please.~ */ GOTO 37
  IF ~~ THEN REPLY #75596 /* ~Hey, I'm not dead YET.~ */ GOTO 35
  IF ~~ THEN REPLY #75597 /* ~Your boy was a weakling and a fool. I fail to see the resemblance.~ */ GOTO 32
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #75598 /* ~If you remain here much longer, that will change as certainly as night does into day.~ [OH75598] */
  IF ~~ THEN REPLY #75599 /* ~Take heart, Summerheigh. Where there's life, there's hope. All is not lost.~ */ DO ~AddJournalEntry(91284,INFO)
~ EXIT
  IF ~~ THEN REPLY #75600 /* ~Believe me, I'll spend the minimum time required to achieve my goals here.~ */ GOTO 36
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75601 /* ~Everything dies.~ */ EXTERN ~DORNJ~ 481
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #75603 /* ~May fortune smile upon you. Few other things will in this place.~ [OH75603] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 1.0 24.2 29.2 33.1 34.0
  SAY #75604 /* ~My boy, ah, my poor, poor boy—he sought to make contact with the Beastlands and instead opened a portal to the Abyss.~ [OH75604] */
  IF ~~ THEN REPLY #75605 /* ~And then?~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #75606 /* ~A great evil escaped into our world through Vernus's portal. ~ [OH75606] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #75607 /* ~But for the great tree's dryad, Yarrow, it would surely have wreaked havoc upon the realm. She used the tree's power to confine the monster to the gorge.~ [OH75607] */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #75608 /* ~For years, its vile presence has poisoned this place. Soon its corrupting touch will spread from Athkatla to Esmeltaran!~ [OH75608] */
  IF ~~ THEN REPLY #75609 /* ~I thought you said it was confined to the gorge.~ */ GOTO 41
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75610 /* ~It'll what now?~ */ EXTERN ~DORNJ~ 482
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75610 /* ~It'll what now?~ */ GOTO 42
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75611 /* ~It will do no such thing. I won't permit it.~ */ EXTERN ~DORNJ~ 483
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75611 /* ~It will do no such thing. I won't permit it.~ */ GOTO 43
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75612 /* ~That remains to be seen.~ */ GOTO 44
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75612 /* ~That remains to be seen.~ */ GOTO 46
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #75613 /* ~For now.~ [OH75613] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 40.2 41.0
  SAY #75614 /* ~The Abyss's corruption touches every part of the tree. With every passing day, the tree grows weaker. Yarrow cannot contain that malign creature much longer.~ [OH75614] */
  IF ~~ THEN REPLY #75615 /* ~Then we must make haste.~ */ GOTO 47
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75616 /* ~So if we fail, unimaginable evil will be unleashed upon the world. Great. That's just great. ~ */ EXTERN ~DORNJ~ 485
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75616 /* ~So if we fail, unimaginable evil will be unleashed upon the world. Great. That's just great. ~ */ GOTO 46
  IF ~~ THEN REPLY #75617 /* ~Then the dryad is fortunate indeed, for her labors near an end.~ */ GOTO 48
END

IF ~~ THEN BEGIN 43 // from: 40.4
  SAY #75621 /* ~Why are you here, anyway?~ [OH75621] */
  IF ~~ THEN REPLY #75622 /* ~We're heroes. Who else would venture into such a place?~ */ GOTO 49
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75623 /* ~Something to do with binding a demon to a sword. I'm not totally clear on it myself, but it seemed like a good idea at the time.~ */ EXTERN ~DORNJ~ 486
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75623 /* ~Something to do with binding a demon to a sword. I'm not totally clear on it myself, but it seemed like a good idea at the time.~ */ GOTO 52
  IF ~~ THEN REPLY #75624 /* ~The gorge is a place of power. We would take that power for ourselves.~ */ GOTO 51
END

IF ~~ THEN BEGIN 44 // from: 40.5 49.0 50.0 51.1
  SAY #75625 /* ~What with your half-orc servant and your overwhelming self-importance, I can't say I'm overly fond of you, <CHARNAME>.~ [OH75625] */
  IF ~~ THEN EXTERN ~DORNJ~ 484
END

IF ~~ THEN BEGIN 45 // from: 46.0
  SAY #75627 /* ~But the evil within the gorge must be stopped, and you appear to be the only ones willing to take on the task. To that end, I will offer you what little aid I can.~ [OH75627] */
  IF ~~ THEN REPLY #75628 /* ~I appreciate that, Summerheigh.~ */ GOTO 47
  IF ~~ THEN REPLY #75629 /* ~You have more to offer than words of encouragement?~ */ GOTO 63
  IF ~~ THEN REPLY #75630 /* ~Finally, a shred of wisdom from your withered hide. What can you do to help us?~ */ GOTO 47
END

IF ~~ THEN BEGIN 46 // from: 40.6 42.2 50.1
  SAY #75631 /* ~Your stunning arrogance and overwhelming sense of self-importance have not endeared you to me, <PRO_RACE>.~ [OH75631] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 47 // from: 42.0 45.0 45.2
  SAY #75632 /* ~There's no straight path to enter the gorge. A treacherous journey awaits you, regardless of what I do. However, I do have some influence over the fey and woodland creatures that make their home in these parts. ~ [OH75632] */
  IF ~~ THEN REPLY #75633 /* ~You'll keep them off our back? That's something, at least. Thank you, Summerheigh.~ */ DO ~SetGlobal("OHD_peaceman","OH5100",1)
SetRestEncounterProbabilityDay(0)
SetRestEncounterProbabilityNight(0)
~ GOTO 61
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75634 /* ~Well, Dorn? Still committed to this fool's errand?~ */ DO ~SetGlobal("OHD_peaceman","OH5100",1)
SetRestEncounterProbabilityDay(0)
SetRestEncounterProbabilityNight(0)
~ EXTERN ~DORNJ~ 488
  IF ~~ THEN REPLY #75635 /* ~Warn them to stay well away from us. I've little patience for those that block my path.~ */ DO ~SetGlobal("OHD_peaceman","OH5100",1)
SetRestEncounterProbabilityDay(0)
SetRestEncounterProbabilityNight(0)
~ GOTO 53
END

IF ~~ THEN BEGIN 48 // from: 42.3
  SAY #75640 /* ~Your arrogance blinds you to the menace you're about to face. I pray to Silvanus your eyes are opened before it's too late for us all.~ [OH75640] */
  IF ~~ THEN REPLY #75641 /* ~I've earned my arrogance, paid for it with toil and blood. And now, the gorge awaits.~ */ DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 43.0
  SAY #75642 /* ~Fools. Madmen. Those who lust for power, or worse—for glory.~ [OH75642] */
  IF ~~ THEN REPLY #75643 /* ~We're those, too. I like to think we offer a well-rounded package.~ */ GOTO 44
  IF ~~ THEN REPLY #75644 /* ~You make those sound like bad things.~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.1
  SAY #75645 /* ~There's a place for all in nature's bosom. But if my fate must rest with another, I'd prefer that <PRO_MANWOMAN> display the finest attributes of their kind, not the basest. ~ [OH75645] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75646 /* ~I'm afraid you're in no position to be choosy.~ */ GOTO 44
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75646 /* ~I'm afraid you're in no position to be choosy.~ */ GOTO 46
END

IF ~~ THEN BEGIN 51 // from: 43.3 52.0
  SAY #75651 /* ~So that's all the gorge is to you? A means to attain power?~ [OH75651] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORNJ~ 487
  IF ~~ THEN REPLY #75652 /* ~If you can't respect our motives, at least give us points for honesty.~ */ GOTO 44
END

IF ~~ THEN BEGIN 52 // from: 43.2
  SAY #75653 /* ~Swords? Demons?~ [OH75653] */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 53 // from: 47.2
  SAY #75664 /* ~Those that live here have suffered enough. I'd not see them endure more. You'll have no trouble from any who heed me.~ [OH75664] */
  IF ~~ THEN DO ~AddJournalEntry(91284,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #75665 /* ~I appreciate the thought, but I'd still know your reasons for coming here.~ [OH75665] */
  IF ~~ THEN EXTERN ~DORNJ~ 492
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.1
  SAY #75667 /* ~The idea of you wielding true power, half-orc... I find it unsettling.~ [OH75667] */
  IF ~~ THEN REPLY #75668 /* ~You're very perceptive.~ */ GOTO 57
  IF ~~ THEN REPLY #75669 /* ~I'll admit Dorn's an acquired taste, but once you get used to him, he's really very... not as terribly awful as he may seem on first glance.~ */ GOTO 58
  IF ~~ THEN REPLY #75670 /* ~More unsettling than living in the shadow of that monster?~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.2
  SAY #75671 /* ~When you put it that way, no.~ [OH75671] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 57 // from: 55.0
  SAY #75673 /* ~Disturbing though it is, you would seem to be my last hope.~ [OH75673] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 58 // from: 55.1
  SAY #75674 /* ~Yet you stand with him.~ [OH75674] */
  IF ~~ THEN REPLY #75675 /* ~Better that than against him, believe you me.~ */ EXTERN ~DORNJ~ 494
  IF ~~ THEN REPLY #75676 /* ~True, but my judgment is notoriously poor.~ */ GOTO 59
  IF ~~ THEN REPLY #75677 /* ~I stand with the worthy. Dorn's strength has earned him a place by my side.~ */ EXTERN ~DORNJ~ 495
END

IF ~~ THEN BEGIN 59 // from: 58.1
  SAY #75678 /* ~That explains much—like why you're here, for instance.~ [OH75678] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 60 // from:
  SAY #75680 /* ~Far be it from me to suggest it is you who has much to learn. Be on your way.~ [OH75680] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from: 47.0
  SAY #75682 /* ~I also have some items that may be of use.~ [OH75682] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0 63.0
  SAY #75683 /* ~You understand that though I support your efforts, I cannot part with them for nothing.~ [OH75683] */
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75684 /* ~We wouldn't ask you to.~ */ EXTERN ~DORNJ~ 496
  IF ~  !IfValidForPartyDialogue("Dorn")
~ THEN REPLY #75684 /* ~We wouldn't ask you to.~ */ DO ~AddJournalEntry(91283,INFO)
StartStore("ohdsumm",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #75685 /* ~Even in nature, commerce reigns. What have you got, and what would you want in return?~ */ DO ~AddJournalEntry(91283,INFO)
StartStore("ohdsumm",LastTalkedToBy(Myself))
~ EXIT
  IF ~  CheckStatGT(Player1,14,STR)
CheckStatGT(Player1,14,CHR)
~ THEN REPLY #75686 /* ~You'll part with more than you'd like if you don't hand them over.~ */ GOTO 65
  IF ~  OR(2)
!CheckStatGT(Player1,14,STR)
!CheckStatGT(Player1,14,CHR)
~ THEN REPLY #75686 /* ~You'll part with more than you'd like if you don't hand them over.~ */ GOTO 64
END

IF ~~ THEN BEGIN 63 // from: 45.1 56.0 57.0 59.0
  SAY #75687 /* ~I have some items that may be of use to you.~ [OH75687] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 64 // from: 62.4
  SAY #75688 /* ~I've lost everything that ever mattered to me already, <PRO_RACE>. If you think I fear you, think again!~ [OH75688] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 62.3
  SAY #75689 /* ~I've lost everything that ever mattered to me already. Here, take what's left; it matters not.~ [OH75689] */
  IF ~~ THEN DO ~AddJournalEntry(91283,INFO)
GiveGoldForce(89)
~ EXIT
END
