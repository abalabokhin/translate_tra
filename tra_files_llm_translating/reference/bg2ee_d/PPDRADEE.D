// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDRADEE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDRADEE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #44655 /* ~Bad dog! Bad dog! Werewolves all! Back! Back with you!~ [PPDRAD06] */
  IF ~!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("VALYGAR")~ THEN EXTERN ~PPIRENI1~ 25
  IF ~IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~MINSCJ~ 157
  IF ~!IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("CERND")~ THEN EXTERN ~CERNDJ~ 105
  IF ~IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")~ THEN EXTERN ~VALYGARJ~ 79
END

IF WEIGHT #0 ~NumTimesTalkedTo(0)~ THEN BEGIN 1 // from:
  SAY #44703 /* ~You! Do I know you? No, I don't know anyone! Back! Bad dog! Play dead!~ [PPDRAD02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44706 /* ~No more tests! No more questions! No more! Back! Bad dog!~ [PPDRAD07] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #46940 /* ~You've the rank smell of Golodon the Unmanned! ...Bastard!~ [PPDRAD08] */
  IF ~!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("VALYGAR")~ THEN EXIT
  IF ~IsValidForPartyDialogue("JAN")~ THEN EXTERN ~JANJ~ 157
  IF ~IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("JAN")~ THEN EXTERN ~ANOMENJ~ 266
  IF ~IsValidForPartyDialogue("VALYGAR")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~VALYGARJ~ 81
END

IF WEIGHT #1 ~NumTimesTalkedTo(1)~ THEN BEGIN 4 // from:
  SAY #55787 /* ~One has lots of time for reflection while waiting for the ENDLESS WAVES OF BAD DOGGIE WEREWOLF MONSTERS THAT CHEW YOUR TOES WHILE YOU SLEEP!~ [PPDRAD09] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #55797 /* ~Personally, I spend the time reconstituting culinary delights from my childhood. Would you like a recipe?~ [PPDRAD10] */
  IF ~RandomNumGT(10000,0)
RandomNumLT(10000,3600)~ THEN DO ~GiveItemCreate("SCRLAB",LastTalkedToBy,0,0,0)
~ GOTO 6
  IF ~RandomNumGT(10000,3599)
RandomNumLT(10000,7000)~ THEN DO ~GiveItemCreate("SCRLAC",LastTalkedToBy,0,0,0)
~ GOTO 7
  IF ~RandomNumGT(10000,6999)
RandomNumLT(10000,10000)~ THEN DO ~GiveItemCreate("SCRLAD",LastTalkedToBy,0,0,0)
~ GOTO 8
  IF ~RandomNumGT(10000,9999)~ THEN DO ~GiveItemCreate("SCRLAF",LastTalkedToBy,0,0,0)
~ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #55798 /* ~Something from mother.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #55799 /* ~Something from my mother's mother.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #55800 /* ~Aha! Something from my mother's mother's father! A real whiz around pots and pans. Wait, I said that wrong. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #55801 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3
  SAY #55805 /* ~The pride of the book, a recipe like no other. Guard it well. Huzzah!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 13 12 even though they appear after this state */
~True()
~ THEN BEGIN 11 // from:
  SAY #55808 /* ~What now? Move along—I've rather strained my voice.~ [PPDRAD11] */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~NumTimesTalkedTo(2)
~ THEN BEGIN 12 // from:
  SAY #57878 /* ~Escape! Escape I will! No kennel will hold what is not doggy!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
DialogueInterrupt(FALSE)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
SetGlobalTimer("Escape","LOCALS",3)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
Deactivate(Myself)
~ EXIT
END

IF WEIGHT #3 ~NumTimesTalkedTo(3)
~ THEN BEGIN 13 // from:
  SAY #57879 /* ~Freedom! Freed... Bloody hell!~ */
  IF ~~ THEN EXIT
END
