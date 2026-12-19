// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VAELASA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VAELASA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 9 5 even though they appear after this state */
~CheckStatLT(LastTalkedToBy(Myself),14,CHR)
!Dead("Ulene")
!Dead("Cania")
!Dead("Elyme")~ THEN BEGIN 0 // from:
  SAY #2271 /* ~Outsiders? You are not one of my pretty men! Why are you here?~ */
  IF ~~ THEN REPLY #2817 /* ~I'm sorry to bother you. I will be leaving shortly.~ */ GOTO 2
  IF ~PartyHasItem("misc4n")~ THEN REPLY #37419 /* ~I apologize for bothering you. I have brought some acorns from your dryad sisters. They have been trapped by an evil mage for many years.~ */ GOTO 4
END

IF WEIGHT #3 /* Triggers after states #: 9 5 even though they appear after this state */
~CheckStatGT(LastTalkedToBy(Myself),13,CHR)
!Dead("Ulene")
!Dead("Cania")
!Dead("Elyme")~ THEN BEGIN 1 // from:
  SAY #2818 /* ~A pretty one? Have you come to join the merriment for all eternity?~ */
  IF ~~ THEN REPLY #2821 /* ~I'm sorry to bother you. I will be leaving shortly.~ */ GOTO 3
  IF ~PartyHasItem("misc4n")~ THEN REPLY #37430 /* ~I apologize for bothering you. I have brought some acorns from your dryad sisters. They have been trapped by an evil mage for many years.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #2842 /* ~Go then and leave the circle. You should never have come here without an invitation. Away with you, mortal!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,15)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #2843 /* ~Are you leaving so soon? I had hoped you would stay with us for a while. Ahhh, well... mortals must be as they are. So be it!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1
  SAY #37420 /* ~I've been waiting for you. Ulene, Cania, and Elyme must have their trees replanted so that they might be free. Give the acorns to me, <PRO_BROTHERSISTER>.~ */
  IF ~~ THEN DO ~AddExperienceParty(32500)
TakePartyItem("misc4n")
SetGlobal("SummonDryads","AR1200",1)~ EXIT
END

IF WEIGHT #0 ~Global("SummonDryads","AR1200",3)~ THEN BEGIN 5 // from:
  SAY #37424 /* ~Sisters! We've longed to see you again, loves!~ */
  IF ~~ THEN DO ~SetGlobal("SummonDryads","AR1200",4)~ EXTERN ~IDRYAD1~ 12
END

IF ~~ THEN BEGIN 6 // from:
  SAY #37426 /* ~Nay, little sister. You are not doomed. Come, Llylla! Plant our sister's seeds that they may again taste the wind.~ */
  IF ~~ THEN DO ~CreateCreature("LLylla",[3827.3178],0)
ActionOverride("llylla",MoveToObject("vaelasa"))~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #37427 /* ~Ulene, Cania, and Elyme. Follow Llylla and she shall bring you back to the safety of the forest. Go well, and know that I shall protect you forevermore.~ */
  IF ~~ THEN EXTERN ~IDRYAD1~ 13
END

IF ~~ THEN BEGIN 8 // from:
  SAY #37429 /* ~Thank you, <CHARNAME>. The forest welcomes you. There has been evil near here, and I pray for your safety as you travel. Goodbye!~ */
  IF ~~ THEN DO ~SetGlobal("frLeaveDryads","ar1200",1)
EraseJournalEntry(34092)
EraseJournalEntry(34093)
EscapeArea()~ SOLVED_JOURNAL #47779 /* ~Helping Irenicus's captive dryads

I have returned their acorns to the Fairy Queen, Vaelasa, and the dryads captive in Irenicus's dungeon have been freed. All have left to plant the acorns and allow their trees to grow once again, and Vaelasa herself expressed both her welcome and gratitude for my deed.~ */ EXIT
END

IF WEIGHT #1 ~OR(3)
Dead("Ulene")
Dead("Cania")
Dead("Elyme")~ THEN BEGIN 9 // from:
  SAY #61059 /* ~You! 'Twere it not enough that my sister dryads should suffer at the hands of the wizard who cages them... but you would end their lives as well!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #61060 /* ~I shall avenge them! For Cania, Elyme, and Ulene, you shall perish, <PRO_RACE>!~ */
  IF ~~ THEN DO ~SetGlobal("VaelasaHostile","GLOBAL",1)
Enemy()~ EXIT
END
