// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBFATH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBFATH~

IF ~~ THEN BEGIN 0 // from:
  SAY #74776 /* ~Who are you? Who interrupts my daughter's wedding?~ [OH74776] */
  IF ~~ THEN REPLY #74777 /* ~Tell him who we are, Colin! Tell him we're lovers!~ */ EXTERN ~OHDCOLIN~ 2
  IF ~~ THEN REPLY #74778 /* ~My name is <CHARNAME>, but Bollard Firejaw can call me Death.~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
~ EXIT
  IF ~~ THEN REPLY #74779 /* ~I'm <CHARNAME>, but my friend Dorn here is the one you should really be concerned with.~ */ EXTERN ~DORNJ~ 302
END

IF ~~ THEN BEGIN 1 // from:
  SAY #74751 /* ~And Colin, wretched piece of filth.~ [OH74751] */
  IF ~~ THEN EXTERN ~OHDFIREJ~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #74753 /* ~...this wretched piece of filth, you mean...~ [OH74753] */
  IF ~~ THEN EXTERN ~OHDFIREJ~ 15
END

IF ~~ THEN BEGIN 3 // from:
  SAY #74756 /* ~Oh, you'll go through with it, my dear. I'll not have you shame our family with an illegitimate child.~ [OH74756] */
  IF ~~ THEN EXTERN ~OHDBRIDE~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #74761 /* ~Damn it, Colin! With Tyr as my witness, I swear if you don't shut your mouth, I'll wring your bloody neck!~ [OH74761] */
  IF ~~ THEN EXTERN ~OHDCOLIN~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #74773 /* ~I knew it! Bad enough you steal my daughter's honor, but to see her special day spoiled by so dire a revelation? No church can heal the wounds you've inflicted, Colin Forthwith! Only your blood can satisfy my honor!~ [OH74773] */
  IF ~~ THEN EXTERN ~OHDCOLIN~ 1
END
