// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGOBLINC.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGOBLINC~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #984 /* ~What am I doing here? Rrrrr...~ */
  IF ~~ THEN REPLY #986 /* ~Uh, you can speak Common?~ */ GOTO 1
  IF ~~ THEN REPLY #987 /* ~Well, it looks like you're looting and pillaging this mill.~ */ DO ~AddJournalEntry(5056,INFO)
~ GOTO 2
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ DO ~AddJournalEntry(992,INFO)
~ GOTO 3
  IF ~~ THEN REPLY #989 /* ~Sorry, but I can't talk right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #990 /* ~Of course. Not all goblins are idiots... just most of us. Rrrrrraaaaa! What is the buzzing in my head?~ */
  IF ~~ THEN REPLY #991 /* ~What's wrong with you?~ */ DO ~AddJournalEntry(5061,INFO)
~ GOTO 4
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #993 /* ~It's your conscience telling you that attacking villages for profit is morally poisonous.~ */ DO ~AddJournalEntry(4360,INFO)
~ GOTO 5
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #994 /* ~Hmmm... buzzing? That could be mind-affecting magic.~ */ DO ~AddJournalEntry(5065,INFO)
~ GOTO 6
  IF ~~ THEN REPLY #995 /* ~Well, I have to be going. Good luck with your head problems. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #997 /* ~I'm not pillaging the mill. Some of my men are, but what do you expect? We have no food, and we don't understand why we were called here.~ */
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #998 /* ~The gods have callings for us all. Even goblins... I guess.~ */ GOTO 7
  IF ~~ THEN REPLY #999 /* ~"Called here"? What do you mean?~ */ GOTO 7
  IF ~~ THEN REPLY #1000 /* ~I have to go now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1001 /* ~I mean, "what am I doing here"? Rrrrr... I don't understand why we were called here.~ */
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #1002 /* ~The gods have callings for us all. Even goblins... I guess.~ */ GOTO 7
  IF ~~ THEN REPLY #1003 /* ~"Called here"? What do you mean?~ */ GOTO 7
  IF ~~ THEN REPLY #1004 /* ~I must leave you now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #1005 /* ~I... I don't know. Something's in my head. It's whispering things to me. My mind can't understand it, but something inside me... something inside me does. I have to answer it. Rrrr...~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1006 /* ~I hear it as well. I feel it... but I am not compelled as you seem to be.~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #1007 /* ~It seems to me that you might be under the influence of mind-controlling magic.~ */ GOTO 6
  IF ~~ THEN REPLY #1008 /* ~That's unfortunate. I have to be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #1009 /* ~Bah! Don't try to make me feel guilty for what we've done. We didn't ask to be called here. We need food and supplies.~ */
  IF ~~ THEN REPLY #1010 /* ~"Called here"? What do you mean?~ */ GOTO 7
  IF ~~ THEN REPLY #1011 /* ~Even so, that's no reason to kill innocent people and loot their bodies. Why can't you trust in the charity and goodwill of this village?~ */ GOTO 9
  IF ~~ THEN REPLY #1012 /* ~That is no excuse. For your crimes against the people of this village, I must exact divine retribution. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #1013 /* ~I must go now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2 4.1
  SAY #1015 /* ~I don't know what's causing it, but it's driving me mad. It feels like my head is tearing itself apart. It wasn't so bad when I could follow the pull, but now I'm trapped in this damned pass. RrrrrrAAAAAGH! The pain!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0 2.1 3.0 3.1 5.0
  SAY #1016 /* ~It's like a gnawing in my stomach when I'm hungry. I must have eaten everything in this damned pass, and it won't let me be. Why can't I make it stop? RrrrrrrAAAAGH! Maglubiyet, make it end!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0
  SAY #1017 /* ~Feel truly blessed, my soul-kin. If you could feel the torment that I... rrrrrAAAAAGH! Let go of my mind!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #1018 /* ~You're one of those stinking holy warriors, aren't you? Don't lecture me, paladin. I'll leave soon enough. Standing near you makes the pain in my head... rrrrrraaagh... it makes it that much worse.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #1019 /* ~Leave me alone! Alone! Rrrrrrragh! The pain!~ */
  IF ~~ THEN EXIT
END
