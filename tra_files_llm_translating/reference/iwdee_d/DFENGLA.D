// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DFENGLA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFENGLA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 10 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
!Global("Fengla_Reward","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #8102 /* ~The deep gnome girl stares at you blankly. She looks unhappy. She is carrying a small bag full of apples and two bottles of wine. She wears a large key around her neck.~ */
  IF ~~ THEN REPLY #8103 /* ~Hello, little girl. How are you? What's your name?~ */ DO ~SetGlobal("Fengla_Talked","GLOBAL",1)
~ GOTO 2
END

IF WEIGHT #4 /* Triggers after states #: 8 10 9 even though they appear after this state */
~  NumTimesTalkedToGT(0)
!Global("Fengla_Reward","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #8104 /* ~You see Fengla. As you approach, she stops and stares at you, her face placid and dour.~ */
  IF ~  Global("Watchtower_Key","GLOBAL",0)
~ THEN REPLY #8105 /* ~Hey honey, could I borrow the key to the watchtower for a little while?~ */ GOTO 7
  IF ~~ THEN REPLY #8106 /* ~Hello again, Fengla. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8107 /* ~She points to her right forearm. Branded into her skin is the name "FENGLA."~ */
  IF ~~ THEN REPLY #8108 /* ~What's wrong? Can't you speak?~ */ DO ~AddJournalEntry(34277,QUEST)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #8109 /* ~Fengla opens her mouth. She has no tongue. It appears to have been cut out.~ */
  IF ~~ THEN REPLY #8114 /* ~Who did that to you?~ */ DO ~AddJournalEntry(23341,QUEST)
~ GOTO 4
  IF ~~ THEN REPLY #8115 /* ~Ouch.~ */ GOTO 5
  IF ~~ THEN REPLY #8116 /* ~Now that's a fine cut—I imagine the heat of the blade kept the wound from becoming too messy.~ */ DO ~SetGlobal("Fengla_Jerk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8117 /* ~She points to the upper reaches of the palace in the northeastern portion of the cavern. She then points to the brand of a pickaxe on her wrist.~ */
  IF ~~ THEN REPLY #8118 /* ~Where are you taking that food?~ */ JOURNAL #34092 /* ~Fengla told us that she takes food to a watchtower in the southeastern area of Durdel Anatha. The watchtower appears to be heavily fortified and is surrounded by cattle pens filled with deep gnome slaves.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #8119 /* ~She nods.~ */
  IF ~~ THEN REPLY #8120 /* ~Where are you taking that food?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #8122 /* ~Fengla points to a tower in the southeast portion of the cavern. It is surrounded by a moat of lava which is, in turn, surrounded by Underdark cattle pens filled with deep gnome slaves.~ */
  IF ~  Global("Watchtower_Key","GLOBAL",0)
~ THEN REPLY #8123 /* ~Hey, honey, could I borrow the key to the watchtower for a little while?~ */ GOTO 7
  IF ~~ THEN REPLY #8124 /* ~Hmm. Thanks, Fengla. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0 6.0
  SAY #8125 /* ~Fengla smiles and holds out the key.~ */
  IF ~~ THEN REPLY #8126 /* ~Thanks, Fengla.~ */ DO ~GiveItem("KeyWatc",LastTalkedToBy)
SetGlobal("Watchtower_Key","GLOBAL",1)
AddJournalEntry(34422,QUEST)
~ EXIT
  IF ~~ THEN REPLY #8127 /* ~Eh... no thanks, Fengla. On second thought, I guess I don't need the key right now. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 10 9 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Fengla_Jerk","GLOBAL",1)
!Global("Fengla_Reward","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #8128 /* ~When Fengla sees you, she snarls, then reaches into her bag and hurls an apple at you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("SPRITE_IS_DEADKelly","GLOBAL",1)
GlobalGT("SPRITE_IS_DEAD8002_Archers","GLOBAL",4)
!Global("Fengla_Talked","GLOBAL",1)
!Global("Fengla_Reward","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #10500 /* ~A small, silent gnome girl wanders up to you and shakes your hand vigorously. She smiles up at you for a second and then departs.~ */
  IF ~~ THEN REPLY #10501 /* ~Farewell... little girl.~ */ DO ~SetGlobal("Fengla_Reward","GLOBAL",1)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10502)
EscapeArea()
AddJournalEntry(34276,QUEST_DONE)
EraseJournalEntry(34277)
EraseJournalEntry(23341)
EraseJournalEntry(34422)
~ EXIT
END

IF WEIGHT #1 ~  Global("SPRITE_IS_DEADKelly","GLOBAL",1)
GlobalGT("SPRITE_IS_DEAD8002_Archers","GLOBAL",4)
Global("Fengla_Talked","GLOBAL",1)
!Global("Fengla_Reward","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #10503 /* ~Fengla wanders up to you and shakes your hand vigorously. She smiles up at you for a second, then departs.~ */
  IF ~~ THEN REPLY #10501 /* ~Farewell... little girl.~ */ DO ~SetGlobal("Fengla_Reward","GLOBAL",1)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10502)
EscapeArea()
AddJournalEntry(34242,QUEST_DONE)
EraseJournalEntry(34277)
EraseJournalEntry(23341)
EraseJournalEntry(34422)
~ EXIT
END
