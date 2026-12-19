// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRROLF.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRROLF~

IF ~  Global("ohr_ambush","oh4200",0)
~ THEN BEGIN 0 // from:
  SAY #82129 /* ~Back away, stranger! Come no closer!~ */
  IF ~~ THEN REPLY #82130 /* ~Where would you have me go?~ */ GOTO 1
  IF ~~ THEN REPLY #82131 /* ~Were you raised in a cave? That's hardly the way to welcome a newcomer.~ */ GOTO 1
  IF ~~ THEN REPLY #82132 /* ~You would try to command me? I think not.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #82133 /* ~Turn back now. I'm warning you.~ */
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN REPLY #82134 /* ~As you wish.~ */ EXTERN ~RASAA25J~ 201
  IF ~  !IsValidForPartyDialogue("rasaad")
~ THEN REPLY #82134 /* ~As you wish.~ */ DO ~SetGlobal("ohr_ambush","oh4200",2)
StartCutSceneMode()
ClearAllActions()
CreateCreature("cutspy",[3090.1855],S)
MoveViewPoint([3090.1855],INSTANT)
AddJournalEntry(93954,INFO)
CreateCreature("ohrovidi",[3100.1630],S)
ActionOverride("ohrovidi",MoveToPoint([3090.1855]))
ActionOverride("ohrovidi",FaceObject("ohrrolf"))
ActionOverride("ohrovidi",StartDialogNoSet(Player1))
~ EXIT
  IF ~~ THEN REPLY #82135 /* ~Warning me of what?~ */ GOTO 2
  IF ~~ THEN REPLY #82136 /* ~You warn me? I think you misunderstand the nature of this relationship.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #82138 /* ~It's a trap!~ */
  IF ~~ THEN REPLY #82139 /* ~Good of whoever's behind it to alert newcomers of the fact.~ */ DO ~SetGlobal("ohr_ambush","oh4200",2)
StartCutSceneMode()
ClearAllActions()
CreateCreature("cutspy",[3090.1855],S)
MoveViewPoint([3090.1855],INSTANT)
AddJournalEntry(93954,INFO)
CreateCreature("ohrovidi",[3100.1630],S)
ActionOverride("ohrovidi",MoveToPoint([3090.1855]))
ActionOverride("ohrovidi",FaceObject("ohrrolf"))
ActionOverride("ohrovidi",StartDialogNoSet(Player1))
~ EXIT
  IF ~~ THEN REPLY #82140 /* ~Well, why didn't you say so sooner?~ */ DO ~SetGlobal("ohr_ambush","oh4200",2)
StartCutSceneMode()
ClearAllActions()
CreateCreature("cutspy",[3090.1855],S)
MoveViewPoint([3090.1855],INSTANT)
AddJournalEntry(93954,INFO)
CreateCreature("ohrovidi",[3100.1630],S)
ActionOverride("ohrovidi",MoveToPoint([3090.1855]))
ActionOverride("ohrovidi",FaceObject("ohrrolf"))
ActionOverride("ohrovidi",StartDialogNoSet(Player1))
~ EXIT
  IF ~~ THEN REPLY #82141 /* ~What sort of trap? Describe it, now.~ */ DO ~SetGlobal("ohr_ambush","oh4200",2)
StartCutSceneMode()
ClearAllActions()
CreateCreature("cutspy",[3090.1855],S)
MoveViewPoint([3090.1855],INSTANT)
AddJournalEntry(93954,INFO)
CreateCreature("ohrovidi",[3100.1630],S)
ActionOverride("ohrovidi",MoveToPoint([3090.1855]))
ActionOverride("ohrovidi",FaceObject("ohrrolf"))
ActionOverride("ohrovidi",StartDialogNoSet(Player1))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #82138 /* ~It's a trap!~ */
  IF ~~ THEN EXTERN ~OHROVIDI~ 0
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_ambush","oh4200",3)
RandomNum(10,1)
~ THEN BEGIN 4 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_ambush","oh4200",3)
RandomNum(10,2)
~ THEN BEGIN 5 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_ambush","oh4200",3)
RandomNum(10,3)
~ THEN BEGIN 6 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_ambush","oh4200",3)
RandomNum(10,4)
~ THEN BEGIN 7 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_ambush","oh4200",3)
RandomNum(10,5)
~ THEN BEGIN 8 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,6)
~ THEN BEGIN 9 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,7)
~ THEN BEGIN 10 // from:
  SAY #84594 /* ~Please, <PRO_SIRMAAM>. You've freed us; now do the same for our clansmen.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,8)
~ THEN BEGIN 11 // from:
  SAY #84595 /* ~What're you standin' round here for, then? Git to the mountain and finish the bloody job!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,9)
~ THEN BEGIN 12 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,10)
~ THEN BEGIN 13 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,6)
~ THEN BEGIN 14 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,7)
~ THEN BEGIN 15 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,8)
~ THEN BEGIN 16 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,9)
~ THEN BEGIN 17 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
Global("ohr_ambush","oh4200",3)
RandomNum(10,10)
~ THEN BEGIN 18 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,1)
~ THEN BEGIN 19 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,2)
~ THEN BEGIN 20 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,3)
~ THEN BEGIN 21 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,4)
~ THEN BEGIN 22 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,5)
~ THEN BEGIN 23 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
Global("ohr_ambush","oh4200",3)
RandomNum(6,6)
~ THEN BEGIN 24 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
