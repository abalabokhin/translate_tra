// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPNALJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPNALJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #44634 /* ~I used to have pretties piled high to the sky... don't remember where they are though... Mm, pretties...~ [PPNALJ06] */
  IF ~!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~PPIRENI1~ 18
  IF ~IsValidForPartyDialogue("VICONIA")~ THEN EXTERN ~VICONIJ~ 123
  IF ~!IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~EDWINJ~ 99
  IF ~IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~MINSCJ~ 156
END

IF WEIGHT #0 ~NumTimesTalkedTo(0)~ THEN BEGIN 1 // from:
  SAY #44677 /* ~Hello... have ya come to play? I like to imagine stories of far away. Farther than you can see... or should.~ [PPNALJ02] */
  IF ~~ THEN REPLY #44678 /* ~How do you come to be here?~ */ GOTO 2
  IF ~~ THEN REPLY #44679 /* ~Do they treat you well here?~ */ GOTO 4
  IF ~~ THEN REPLY #44680 /* ~Do you know a way out of here?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44681 /* ~How do we come to be anywhere? I asked that once. Looked all the way beyond the stars... pretty stars. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0 5.0
  SAY #44683 /* ~Shouldn't look so far... it looks back... but now I don't care. I collect my pretties. Shiny things... pretty...~ */
  IF ~!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXIT
  IF ~IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 123
  IF ~IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~MAZZYJ~ 171
  IF ~IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("MAZZY")~ THEN EXTERN ~ANOMENJ~ 264
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #44686 /* ~They take my pretties... and the exams hurt. Questions about the far away... I don't want to go back far away. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #44688 /* ~I know the way out of this place... this realm... this plane... don't go back that far... not good...~ */
  IF ~~ THEN GOTO 3
END

IF WEIGHT #6 /* Triggers after states #: 12 11 10 9 8 even though they appear after this state */
~True()
~ THEN BEGIN 6 // from:
  SAY #53819 /* ~I used to have me pretties. Some are hidden... where only I can see. You want to see?~ [PPNALJ07] */
  IF ~RandomNumGT(100,0)
RandomNumLT(100,36)
GlobalLT("Pretties","GLOBAL",5)~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
IncrementGlobal("Pretties","GLOBAL",1)
SetGlobal("CreatePretties","GLOBAL",1)
SetGlobal("GiveItem","LOCALS",1)
CreateVisualEffectObject("SPCRTWPN",Myself)
Wait(3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
StartDialogueNoSet([PC])
~ EXIT
  IF ~RandomNumGT(100,35)
RandomNumLT(100,56)
GlobalLT("Pretties","GLOBAL",5)~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
IncrementGlobal("Pretties","GLOBAL",1)
SetGlobal("CreatePretties","GLOBAL",2)
SetGlobal("GiveItem","LOCALS",1)
CreateVisualEffectObject("SPCRTWPN",Myself)
Wait(3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
StartDialogueNoSet([PC])
~ EXIT
  IF ~RandomNumGT(100,55)
RandomNumLT(100,76)
GlobalLT("Pretties","GLOBAL",5)~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
IncrementGlobal("Pretties","GLOBAL",1)
SetGlobal("CreatePretties","GLOBAL",3)
SetGlobal("GiveItem","LOCALS",1)
CreateVisualEffectObject("SPCRTWPN",Myself)
Wait(3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
StartDialogueNoSet([PC])
~ EXIT
  IF ~RandomNumGT(100,75)
RandomNumLT(100,96)
GlobalLT("Pretties","GLOBAL",5)~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
IncrementGlobal("Pretties","GLOBAL",1)
SetGlobal("CreatePretties","GLOBAL",4)
SetGlobal("GiveItem","LOCALS",1)
CreateVisualEffectObject("SPCRTWPN",Myself)
Wait(3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
StartDialogueNoSet([PC])
~ EXIT
  IF ~RandomNumGT(100,95)
GlobalLT("Pretties","GLOBAL",5)~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
IncrementGlobal("Pretties","GLOBAL",1)
SetGlobal("CreatePretties","GLOBAL",5)
SetGlobal("GiveItem","LOCALS",1)
CreateVisualEffectObject("SPCRTWPN",Myself)
Wait(3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
StartDialogueNoSet([PC])
~ EXIT
  IF ~GlobalGT("Pretties","GLOBAL",4)~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.5
  SAY #53820 /* ~Oh, no more today. Maybe tomorrow. Pretties from the far away.~ [PPNALJ08] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("CreatePretties","GLOBAL",1)
Global("GiveItem","LOCALS",1)
~ THEN BEGIN 8 // from:
  SAY #57873 /* ~Many, many pretties... piled high beyond the sky. *sigh* ~ [PPNALJ09] */
  IF ~~ THEN DO ~GiveItemCreate("Amul13",LastTalkedToBy,0,0,0)
SetGlobal("GiveItem","LOCALS",0)
~ EXIT
END

IF WEIGHT #2 ~Global("CreatePretties","GLOBAL",2)
Global("GiveItem","LOCALS",1)
~ THEN BEGIN 9 // from:
  SAY #57874 /* ~Many, many pretties... piled high beyond the sky. *sigh* ~ [PPNALJ09] */
  IF ~~ THEN DO ~GiveItemCreate("Misc17",LastTalkedToBy,0,0,0)
SetGlobal("GiveItem","LOCALS",0)
~ EXIT
END

IF WEIGHT #3 ~Global("CreatePretties","GLOBAL",3)
Global("GiveItem","LOCALS",1)
~ THEN BEGIN 10 // from:
  SAY #57875 /* ~Many, many pretties... piled high beyond the sky. *sigh* ~ [PPNALJ09] */
  IF ~~ THEN DO ~GiveItemCreate("Misc30",LastTalkedToBy,0,0,0)
SetGlobal("GiveItem","LOCALS",0)
~ EXIT
END

IF WEIGHT #4 ~Global("CreatePretties","GLOBAL",4)
Global("GiveItem","LOCALS",1)
~ THEN BEGIN 11 // from:
  SAY #57876 /* ~Many, many pretties... piled high beyond the sky. *sigh* ~ [PPNALJ09] */
  IF ~~ THEN DO ~GiveItemCreate("Misc38",LastTalkedToBy,0,0,0)
SetGlobal("GiveItem","LOCALS",0)
~ EXIT
END

IF WEIGHT #5 ~Global("CreatePretties","GLOBAL",5)
Global("GiveItem","LOCALS",1)
~ THEN BEGIN 12 // from:
  SAY #57877 /* ~Many, many pretties... piled high beyond the sky. *sigh* ~ [PPNALJ09] */
  IF ~~ THEN DO ~GiveItemCreate("Misc45",LastTalkedToBy,0,0,0)
SetGlobal("GiveItem","LOCALS",0)
~ EXIT
END
