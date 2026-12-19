// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DAPSEL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAPSEL~

IF ~  NumberOfTimesTalkedTo(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #449 /* ~Oh, thank the gods. Whoever you are, you picked the perfect time to wander by. I could really use some help.~ */
  IF ~~ THEN REPLY #466 /* ~My name is <GABBER>. Who might you be?~ */ GOTO 1
  IF ~~ THEN REPLY #34513 /* ~What seems to be the problem?~ */ GOTO 2
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #450 /* ~The name's Apsel. But please... we don't have time for such pleasantries. I need your help!~ */
  IF ~~ THEN REPLY #34513 /* ~What seems to be the problem?~ */ GOTO 2
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 12.0
  SAY #451 /* ~A wolf somehow got into my workshop and is tearing the place apart. It attacked me as I was opening the shop this morning. I was so startled by the sight of the beast that I accidentally broke the key off in the lock while trying to get away. Now I can't even get back in.~ */
  IF ~~ THEN REPLY #473 /* ~Your shop? What do you sell?~ */ GOTO 3
  IF ~~ THEN REPLY #474 /* ~What is it exactly that you want me to do?~ */ GOTO 4
  IF ~~ THEN REPLY #475 /* ~Tough luck, friend. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #452 /* ~I am a scrimshander. I carve the huge, bony skulls of knucklehead trout into fine works of art. This summer, southlanders will come up and buy my pieces to take back to their fancy shops—that is, of course, if I ever get any work done. Damn wolf!~ */
  IF ~~ THEN REPLY #474 /* ~What is it exactly that you want me to do?~ */ GOTO 4
  IF ~~ THEN REPLY #477 /* ~Quit your whining, you grouchy, old toad. Why don't you be a man and go back in there and kill that thing?~ */ DO ~SetGlobal("Chaotic_Apsel_1","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0 13.0
  SAY #34509 /* ~I'd be most grateful if you could go in there and get rid of that stupid thing for me. Then I could get back to my scrimshaw. Of course, you'll have to find a way to get the door open first.~ */
  IF ~~ THEN REPLY #479 /* ~Very well. I'll dispatch your troublesome hound shortly.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #480 /* ~Sounds like quite a task. What's in it for me?~ */ DO ~IncrementGlobal("Chaotic_Apsel_2","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 7
  IF ~  Class(LastTalkedToBy,THIEF_ALL)
~ THEN REPLY #481 /* ~How am I supposed to get the door open if you broke the key off in the lock?~ */ GOTO 14
  IF ~  !Class(LastTalkedToBy,THIEF_ALL)
~ THEN REPLY #481 /* ~How am I supposed to get the door open if you broke the key off in the lock?~ */ GOTO 15
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #454 /* ~I ought to spin your head for talking to me that way. Ah, forget it. You're not worth it. I'll take my troubles elsewhere.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0 7.0 8.0 14.0 15.0
  SAY #456 /* ~I sincerely thank you. The door to my shop is just around the corner here. Please get rid of that demonic canine as soon as possible.~ */
  IF ~~ THEN DO ~AddJournalEntry(3355,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1 14.1 15.1
  SAY #34510 /* ~All right, you greedy bastard, I'll throw in some gold for your trouble. Will that satisfy your copper-clenching black heart?~ */
  IF ~~ THEN REPLY #479 /* ~Very well. I'll dispatch your troublesome hound shortly.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #3357 /* ~Nope. Not good enough. Sorry. Farewell.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",2)
~ EXIT
END

IF ~  Global("Apsel_Quest","GLOBAL",2)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #34511 /* ~You again. Look, I'm begging you... help me get rid of this wolf? Please? The creature is in there right now, ravaging my workshop as we speak.~ */
  IF ~~ THEN REPLY #479 /* ~Very well. I'll dispatch your troublesome hound shortly.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~  Global("Apsel_Quest","GLOBAL",1)
Global("SPRITE_IS_DEADEHWolf","GLOBAL",0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #459 /* ~What in Tempus's holy name are you still puttering about here for? I can still hear that wolf jumping around in there. If you don't hurry, there won't be anything left of my shop. I'll be ruined!~ */
  IF ~~ THEN REPLY #3360 /* ~Sorry, Apsel. I'll get right to it.~ */ EXIT
  IF ~~ THEN REPLY #3361 /* ~Look, I'll get rid of that wolf when I'm good and ready. Now get out of my way, you worm.~ */ DO ~IncrementGlobal("Chaotic_Apsel_3","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ EXIT
END

IF ~  Global("Apsel_Quest","GLOBAL",1)
Global("SPRITE_IS_DEADEHWolf","GLOBAL",1)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #460 /* ~Ah! My friend! The wolf is no more! I am now a happy man. Thank you for helping me. Here's a little something for your trouble.~ */
  IF ~~ THEN REPLY #276 /* ~Thank you. I must take my leave now. Farewell.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",3)
GivePartyGold(25)
AddXP2DA("Level_1_Easy")
GiveItemCreate("EHDag",LastTalkedToBy,1,1,1)
AddJournalEntry(348,QUEST_DONE)
EraseJournalEntry(3355)
~ EXIT
END

IF ~  Global("Apsel_Quest","GLOBAL",3)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 11 // from:
  SAY #34512 /* ~Hello again, my friend. Thank you again for helping me with my problem.~ */
  IF ~~ THEN REPLY #1668 /* ~Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Apsel_Quest","GLOBAL",0)
Global("Know_Balance","GLOBAL",0)
Global("Chaotic_Apsel_1","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #462 /* ~Please... help me, please.~ */
  IF ~~ THEN REPLY #34513 /* ~What seems to be the problem?~ */ GOTO 2
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Apsel_Quest","GLOBAL",0)
Global("Chaotic_Apsel_1","GLOBAL",1)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #463 /* ~You again. Look, I'm begging you... help me get rid of this wolf? Please? The creature is in there right now, ravaging my workshop as we speak.~ */
  IF ~~ THEN REPLY #474 /* ~What is it exactly that you want me to do?~ */ GOTO 4
  IF ~~ THEN REPLY #470 /* ~Sorry, but I'm rather busy right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 4.2
  SAY #464 /* ~I don't care! Break it down if you have to. I doubt it'll come to that, though. Judging by the looks of you, I'd say you've picked more than your share of locks. My door shouldn't be much of a challenge.~ */
  IF ~~ THEN REPLY #479 /* ~Very well. I'll dispatch your troublesome hound shortly.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #480 /* ~Sounds like quite a task. What's in it for me?~ */ DO ~IncrementGlobal("Chaotic_Apsel_2","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 7
  IF ~~ THEN REPLY #3377 /* ~Forget it. I've got better things to do. Farewell.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 4.3
  SAY #465 /* ~I don't care! Break it down if you have to. I'm sure it'll be nothing compared to the damage that monster inside is capable of.~ */
  IF ~~ THEN REPLY #479 /* ~Very well. I'll dispatch your troublesome hound shortly.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #480 /* ~Sounds like quite a task. What's in it for me?~ */ DO ~IncrementGlobal("Chaotic_Apsel_2","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 7
  IF ~~ THEN REPLY #3377 /* ~Forget it. I've got better things to do. Farewell.~ */ DO ~SetGlobal("Apsel_Quest","GLOBAL",2)
~ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #18298 /* ~Thank the gods you're here. You best go over and speak with Everard. The old warhorse has taken quite a beating, but he still has the strength enough to lead us to safety.~ */
  IF ~~ THEN REPLY #18299 /* ~I shall speak with him straight away. Farewell.~ */ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #18300 /* ~Something sinister is behind this attack... I can feel it in my bones. Whoever or whatever it is, I'd be willing to wager what's left of my shop that it's inside that cursed ice tower. Watch your backs, friends.~ */
  IF ~~ THEN REPLY #18301 /* ~You do the same. Farewell, Apsel.~ */ EXIT
END
