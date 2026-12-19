// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BODFGT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BODFGT03~

IF ~NumTimesTalkedTo(0)
!Dead("Jaylos")
!StateCheck("Jaylos",STATE_SLEEPING)
!Dead("Caehan")
!StateCheck("Caehan",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #35029 /* ~What's going on here? I'm Gracen. Were all of you to meet me here?~ */
  IF ~~ THEN EXTERN ~JAYLOS~ 22
END

IF ~~ THEN BEGIN 1 // from:
  SAY #35041 /* ~Enough of this! The deal is off! I will kill all of you!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~NumTimesTalkedTo(0)
Dead("Jaylos")
Dead("Caehan")
~ THEN BEGIN 2 // from:
  SAY #35043 /* ~What is the meaning of this? I could hear this fight from the street outside! What is going on here?~ */
  IF ~~ THEN REPLY #35044 /* ~Nothing, Gratin, just... ah... some spies that had to be dealt with.~ */ GOTO 3
  IF ~~ THEN REPLY #35045 /* ~Nothing, Gravis, just some nasty spies that had to be dealt with.~ */ GOTO 3
  IF ~~ THEN REPLY #35046 /* ~Nothing, Gralen, just a little trouble with some spies before we could meet.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #35047 /* ~Nothing, Gracen, just some spies that had to be dealt with before we could meet.~ */ GOTO 6
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #35048 /* ~Nothing, Gracen, just some spies that had to be dealt with before we could meet.~ */ GOTO 4
  IF ~~ THEN REPLY #35049 /* ~Nothing, Gravy, just some spies that had to be dealt with before we could meet.~ */ GOTO 3
  IF ~~ THEN REPLY #35050 /* ~Nothing, Gracele, just some spies that had to be dealt with before we could meet.~ */ GOTO 3
  IF ~~ THEN REPLY #35051 /* ~Oh, to the Hells with it! I know you were meeting traitors here! Where are your masters?!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 2.5 2.6
  SAY #35052 /* ~No, I don't think you are what you say you are. Time to die, fools!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.4
  SAY #35053 /* ~No, no, I don't think I believe you. You don't lie very well. I'll kill you just to be on the safe side!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.7
  SAY #35054 /* ~You'll not find out from me! Fight, and I shall make sure you cannot report what you have seen!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #35055 /* ~I see. Well, a necessary commotion then, though we should not wait here long. Your new berth is beneath the Graveyard District, behind the blue stone doors.~ */
  IF ~~ THEN REPLY #35056 /* ~That's all we needed to know. Now you shall feel the wrath of the Shadow Thieves.~ */ DO ~SetGlobal("gracentold","GLOBAL",1)~ GOTO 7
  IF ~~ THEN REPLY #35057 /* ~Might I ask what our reward was to be again? I would like it clarified.~ */ DO ~SetGlobal("gracentold","GLOBAL",1)~ GOTO 8
  IF ~~ THEN REPLY #35058 /* ~Well, we shall be on our way then. Give our regards to Lassal.~ */ DO ~SetGlobal("gracentold","GLOBAL",1)~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #35059 /* ~You'll not live to tell what you have learned!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #35060 /* ~You have been well schooled in this already. You are not who you say you are! You will die here before you can tell what you have learned!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #35061 /* ~You have no cause to know that name! You are not who you say you are! I will kill you here before you can tell what you have learned!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96522)
AddJournalEntry(96522,QUEST_DONE)
AddJournalEntry(96528,QUEST)
ActionOverride("Jaylos",Enemy())
ActionOverride("Caehan",Enemy())
Enemy()
~ UNSOLVED_JOURNAL #47831 /* ~Aran's tasks to receive the Shadow Thieves' aid

The defectors from the Shadow Thieves have been killed, and the contact who had come to collect them attacked me. I discovered that the rival guild is based in the Graveyard District, but little else. Hopefully, this is all the information that Aran Linvail requires.~ */ EXIT
END
