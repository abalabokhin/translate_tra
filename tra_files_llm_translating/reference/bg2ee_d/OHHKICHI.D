// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHKICHI.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHKICHI~

IF ~  Global("OHH_kichichallenge","OH7100",1)
~ THEN BEGIN 0 // from:
  SAY #83396 /* ~Eh? Who are you? I'm busy. Go away.~ */
  IF ~~ THEN REPLY #83397 /* ~I am <CHARNAME>.~ */ GOTO 1
  IF ~~ THEN REPLY #83398 /* ~Who are you?~ */ GOTO 4
  IF ~~ THEN REPLY #83399 /* ~Very well.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #83400 /* ~I am glad for you. Now go away. You're distracting me.~ */
  IF ~~ THEN REPLY #83401 /* ~As you wish.~ */ EXIT
  IF ~~ THEN REPLY #83402 /* ~Gladly, but before I do, could you point me in the direction of the Claw of the Black Leopard?~ */ GOTO 2
  IF ~~ THEN REPLY #83403 /* ~I could distract you much, much worse, spirit.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #83404 /* ~Hah!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 1.2 5.2 13.1 14.2
  SAY #83405 /* ~Such arrogance... It is impressive, in a way.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #83406 /* ~Who am I?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #83407 /* ~I am Ki Chin Sang!~ */
  IF ~~ THEN REPLY #83408 /* ~Pleased to meet you, Ki Chin Sang. I am <CHARNAME>.~ */ GOTO 1
  IF ~~ THEN REPLY #83409 /* ~You say that as though it means something.~ */ GOTO 6
  IF ~~ THEN REPLY #83410 /* ~Your time in this world is finished, Ki Chin Sang.~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #83411 /* ~What are you doing here? Explain yourself.~ */
  IF ~~ THEN REPLY #83412 /* ~I am here for the Claw of the Black Leopard.~ */ GOTO 8
  IF ~~ THEN REPLY #83416 /* ~It's a long story, far too long to tell right now, but it ends with me in Athkatla with the Black Leopard's Claw.~ */ GOTO 8
  IF ~~ THEN REPLY #83417 /* ~I'll let my actions speak for me.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #83418 /* ~Is that so? All right. Let's see what you have to say for yourself, then.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1
  SAY #83419 /* ~Is that so? Well, good luck getting it—the gods know you'll need it.~ */
  IF ~~ THEN REPLY #83420 /* ~What do you mean?~ */ GOTO 10
  IF ~~ THEN REPLY #83421 /* ~I need no luck.~ */ GOTO 9
  IF ~~ THEN REPLY #83422 /* ~Thanks.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #83423 /* ~Spoken like someone who doesn't know how unlucky <PRO_HESHE> is about to become.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 2.0 8.0 8.2 9.0
  SAY #83431 /* ~Only one who holds the key to the master's crypt can reach the Claw. And you don't have the key.~ */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83432 /* ~How do you know that?~ */ GOTO 14
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83432 /* ~How do you know that?~ */ EXTERN ~HEXXATJ~ 413
  IF ~~ THEN REPLY #83433 /* ~Where is it?~ */ GOTO 11
  IF ~~ THEN REPLY #83434 /* ~You are clearly very wise. So do the wise thing: Give me the key.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.2
  SAY #83435 /* ~You'd like to know that, wouldn't you?~ */
  IF ~~ THEN REPLY #83439 /* ~Very much so.~ */ GOTO 26
  IF ~~ THEN REPLY #83440 /* ~Uh, yes. That's why I asked.~ */ GOTO 26
  IF ~~ THEN REPLY #83441 /* ~I can make you tell me—or at least regret not telling me.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.3 11.2 20.1 26.2
  SAY #83442 /* ~Hah! You think I fear you? Here, let me show you how terrified I am.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #83445 /* ~The blood-drinker is correct.~ */
  IF ~~ THEN REPLY #83449 /* ~You have the key? Excellent. Can I have it?~ */ GOTO 15
  IF ~~ THEN REPLY #83450 /* ~Convenient. Give it to me, and I'll be on my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 14 // from: 10.0
  SAY #83451 /* ~Because I hold the key.~ */
  IF ~~ THEN REPLY #83457 /* ~May I have it?~ */ GOTO 15
  IF ~~ THEN REPLY #83459 /* ~Is there anything I could say or do that would get you to fork it over?~ */ GOTO 21
  IF ~~ THEN REPLY #83460 /* ~That makes things easy. Hand it over.~ */ GOTO 3
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.0
  SAY #83462 /* ~Are you JOKING?~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #83471 /* ~NO, YOU CANNOT HAVE THE KEY!~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #83473 /* ~Where do you find the arrogance to even presume to ask such a question?~ */
  IF ~~ THEN REPLY #83491 /* ~Forgive me, Master Sang. My excitement got the better of me.~ */ GOTO 19
  IF ~~ THEN REPLY #83492 /* ~I've a chest of drawers back in Athkatla that's full of arrogance.~ */ GOTO 20
  IF ~~ THEN REPLY #83493 /* ~I'll show you where my arrogance comes from, dead man.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 3.0 17.2 21.2 23.4
  SAY #83497 /* ~I'll show you where arrogance takes you, little <PRO_RACE>!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #83498 /* ~Finally, you treat me with some respect. Not that it will get you the key any more quickly.~ */
  IF ~~ THEN REPLY #83499 /* ~Let me prove myself worthy, master.~ */ GOTO 21
  IF ~~ THEN REPLY #83500 /* ~Not even a little more quickly?~ */ GOTO 22
  IF ~~ THEN REPLY #83501 /* ~If that's so, I see no reason to treat you with respect any longer.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 17.1 19.2
  SAY #83502 /* ~Then return from whence you came. I've no use for you here.~ */
  IF ~~ THEN REPLY #83503 /* ~Please, master. I must have the key.~ */ GOTO 21
  IF ~~ THEN REPLY #83504 /* ~Give me the damn key, wraith!~ */ GOTO 12
END

IF ~~ THEN BEGIN 21 // from: 14.1 19.0 20.0
  SAY #83505 /* ~You think you're worthy of the key? It is to laugh!~ */
  IF ~~ THEN REPLY #83507 /* ~Let me prove my worth to you. Please.~ */ GOTO 22
  IF ~~ THEN REPLY #83508 /* ~Good, laughter is good. Let me entertain you further—tell me what I must do to acquire the key.~ */ GOTO 23
  IF ~~ THEN REPLY #83509 /* ~You'll not be laughing when I'm done with you.~ */ GOTO 18
END

IF ~~ THEN BEGIN 22 // from: 19.1 21.0
  SAY #83512 /* ~Very well.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 21.1 22.0
  SAY #83514 /* ~Outside this room are six sarcophagi. Inside each is one of the master's most trusted lieutenants. Defeat them all, and you will have proven yourself worthy. I will give you the key.~ */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83515 /* ~I will do this to prove myself to you.~ */ GOTO 24
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83515 /* ~I will do this to prove myself to you.~ */ EXTERN ~HEXXATJ~ 414
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83516 /* ~Six? Is that all? I'll see you in a couple minutes.~ */ GOTO 25
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83516 /* ~Six? Is that all? I'll see you in a couple minutes.~ */ EXTERN ~HEXXATJ~ 414
  IF ~~ THEN REPLY #83517 /* ~I think I'll just take the key from you now, old man.~ */ GOTO 18
END

IF ~~ THEN BEGIN 24 // from: 23.0 25.0 26.0
  SAY #83519 /* ~Go away now. If you survive, come back; I'll give you the key then. Go. Get out!~ */
  IF ~~ THEN DO ~AddJournalEntry(83513,QUEST)
AddJournalEntry(83511,INFO)
SetGlobal("OHH_kichichallenge","OH7100",2)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.2 26.1
  SAY #83520 /* ~Big words. We'll see how big you talk when you've finished the test. Assuming it doesn't finish you first.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 26 // from: 11.0 11.1
  SAY #83521 /* ~Outside this room are six sarcophagi. Inside each is one of the master's most trusted lieutenants. Defeat them all, and you will have proven yourself worthy. I will give you the key.~ */
  IF ~~ THEN REPLY #83525 /* ~I will do this to prove myself to you.~ */ GOTO 24
  IF ~~ THEN REPLY #83526 /* ~Six? Is that all? I'll see you in a couple minutes.~ */ GOTO 25
  IF ~~ THEN REPLY #83528 /* ~Tell me where I can find the key, old man.~ */ GOTO 12
END

IF ~  Global("OHH_kichichallenge","OH7100",3)
~ THEN BEGIN 27 // from:
  SAY #83523 /* ~Back so soon, <PRO_RACE>? I cannot believe you've defeated all six of the master's guardians.~ */
  IF ~~ THEN REPLY #83527 /* ~Just catching my breath, master.~ */ GOTO 28
  IF ~~ THEN REPLY #83529 /* ~But I have. All six, gone. It was easy.~ */ GOTO 29
  IF ~~ THEN REPLY #83531 /* ~Not yet. But I will.~ */ EXIT
  IF ~~ THEN REPLY #83533 /* ~I'll deal with them in short order. But first, I'm going to deal with you.~ */ GOTO 32
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #83538 /* ~Well, catch it somewhere else. Your breathing distracts me from the ancients' wisdom.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.1
  SAY #83540 /* ~You think to fool the great Ki Chin Sang?~ */
  IF ~~ THEN REPLY #83542 /* ~I had hoped to.~ */ GOTO 30
  IF ~~ THEN REPLY #83544 /* ~No, not really.~ */ GOTO 31
  IF ~~ THEN REPLY #83545 /* ~No. I think to destroy him.~ */ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #83547 /* ~Hah! A foolish hope, that. Now go away. I've important matters to attend to.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.1
  SAY #83548 /* ~You are learning, little <PRO_RACE>. In a few hundred lifetimes, you might possibly have the slightest potential of beginning to achieve a modicum of wisdom.~ */
  IF ~~ THEN REPLY #83550 /* ~Thanks?~ */ EXIT
  IF ~~ THEN REPLY #83552 /* ~You know, I'd tell you to drop dead, but you don't seem to have the knack for it.~ */ GOTO 33
  IF ~~ THEN REPLY #83554 /* ~That does it. Give me the key or I'll stuff your leg down your throat.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 27.3 29.2 31.2
  SAY #83556 /* ~Oh, you're scaring me! I'm sooooo frightened of you. Idiot!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.1
  SAY #83559 /* ~Are you still here? Get out, get out!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_kichichallenge","OH7100",5)
~ THEN BEGIN 34 // from:
  SAY #83530 /* ~Jiang Dai. Ming-hua Dai. Yi Niu... You defeated them. You defeated them all.~ */
  IF ~~ THEN REPLY #83532 /* ~I did. Am I worthy to take the master's key now?~ */ DO ~SetGlobal("OHH_kichichallenge","OH7100",6)
~ GOTO 35
  IF ~~ THEN REPLY #83535 /* ~Surprised?~ */ DO ~SetGlobal("OHH_kichichallenge","OH7100",6)
~ GOTO 36
  IF ~~ THEN REPLY #83536 /* ~I'm just getting started, old man.~ */ DO ~SetGlobal("OHH_kichichallenge","OH7100",6)
~ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #83537 /* ~It is yours! Take it, take it, gentle master!~ */
  IF ~~ THEN DO ~AddJournalEntry(85168,INFO)
GiveItem("OHHKEY",Player1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #83539 /* ~Here, the key—it is yours now, gentle master. Take it, please; do me the honor of taking the key.~ */
  IF ~~ THEN DO ~AddJournalEntry(85168,INFO)
GiveItem("OHHKEY",Player1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 34.2
  SAY #83541 /* ~Please, spare me! Here is the key; take it, it's yours now. But leave your gentle servant Ki Chin Sang in peace.~ */
  IF ~~ THEN REPLY #83543 /* ~Thank you for the key, Ki Chin Sang. I'll take good care of it for you.~ */ GOTO 40
  IF ~~ THEN REPLY #83546 /* ~All right. But you owe me, Ki Chin Sang.~ */ GOTO 39
  IF ~~ THEN REPLY #83560 /* ~I'll leave you in peace, all right.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.2
  SAY #83561 /* ~No! NO!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 37.1
  SAY #83562 /* ~Anything! Anything that I have, it is yours, master. Thank you, thank you!~ */
  IF ~~ THEN DO ~GiveItem("OHHKEY",Player1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 37.0
  SAY #83563 /* ~I am certain you will, master. I can think of no safer place for it to be than upon your person.~ */
  IF ~~ THEN DO ~GiveItem("OHHKEY",Player1)
DestroySelf()
~ EXIT
END
