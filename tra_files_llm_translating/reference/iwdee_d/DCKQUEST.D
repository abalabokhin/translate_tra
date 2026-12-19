// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCKQUEST.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCKQUEST~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~  RandomNum(5,5)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #5721 /* ~When people die, they turn into skeletons. I'm going to turn into a skeleton.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~  RandomNum(5,1)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #5722 /* ~Don't let the monsters eat us!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~  RandomNum(5,2)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #5723 /* ~They think we're yummy.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 even though they appear after this state */
~  RandomNum(5,3)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #5724 /* ~I want to punch the monsters in the eye.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~  RandomNum(5,4)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #5725 /* ~I'm hungry! I'm thirsty!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("Liz_King_Quest","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #5726 /* ~I don't like this place.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #5727 /* ~Thank you for saving us from the icky lizards. I'm going to go home now. Bye bye!~ */
  IF ~~ THEN REPLY #5729 /* ~Farewell, kid.~ */ DO ~SetGlobal("CDMoveOut","AR4001",1)
AddXP2DA("Level_6_Hard")
DisplayStringNoNameDlg(Myself,6251)
SetGlobal("Liz_King_Quest","GLOBAL",1)
AddJournalEntry(19552,INFO)
~ EXIT
END
