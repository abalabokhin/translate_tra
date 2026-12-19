// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOUT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOUT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
Gender(LastTalkedToBy,MALE)~ THEN BEGIN 0 // from:
  SAY #28487 /* ~ 'Ay! You there, me lord! Ye looks like th' sort can handle yer weapons, aye?~ [LOUT03] */
  IF ~~ THEN REPLY #28496 /* ~I can use my weapons just fine. Why do you ask?~ */ GOTO 1
  IF ~~ THEN REPLY #28497 /* ~What would a drunkard like yourself need with me?~ */ GOTO 1
  IF ~~ THEN REPLY #28498 /* ~Begone, I've no time to speak to you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 8.1 32.0 32.1
  SAY #28499 /* ~I be in some need of assistance, me <LADYLORD>. There be a fellow within Delosar's Inn there... Dennis. He owes me a good deal of coin, an' refuses to pay!~ */
  IF ~!IsValidForPartyDialog("Yoshimo")~ THEN GOTO 2
  IF ~IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 52
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28500 /* ~He promised to pay off me bar tab, he did, in exchange for some lessons on the gong. Well, I teached him, I did... an' now he refuses to pay me tab!~ */
  IF ~~ THEN REPLY #28503 /* ~Why don't you just handle this yourself? I am no debt collector.~ */ GOTO 4
  IF ~~ THEN REPLY #28504 /* ~Er... gong lessons? Are you serious?~ */ GOTO 5
  IF ~~ THEN REPLY #28505 /* ~And what would I get in return for doing this?~ */ GOTO 6
  IF ~~ THEN REPLY #28502 /* ~Forget it, I've no time to do this task.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.3 4.3 5.3 6.3 32.2
  SAY #28501 /* ~Tarnations! There be no justice in the world, methinks! All I wants is me money!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 5.0 6.0
  SAY #28506 /* ~Ehhh, well I be kicked out of Delosar's for not having my tab paid. Dennis be a big fellow... with big friends. I need some muscle behind me if I'm t' go within.~ */
  IF ~~ THEN REPLY #28507 /* ~You said you taught him gong lessons?~ */ GOTO 5
  IF ~~ THEN REPLY #28508 /* ~And what would I get in return for doing this?~ */ GOTO 6
  IF ~~ THEN REPLY #28509 /* ~Very well, I'll help you out.~ */ GOTO 7
  IF ~~ THEN REPLY #28510 /* ~I've no interest in getting into a fight... find someone else to help you out.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 2.1 4.0 6.1
  SAY #28511 /* ~The gong be a fine instrument... and it be used in many a rite here in the City o' Coin, me <LADYLORD>... we honors all the gods for business deals, we does. An' besides... it sounds pleasant.~ */
  IF ~~ THEN REPLY #28512 /* ~Why don't you just handle this yourself? I am no debt collector.~ */ GOTO 4
  IF ~~ THEN REPLY #28513 /* ~And what would I get in return for doing this?~ */ GOTO 6
  IF ~~ THEN REPLY #28514 /* ~Very well, I'll help you out.~ */ GOTO 7
  IF ~~ THEN REPLY #28515 /* ~Forget it, I've no time to do this task.~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 2.2 4.1 5.1
  SAY #28516 /* ~I be a poor, poor man, me <PRO_LADYLORD>... I have almost nothing to offer ye. I beg ye to help a destitute teacher find some justice!~ */
  IF ~~ THEN REPLY #28517 /* ~Why don't you just handle this yourself? I am no debt collector.~ */ GOTO 4
  IF ~~ THEN REPLY #28518 /* ~You said you taught him gong lessons?~ */ GOTO 5
  IF ~~ THEN REPLY #28519 /* ~Very well, I'll help you out.~ */ GOTO 7
  IF ~~ THEN REPLY #28520 /* ~I don't work for free. Forget it.~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 4.2 5.2 6.2 8.0
  SAY #28521 /* ~Aaaah, ye're a fine and noble <PRO_GIRLBOY>, ye are. Come... follow me inside o' Delosar's, and let's have a little talk wi' Dennis, aye? I do believe he is on the second floor.~ */
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("VittorioJob","GLOBAL",1)
MoveToPoint([2036.3071])
OpenDoor("Door0514b")
EscapeAreaMove("AR0514",442,410,W)
~ UNSOLVED_JOURNAL #34290 /* ~Help Vittorio collect his debt

I've agreed to help a poor fellow named Vittorio collect a debt owed to him by a fellow named Dennis. I am to go to the second floor of Delosar's Inn and confront the man with Vittorio.~ */ EXIT
  IF ~IsValidForPartyDialog("Edwin")~ THEN DO ~SetGlobal("VittorioJob","GLOBAL",1)
MoveToPoint([2036.3071])
OpenDoor("Door0514b")
EscapeAreaMove("AR0514",442,410,W)
~ UNSOLVED_JOURNAL #34290 /* ~Help Vittorio collect his debt

I've agreed to help a poor fellow named Vittorio collect a debt owed to him by a fellow named Dennis. I am to go to the second floor of Delosar's Inn and confront the man with Vittorio.~ */ EXTERN ~EDWINJ~ 56
  IF ~!IsValidForPartyDialog("Edwin")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("VittorioJob","GLOBAL",1)
MoveToPoint([2036.3071])
OpenDoor("Door0514b")
EscapeAreaMove("AR0514",442,410,W)
~ UNSOLVED_JOURNAL #34290 /* ~Help Vittorio collect his debt

I've agreed to help a poor fellow named Vittorio collect a debt owed to him by a fellow named Dennis. I am to go to the second floor of Delosar's Inn and confront the man with Vittorio.~ */ EXTERN ~ANOMENJ~ 196
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("VittorioJob","GLOBAL",1)
MoveToPoint([2036.3071])
OpenDoor("Door0514b")
EscapeAreaMove("AR0514",442,410,W)
~ UNSOLVED_JOURNAL #34290 /* ~Help Vittorio collect his debt

I've agreed to help a poor fellow named Vittorio collect a debt owed to him by a fellow named Dennis. I am to go to the second floor of Delosar's Inn and confront the man with Vittorio.~ */ EXTERN ~KELDORJ~ 123
END

IF WEIGHT #2 /* Triggers after states #: 32 even though they appear after this state */
~Global("VittorioJob","GLOBAL",0)
!Dead("Dennis")
!StateCheck("Dennis",STATE_SLEEPING)~ THEN BEGIN 8 // from:
  SAY #28522 /* ~Eh? I see it be ye again, me <PRO_LADYLORD>. Might ye have changed yer mind regarding helpin' a poor old man out, aye?~ */
  IF ~~ THEN REPLY #28523 /* ~Certainly... let's go and talk to this Dennis fellow now.~ */ GOTO 7
  IF ~~ THEN REPLY #28524 /* ~What is the problem, again?~ */ GOTO 1
  IF ~~ THEN REPLY #28525 /* ~No, I haven't.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #28526 /* ~It be an injust world, dagnabbit! *grumble grumble*~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 32 even though they appear after this state */
~Global("VittorioJob","GLOBAL",1)
!Global("DennisJob","GLOBAL",1)
See("Dennis")
!Dead("Dennis")
~ THEN BEGIN 10 // from:
  SAY #28543 /* ~Oy, Dennis, ye mealy-faced sack o' suet! Ye owes me th' coin for me bar tab! Pay up or ye'll surely face the consequences! ~ [LOUT02] */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #28545 /* ~Ye had yer lessons on the gong, Dennis! Pay up now, or ye're in deep trouble!~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #28547 /* ~...oh, er... now, I had actually gone an' forgotten about that...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #28548 /* ~...I'll just be on me way, then...~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 9
END

IF ~~ THEN BEGIN 14 // from:
  SAY #28550 /* ~Um... me <PRO_LADYLORD>? Some... assistance?~ */
  IF ~~ THEN REPLY #28551 /* ~Did you actually take this man's gong?~ */ GOTO 15
  IF ~~ THEN REPLY #28552 /* ~Is there no way this can be worked out, Dennis?~ */ EXTERN ~LOUTCAPT~ 12
  IF ~~ THEN REPLY #28553 /* ~You'll not restrain this man, Dennis... not while I'm here.~ */ EXTERN ~LOUTCAPT~ 14
  IF ~~ THEN REPLY #28554 /* ~Sorry, Vittorio... you're on your own.~ */ EXTERN ~LOUTCAPT~ 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #28555 /* ~Well... I, uh...~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 10
END

IF ~~ THEN BEGIN 16 // from:
  SAY #28562 /* ~...well, I, um... I may be able to help with that...?~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 13
END

IF ~~ THEN BEGIN 17 // from: 18.0
  SAY #28564 /* ~...my <PRO_LADYLORD>? Would it be too much to ask for you to... um... find this gong for... this gentleman?~ */
  IF ~~ THEN REPLY #28565 /* ~Why don't you get it yourself?~ */ EXTERN ~LOUTCAPT~ 17
  IF ~~ THEN REPLY #28567 /* ~I suppose I could. Where is it, Vittorio?~ */ GOTO 19
  IF ~~ THEN REPLY #28568 /* ~Forget it. Solve your own problems.~ */ EXTERN ~LOUTCAPT~ 18
END

IF ~~ THEN BEGIN 18 // from:
  SAY #28575 /* ~*gulp*... I—I see...~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #28566 /* ~I... I sold it, I did. To a fence by the name o' Roger... He has 'is hideout in the sewers. I... don't know where, exactly... but it were sold not long ago. He could still have it, he could!~ */
  IF ~~ THEN REPLY #28578 /* ~Fine. I'll go see if I can't find this gong of yours.~ */ GOTO 20
  IF ~~ THEN REPLY #28581 /* ~Forget it. I'm not running all over Athkatla for this.~ */ EXTERN ~LOUTCAPT~ 18
END

IF ~~ THEN BEGIN 20 // from: 19.0 21.0
  SAY #28587 /* ~B-bless you, my <PRO_LADYLORD>!~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 20
END

IF ~~ THEN BEGIN 21 // from:
  SAY #28590 /* ~...p-please, me <PRO_LADYLORD>! I beg of you! Have mercy!~ */
  IF ~~ THEN REPLY #28591 /* ~All right. Fine. I'll see if I can locate this gong... if I have the time.~ */ GOTO 20
  IF ~~ THEN REPLY #28608 /* ~I have no intention of tracking down this gong. But I refuse to allow you to lay a hand on this man, Dennis!~ */ EXTERN ~LOUTCAPT~ 16
  IF ~~ THEN REPLY #28592 /* ~Sorry. You got into this yourself, Vittorio.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.2 26.0
  SAY #28593 /* ~...NO! PLEAAASSE!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("AttackVittorio","AR0514",1)
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("AttackVittorio","AR0514",1)~ EXTERN ~KELDORJ~ 126
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("AttackVittorio","AR0514",1)~ EXTERN ~MINSCJ~ 108
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("AttackVittorio","AR0514",1)~ EXTERN ~VALYGARJ~ 55
END

IF WEIGHT #4 /* Triggers after states #: 32 even though they appear after this state */
~Dead("Dennis")
Global("VittorioJob","GLOBAL",1)
CombatCounter(0)
~ THEN BEGIN 23 // from:
  SAY #28594 /* ~I... er... I thank ye, me <PRO_LADYLORD>! I be most grateful! Er... I think I should be going now...~ */
  IF ~~ THEN DO ~EraseJournalEntry(34290)
EraseJournalEntry(34291)
EraseJournalEntry(34294)
EraseJournalEntry(34295)
EraseJournalEntry(34296)
EraseJournalEntry(34299)
EraseJournalEntry(34300)
EscapeArea()
~ SOLVED_JOURNAL #47704 /* ~Help Vittorio collect his debt

A drunken man by the name of Vittorio had asked me to assist him in recovering a debt from a Captain Dennis... who, it appears, was owed much by Vittorio himself. Regardless, Captain Dennis and his men ended up dead in the inn for all their bluster, and the drunken lout beat a hasty retreat.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 32 even though they appear after this state */
~Dead("Dennis")
Global("VittorioJob","GLOBAL",0)
CombatCounter(0)
~ THEN BEGIN 24 // from:
  SAY #28596 /* ~A fine good business to ye, me <PRO_LADYLORD>. I just wanted to thank ye fer handlin' that Dennis fella in th' pub... a fine bit o' justice, that were.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 32 even though they appear after this state */
~Global("DennisJob","GLOBAL",1)
!PartyHasItem("MISC6B")
!Dead("Dennis")
!StateCheck("Dennis",STATE_SLEEPING)~ THEN BEGIN 25 // from:
  SAY #28597 /* ~...er, I do so hope ye finds the gong soon, me <PRO_LADYLORD>...~ */
  IF ~~ THEN REPLY #28598 /* ~Sorry, this is getting too complicated. I refuse to look for this thing any further.~ */ EXTERN ~LOUTCAPT~ 23
  IF ~~ THEN REPLY #28599 /* ~Where did you say this gong was, Vittorio?~ */ GOTO 27
  IF ~~ THEN REPLY #28600 /* ~All right, I'll keep on looking for it.~ */ GOTO 28
END

IF ~~ THEN BEGIN 26 // from:
  SAY #28602 /* ~Nooo, pleeease! Me <PRO_LADYLORD>! I beg of you! Aid a poor man! Pleeease keep on looking!~ */
  IF ~~ THEN REPLY #28603 /* ~Sorry. Not interested.~ */ GOTO 22
  IF ~~ THEN REPLY #28604 /* ~I have no intention of continuing the search... but nor will I allow you to touch this man, Dennis!~ */ EXTERN ~LOUTCAPT~ 16
  IF ~~ THEN REPLY #28605 /* ~All right, I'll keep on trying.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #28606 /* ~I sold it to a fence by the name of Roger not too long ago, I do think. He... lives in the sewers below th' city, although I knows not exactly where. He... he should still have it...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.2 26.2
  SAY #28607 /* ~...my thanks, me <PRO_LADYLORD>... ye're a kind one...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #28617 /* ~...there is... there is just th' wee little matter of me bar tab...?~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 28
END

IF ~~ THEN BEGIN 30 // from:
  SAY #28619 /* ~Y-yes, yes, of course. And thank ye, me <PRO_LADYLORD>... I am most appreciative! You are so kind!~ */
  IF ~~ THEN DO ~ActionOverride("Dennis",Shout(81))
ActionOverride("Dennis",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 32 even though they appear after this state */
~Global("DennisJob","GLOBAL",1)
PartyHasItem("MISC6B")
!Dead("Dennis")
!StateCheck("Dennis",STATE_SLEEPING)~ THEN BEGIN 31 // from:
  SAY #28620 /* ~Ye has the gong! Oh, thank ye, thank ye truly! Er... Dennis... the good <PRO_LADYLORD> has the gong...?~ */
  IF ~~ THEN EXTERN ~LOUTCAPT~ 26
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 32 // from:
  SAY #61257 /* ~ 'Ay! You there, m'lady! Ye looks like th' sort can handle yer weapons, eh?~ [LOUT01] */
  IF ~~ THEN REPLY #61258 /* ~I can use my weapons just fine. Why do you ask?~ */ GOTO 1
  IF ~~ THEN REPLY #61259 /* ~What would a drunkard like yourself need with me?~ */ GOTO 1
  IF ~~ THEN REPLY #61260 /* ~Begone, I've no time to speak to you.~ */ GOTO 3
END
