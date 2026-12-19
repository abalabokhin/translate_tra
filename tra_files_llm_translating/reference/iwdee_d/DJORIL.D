// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJORIL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJORIL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 18 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4193 /* ~What do we have here? Another slave for the pens, perhaps? Speak up. What do you want?!~ */
  IF ~~ THEN REPLY #8952 /* ~I seek the one in charge.~ */ GOTO 2
  IF ~~ THEN REPLY #8958 /* ~Nothing at this time, farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 18 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #8954 /* ~You again. What do you want?~ */
  IF ~~ THEN REPLY #8952 /* ~I seek the one in charge.~ */ GOTO 2
  IF ~~ THEN REPLY #8958 /* ~Nothing at this time, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #8956 /* ~Well, you've found him. I'm Joril Frostbeard, and I rule here. What do you want of me?~ */
  IF ~~ THEN REPLY #9024 /* ~What gives you the right to rule this glacier, Joril? Certainly the slaves would contest your rule.~ */ GOTO 19
  IF ~~ THEN REPLY #8957 /* ~I see no symbol of office... no title, Joril. By what right do you rule?~ */ GOTO 19
  IF ~~ THEN REPLY #8958 /* ~Nothing at this time, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 19.0 19.1
  SAY #8961 /* ~Watch your tongue, fool! Kreg is dead, and now I am the chosen lieutenant. Who dares to say otherwise?~ */
  IF ~~ THEN REPLY #8962 /* ~It is my understanding that the *master* chooses his lieutenants. Did he choose you, Joril?~ */ DO ~AddJournalEntry(34385,QUEST)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8963 /* ~I... Well... Kreg was weak and a fool. He didn't deserve to be Jarl. How else could I have slain him so easily?~ */
  IF ~  CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #8964 /* ~I am not here to argue the point with you. I have come to collect the badge.~ */ GOTO 5
  IF ~~ THEN REPLY #18371 /* ~Listen, jackass. I am not here to argue with you. Just give me the damn badge.~ */ GOTO 20
  IF ~~ THEN REPLY #18372 /* ~This is pointless. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 14.0
  SAY #8965 /* ~Bah! And what if I refuse to hand it over, *little* one? Do you think you can defeat me and my warriors combined?~ */
  IF ~~ THEN REPLY #8966 /* ~Joril, think about it. If you do not give me the badge, who do you think will be sent to collect it next?~ */ DO ~AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,8563)
GiveItem("Joril",LastTalkedToBy)
SetGlobal("Got_Joril_Badge","GLOBAL",1)
AddJournalEntry(34384,QUEST)
~ GOTO 6
  IF ~~ THEN REPLY #8967 /* ~Very well, if it is a fight you want, a fight you shall have.~ */ DO ~AddXP2DA("Level_10_Very_Hard")
DisplayStringNoNameDlg(Myself,8562)
AddJournalEntry(34383,QUEST)
~ GOTO 16
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8969 /* ~Urrrh! To the Nine Hells with you! Here, take the damn badge... but when you return to your master tell him of my feat. He will see that Kreg was too weak to carry out his plans!~ */
  IF ~  Global("Fool_Joril","GLOBAL",1)
~ THEN REPLY #8970 /* ~So tell me, Joril. How did you manage to kill your father?~ */ GOTO 7
  IF ~  !Global("Fool_Joril","GLOBAL",1)
~ THEN REPLY #8971 /* ~What is this feat you speak of?~ */ GOTO 15
  IF ~~ THEN REPLY #8972 /* ~Farewell for now, Joril.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 15.0
  SAY #8973 /* ~Humph... I challenged the old fool to prove his worth as Jarl. I told him a true leader would be able to subdue the wyrms in the cavern. He couldn't refuse me, or he'd lose the respect of the tribe...~ */
  IF ~~ THEN REPLY #7857 /* ~Go on.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #8974 /* ~He didn't know that I'd made a pact with the wyrms. I told them I'd give them sacrifices if they'd pretend to be beaten and jump the old fool when he turned his back. They agreed.~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #8975 /* ~You didn't even have the stones to kill him yourself?~ */ GOTO 9
  IF ~~ THEN REPLY #8976 /* ~Tell me about these sacrifices, Joril.~ */ DO ~SetGlobal("Know_Sacrifices","GLOBAL",1)
AddJournalEntry(34382,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #8977 /* ~What wyrms, Joril?~ */ GOTO 17
  IF ~~ THEN REPLY #8972 /* ~Farewell for now, Joril.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8980 /* ~Arrrrgh! You dare to call me a coward? Watch your tongue before I offer you up on the altar...~ */
  IF ~~ THEN REPLY #8981 /* ~You mentioned sacrifices. Tell me about them, Joril.~ */ DO ~SetGlobal("Know_Sacrifices","GLOBAL",1)
AddJournalEntry(34241,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #8982 /* ~What are these wyrms you mentioned?~ */ GOTO 17
  IF ~~ THEN REPLY #8972 /* ~Farewell for now, Joril.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.0 17.0
  SAY #8984 /* ~Slaves. I give the wyrms a slave a day. There's plenty available, and I can always get more.~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #8985 /* ~The slaves are to be freed, Joril.~ */ DO ~AddXP2DA("Level_10_Very_Hard")
DisplayStringNoNameDlg(Myself,8562)
AddJournalEntry(34337,QUEST)
~ GOTO 11
  IF ~~ THEN REPLY #8986 /* ~I want to be allowed to look around.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8987 /* ~Free the slaves? Never... Who are you really? If you were who you pretend to be, you would never make such a demand. Die, fool!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #8989 /* ~So look. Who's stopping you?~ */
  IF ~~ THEN REPLY #8972 /* ~Farewell for now, Joril.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 19.2
  SAY #8990 /* ~Oh, really? And just who do you think you are that you can walk in here and... Wait... Who sent you here?~ */
  IF ~~ THEN REPLY #8991 /* ~Who do you think sent me, Joril?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8992 /* ~Yes... who indeed. So... He sends a *minion* to collect the badge... I'm not worthy of his personal attention. Is that it?!~ */
  IF ~~ THEN REPLY #8993 /* ~I am not here to discuss your personal worth. I am here for the badge.~ */ DO ~AddJournalEntry(34324,QUEST)
~ GOTO 5
END

IF ~~ THEN BEGIN 15 // from: 6.1
  SAY #8994 /* ~The slaying of Kreg, my father! He was weak and a fool. He didn't deserve to be Jarl. How else could I have slain him so easily?~ */
  IF ~~ THEN REPLY #8995 /* ~So tell me, Joril. How did you manage to kill your father?~ */ GOTO 7
END

IF ~~ THEN BEGIN 16 // from: 5.1 20.0
  SAY #8997 /* ~Ha! I will crush the life out of you with my bare hands. Die, fool!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 8.2 9.1
  SAY #8998 /* ~Go see for yourself. Leave here and take the path to the left.~ */
  IF ~~ THEN REPLY #8999 /* ~You said something about sacrifices. Tell me about them.~ */ GOTO 10
END

IF WEIGHT #0 ~  Global("Got_Joril_Badge","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #9000 /* ~You again? You have what you came for. Get out of my sight!~ */
  IF ~~ THEN REPLY #9001 /* ~Yes, I have the badge. Now I have come for your life. Prepare to die!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 2.0 2.1
  SAY #9019 /* ~This badge gives me the right, *small* one. It is a symbol given to all lieutenants in service to the master. Where once my father held it, now *I* hold it.~ */
  IF ~  Global("Fool_Joril","GLOBAL",1)
~ THEN REPLY #9020 /* ~It is my understanding that Kreg Frostbeard still rules.~ */ GOTO 3
  IF ~  Global("Fool_Joril","GLOBAL",1)
~ THEN REPLY #9021 /* ~Yes, killing your father gained you the throne.~ */ GOTO 3
  IF ~~ THEN REPLY #9022 /* ~If that badge proves you rule, then I've come to take it from you.~ */ GOTO 13
  IF ~~ THEN REPLY #9023 /* ~Very well, then, that is all I wished to know. Farewell, Joril.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 4.1
  SAY #18373 /* ~Jackass?! How dare you! Who the hell do you think you are talking to?~ */
  IF ~~ THEN REPLY #18374 /* ~Talking? I think I am listening to the braying of a donkey.~ */ GOTO 16
  IF ~~ THEN REPLY #18372 /* ~This is pointless. Farewell for now.~ */ EXIT
END
