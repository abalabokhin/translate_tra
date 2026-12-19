// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NADARI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NADARI~

IF ~Global("NADARIN","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15228 /* ~The night hides evils that you can barely imagine... Good thing I stand ready against any who would dare to strike against us!~ [ANOMEN21] */
  IF ~~ THEN EXIT
END

IF ~Global("NADARIN","GLOBAL",0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15229 /* ~Nanny~ */
  IF ~~ THEN DO ~SetGlobal("NADARIN","GLOBAL",1)
~ JOURNAL #15779 /* ~Anomen returns home after his sister's death

Lord Cor, Anomen's father, has demanded revenge on his daughter's supposed murderer, a merchant named Saerk. I would not help, so Anomen angrily sent me away. I doubt our relationship can be repaired.~ */ EXIT
END

IF ~Global("NADARIN","GLOBAL",1)
!Dead("BASILNAD")
~ THEN BEGIN 2 // from:
  SAY #15230 /* ~What is it now?~ [ANOMEN22] */
  IF ~~ THEN EXIT
END

IF ~Global("NADARIN","GLOBAL",1)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Dead("BASILNAD")
~ THEN BEGIN 3 // from:
  SAY #15231 /* ~I shall go forth at your command!~ [ANOMEN23] */
  IF ~~ THEN DO ~AddexperienceParty(1300)
GiveGoldForce(500)
GiveItem("BOOT02",LastTalkedToBy)
SetGlobal("NADARIN","GLOBAL",2)
~ EXIT
END

IF ~Global("NADARIN","GLOBAL",1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Dead("BASILNAD")
~ THEN BEGIN 4 // from:
  SAY #15232 /* ~Cowled Wizard~ */
  IF ~~ THEN DO ~AddexperienceParty(1300)
GiveGoldForce(1800)
SetGlobal("NADARIN","GLOBAL",2)~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #15233 /* ~Point the sword and I shall strike!~ [ANOMEN24] */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()~ THEN BEGIN 6 // from:
  SAY #15234 /* ~Cowled Wizard~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #18715 /* ~You seem to be trying to sound almost noble... are you not the terrible necromancer Lavok?~ */
  IF ~~ THEN EXIT
END
