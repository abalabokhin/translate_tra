// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMALASIM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMALASIM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7949 /* ~Take one more step and these slaves will die. You see the golems to each side of me? They are more than capable of killing all of these pathetic creatures.~ */
  IF ~~ THEN REPLY #10508 /* ~Hold on. I'm not going anywhere. Just don't hurt the slaves.~ */ DO ~Enemy()
~ GOTO 1
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #10509 /* ~Malavon, I have just one word for you: Stam.~ */ DO ~Enemy()
~ GOTO 8
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,8,INT)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN REPLY #10510 /* ~Malavon, I have just one word for you: Met.~ */ DO ~SetGlobal("Golem_Commands","GLOBAL",2)
Enemy()
~ GOTO 9
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #10511 /* ~Malavon, I have two words for you: Kalam, Stam.~ */ DO ~SetGlobal("Golem_Commands","GLOBAL",3)
Enemy()
~ GOTO 10
  IF ~~ THEN REPLY #10513 /* ~What's your problem? Too afraid to fight me one-on-one?~ */ DO ~Enemy()
~ GOTO 2
  IF ~~ THEN REPLY #10515 /* ~Eh, you're bluffing.~ */ DO ~Enemy()
~ GOTO 3
  IF ~~ THEN REPLY #10516 /* ~You think I care about your stupid slaves? Go ahead and kill them. It'll just give me more time to get to you.~ */ DO ~Enemy()
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 7.1
  SAY #10517 /* ~Okay. Drop your weapons. *Drop them!* Drop any wands or potions you have, too. We wouldn't want to hurt the precious little pathetic svirfneblin, now would we?~ */
  IF ~~ THEN REPLY #10518 /* ~I changed my mind. You're dead.~ */ GOTO 4
  IF ~~ THEN REPLY #10521 /* ~You're crazy.~ */ GOTO 6
  IF ~~ THEN REPLY #10522 /* ~Fine, fine. I'll do it. Are you happy now?~ */ DO ~ActionOverride(LastTalkedToBy,DropInventory())
~ GOTO 5
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #10509 /* ~Malavon, I have just one word for you: Stam.~ */ DO ~Enemy()
~ GOTO 8
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,8,INT)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN REPLY #10510 /* ~Malavon, I have just one word for you: Met.~ */ DO ~AddexperienceParty(35000)
SetGlobal("Golem_Commands","GLOBAL",2)
Enemy()
~ GOTO 9
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #10511 /* ~Malavon, I have two words for you: Kalam, Stam.~ */ DO ~AddexperienceParty(45000)
SetGlobal("Golem_Commands","GLOBAL",3)
Enemy()
~ GOTO 10
END

IF ~~ THEN BEGIN 2 // from: 0.4
  SAY #10523 /* ~No, not really. I just like using morality against people. I also like watching these worms die. Why not combine the two? It's fun for everyone. Well, maybe just for me. I don't know. I haven't been out of here much recently. Why should I? Ha ha! I can see everything from here! I AM ALWAYS WATCHING, WATCHING!~ */
  IF ~~ THEN REPLY #10521 /* ~You're crazy.~ */ GOTO 6
  IF ~~ THEN REPLY #10524 /* ~I'm calling your bluff. You're not going to kill those slaves.~ */ GOTO 3
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #10509 /* ~Malavon, I have just one word for you: Stam.~ */ DO ~Enemy()
~ GOTO 8
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,8,INT)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN REPLY #10510 /* ~Malavon, I have just one word for you: Met.~ */ DO ~AddexperienceParty(35000)
SetGlobal("Golem_Commands","GLOBAL",2)
Enemy()
~ GOTO 9
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #10511 /* ~Malavon, I have two words for you: Kalam, Stam.~ */ DO ~AddexperienceParty(45000)
SetGlobal("Golem_Commands","GLOBAL",3)
Enemy()
~ GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 0.5 2.1 7.0
  SAY #10525 /* ~You're going to feel very bad in just a moment. But I... oh, I will feel oh so *good*. Ha ha ha! Suffer! Suffer!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.6 1.0
  SAY #10526 /* ~You're no fun at all. Oh, well. Matron Mother always said there'd be times like this. Ha ha ha! *Die!*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #10527 /* ~No, not really, but thanks for asking. Now, if you wouldn't mind, *die*!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1 2.0
  SAY #10528 /* ~You're already boring me with your "crazy" talk. I think that *I'll* be setting the standards for sanity around here, thank you.~ */
  IF ~~ THEN REPLY #10534 /* ~Do sane people cut the eyes out of dozens of gnomes?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #10529 /* ~They were *staring* at me, damn you! They were always watching, just as you are watching! My sisters were always watching, too. Only Gina still has her eyes, just so she can see Marketh leering over her.~ */
  IF ~~ THEN REPLY #10524 /* ~I'm calling your bluff. You're not going to kill those slaves.~ */ GOTO 3
  IF ~~ THEN REPLY #10530 /* ~Okay, fine. You've convinced me. You'll kill them. Crazy bastard. What do you want me to do?~ */ GOTO 1
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatLT(LastTalkedToBy,9,INT)
~ THEN REPLY #10509 /* ~Malavon, I have just one word for you: Stam.~ */ DO ~Enemy()
~ GOTO 8
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,8,INT)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN REPLY #10510 /* ~Malavon, I have just one word for you: Met.~ */ DO ~AddexperienceParty(35000)
SetGlobal("Golem_Commands","GLOBAL",2)
Enemy()
~ GOTO 9
  IF ~  Global("Golem_Commands","GLOBAL",1)
CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #10511 /* ~Malavon, I have two words for you: Kalam, Stam.~ */ DO ~AddexperienceParty(45000)
SetGlobal("Golem_Commands","GLOBAL",3)
Enemy()
~ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 0.1 1.3 2.2 7.2
  SAY #10531 /* ~Well, thanks a lot, friend. You just commanded my golems to attack. Thanks for saving me the effort! Ha ha ha! Idiot.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.2 1.4 2.3 7.3
  SAY #10532 /* ~Aaaagh! Damn you! How did you find the command word to temporarily shut down my golems? I'll have your eyes on a skewer for this! *Die!*~ */
  IF ~~ THEN DO ~AddexperienceParty(35000)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.3 1.5 2.4 7.4
  SAY #10533 /* ~What? No. *No!* Stay back, my pets, stay back! Aaaagh!~ */
  IF ~~ THEN DO ~AddexperienceParty(45000)
~ EXIT
END
