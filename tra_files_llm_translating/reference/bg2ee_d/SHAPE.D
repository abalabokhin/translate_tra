// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHAPE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHAPE~

IF ~Global("Frennedan","AR0603",0)
~ THEN BEGIN 0 // from:
  SAY #12620 /* ~Ah! Surely you cannot be my captors, come to torment an old man within his glass prison! You look like none others I have seen here.~ [SLAVE04] */
  IF ~~ THEN REPLY #12621 /* ~No, I am not your captor. I was recently a prisoner myself.~ */ GOTO 1
  IF ~~ THEN REPLY #12623 /* ~Who are you, old man? How did you come to be imprisoned here in such a manner?~ */ GOTO 2
  IF ~~ THEN REPLY #12636 /* ~I am not here to torment you, old man, but I can spare no time to aid you either.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #12622 /* ~Oh, glorious praise to you then, that you have freed yourself. Can you not see your way to helping an old man to his own freedom, then?~ */
  IF ~~ THEN REPLY #12627 /* ~Of course, I will do everything I can to help you. Do you know how I can remove you from your cage?~ */ GOTO 3
  IF ~~ THEN REPLY #12630 /* ~I would prefer to know who you are and how you came to be imprisoned here first.~ */ GOTO 2
  IF ~~ THEN REPLY #12639 /* ~I am not certain I will be able to free you. Do you know how that glass door of yours is opened?~ */ GOTO 7
  IF ~~ THEN REPLY #12641 /* ~I find I trust no one in this prison. You can stay where you are for now, old man.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #12624 /* ~My name is Frennedan, and I have been held in this glass bottle for some time now. Why, I do not know, but I fear it is to be magically experimented on. Please help me!~ */
  IF ~~ THEN REPLY #12632 /* ~Of course, I will do everything I can to help you. Do you know how I can remove you from your cage?~ */ GOTO 3
  IF ~~ THEN REPLY #12633 /* ~I have seen others that have been experimented on, as you say. It is a most terrible thing... do you know who is behind all of this?~ */ GOTO 4
  IF ~~ THEN REPLY #12642 /* ~I am not certain I can free you. Do you know how to open your glass door?~ */ GOTO 7
  IF ~~ THEN REPLY #12643 /* ~I am not certain I trust you, Frennedan. Perhaps someone has put you in your cage for a good reason.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 4.0
  SAY #12629 /* ~There is a key in one of the chests that will open up this door. Please hurry!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34108 /* ~Find the key to release Frennedan.

I have agreed to free Frennedan from his glass cage. Apparently, there is a key in one of the chests in the same room that will open his door and let him out.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #12634 /* ~No, I know nothing of who has done all of this, my <LADYLORD>. Please help me! I fear I am too old to survive for long!~ */
  IF ~~ THEN REPLY #12635 /* ~Of course, I will do everything I can to help you. Do you know how I can remove you from your cage?~ */ GOTO 3
  IF ~~ THEN REPLY #12674 /* ~I am unsure if I am even able to aid you. Do you know how to unlock the glass door of your cage?~ */ GOTO 7
  IF ~~ THEN REPLY #12675 /* ~You seem too eager and I trust too little to let you out. You will stay where you are.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.3 2.3 4.2 7.1
  SAY #12637 /* ~Aaaah! You will not help an old, feeble man?~ */
  IF ~~ THEN DO ~SmallWait(7)
CreateVisualEffectObject("SPFLESHS",Myself)
Polymorph(BOY)
SetGlobal("Frennedan","AR0603",3)
Wait(1)
StartDialogueNoSet([PC])
~ EXIT
END

IF ~Global("Frennedan","AR0603",3)
~ THEN BEGIN 6 // from:
  SAY #12638 /* ~Perhaps you will aid a helpless little boy, then? Would you, kind <LADYLORD>? I am ever so cold and lonely.~ */
  IF ~~ THEN REPLY #12647 /* ~What?! What manner of sorcery is this?! You turn into a boy before my eyes and expect me to trust you? Explain yourself!~ */ GOTO 9
  IF ~~ THEN REPLY #16102 /* ~Very well. I will assist you.~ */ UNSOLVED_JOURNAL #34108 /* ~Find the key to release Frennedan.

I have agreed to free Frennedan from his glass cage. Apparently, there is a key in one of the chests in the same room that will open his door and let him out.~ */ GOTO 12
  IF ~~ THEN REPLY #12649 /* ~I know not what you are, but you will stay in that glass cage safely away from me.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 1.2 2.2 4.1
  SAY #12640 /* ~There is a key in one of the chests, I believe. Oh, please find it and help me! Please aid an old man!~ */
  IF ~~ THEN REPLY #12644 /* ~Very well, I shall find it and release you. Nobody should be treated like this.~ */ UNSOLVED_JOURNAL #34108 /* ~Find the key to release Frennedan.

I have agreed to free Frennedan from his glass cage. Apparently, there is a key in one of the chests in the same room that will open his door and let him out.~ */ GOTO 8
  IF ~~ THEN REPLY #12646 /* ~I am unsure... you seem far too eager somehow. How do I know I can trust you?~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #12645 /* ~Please hurry!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #12648 /* ~*sniff* I just would like to be free ever so much, <PRO_SIRMAAM>. Please help me. Please let me go.~ */
  IF ~~ THEN REPLY #12651 /* ~You talk like a boy, but a moment ago you spoke as an old man. I would know what you were before I free you... I have had enough of doppelgangers.~ */ GOTO 11
  IF ~~ THEN REPLY #12655 /* ~I'll not be so easily tricked! You'll stay behind that glass where you belong!~ */ GOTO 10
  IF ~~ THEN REPLY #12656 /* ~Very well. Be warned, however, that I shall keep a close eye on you. The first sign of a threat from you and it shall be the last you make, I swear.~ */ UNSOLVED_JOURNAL #34108 /* ~Find the key to release Frennedan.

I have agreed to free Frennedan from his glass cage. Apparently, there is a key in one of the chests in the same room that will open his door and let him out.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 6.2 9.1 11.0
  SAY #12650 /* ~No, no, please! Won't you even help a little boy? Ooooh...~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",4)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #12652 /* ~I'm not a dop, a dop... one of those. Whatever that is, <SIRMAAM>. Ooooh, I don't know what to say to get you to help me. I've been in here for so long.~ */
  IF ~~ THEN REPLY #12654 /* ~I would be quite the fool to release you, then, wouldn't I? You'll stay where you are until you convince me otherwise.~ */ GOTO 10
  IF ~~ THEN REPLY #12653 /* ~Ah, very well, then. I will attempt to release you, then. I shall watch you carefully, however, and the first move you make shall be your last!~ */ UNSOLVED_JOURNAL #34108 /* ~Find the key to release Frennedan.

I have agreed to free Frennedan from his glass cage. Apparently, there is a key in one of the chests in the same room that will open his door and let him out.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 6.1 9.2 11.1
  SAY #12657 /* ~Thank you! Oh, thank you ever so much! Please hurry!~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",1)
~ EXIT
END

IF ~OpenState("DOOR02",FALSE)
OR(2)
Global("Frennedan","AR0603",0)
Global("Frennedan","AR0603",4)
~ THEN BEGIN 13 // from:
  SAY #12658 /* ~Please let me out of here. I beg of you to hurry!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #12659 /* ~Thank you kindly for letting me go. I am ever so tired, but I cannot wait to taste true freedom.~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",1)
~ EXIT
END

IF ~Global("Frennedan","AR0603",1)
!See(NearestEnemyOf([PC]))
!See(NearestEnemyOf(Myself))
~ THEN BEGIN 15 // from:
  SAY #12660 /* ~Thanks for freeing me! I am not being troublesome, am I? I mean no harm.~ */
  IF ~~ THEN REPLY #12661 /* ~I shall not endanger my party by having you at our backs. Find your own way to the surface.~ */ DO ~EraseJournalEntry(34108)~ SOLVED_JOURNAL #47523 /* ~Find the key to release Frennedan.

Frennedan has been released from his cage with a key that I found in the main room outside his prison.~ */ GOTO 16
  IF ~~ THEN REPLY #12664 /* ~Do you know anything about the prison, such as a way out?~ */ DO ~EraseJournalEntry(34108)~ SOLVED_JOURNAL #47523 /* ~Find the key to release Frennedan.

Frennedan has been released from his cage with a key that I found in the main room outside his prison.~ */ GOTO 18
  IF ~~ THEN REPLY #12665 /* ~Are you sure you don't know who is behind all of this? Anything you could tell me would be most useful.~ */ DO ~EraseJournalEntry(34108)~ SOLVED_JOURNAL #47523 /* ~Find the key to release Frennedan.

Frennedan has been released from his cage with a key that I found in the main room outside his prison.~ */ GOTO 19
  IF ~~ THEN REPLY #12666 /* ~Whatever you are, I have decided to end your existence just in case!~ */ DO ~EraseJournalEntry(34108)~ SOLVED_JOURNAL #47523 /* ~Find the key to release Frennedan.

Frennedan has been released from his cage with a key that I found in the main room outside his prison.~ */ GOTO 16
  IF ~~ THEN REPLY #12670 /* ~No, it is nothing.~ */ DO ~EraseJournalEntry(34108)~ SOLVED_JOURNAL #47523 /* ~Find the key to release Frennedan.

Frennedan has been released from his cage with a key that I found in the main room outside his prison.~ */ GOTO 20
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.3
  SAY #12662 /* ~What? Impudent lout!~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLESHS",Myself)
Enemy()
Polymorph(DOPPLEGANGER)
~ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 21.0 22.0
  SAY #12663 /* ~Now I will kill you all, foolish ones!~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",2)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.1
  SAY #12667 /* ~No, I am sorry. I saw nothing when I was brought here.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 15.2
  SAY #12668 /* ~No, I have seen nothing of my captor since my arrival. Only his servants. I am afraid I know little.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 15.4 18.0 19.0
  SAY #12669 /* ~I cannot wait to finally be free of this horrible place. Thank you for allowing me to follow you out, my <LADYLORD>.~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",1)
~ EXIT
END

IF ~False()
~ THEN BEGIN 21 // from:
  SAY #12672 /* ~What?! You attack me?!~ */
  IF ~~ THEN GOTO 17
END

IF ~False()
~ THEN BEGIN 22 // from:
  SAY #12673 /* ~I find it truly amazing that you have made it this far, tasty one, seeing as you can be so easily fooled!~ */
  IF ~~ THEN DO ~SetGlobal("Frennedan","AR0603",2)
CreateVisualEffectObject("SPFLESHS",Myself)
Polymorph(RAKSHASA)
~ GOTO 17
END
