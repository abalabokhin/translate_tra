// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KFTOWN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KFTOWN02~

IF ~  Dead("KalahIllusion")
~ THEN BEGIN 0 // from:
  SAY #25824 /* ~Legs and hands—I have hands again! I am free of this horrible place! Thank you so much! I must... Giran! I hope my son hasn't gone far. Momma's on her way!~ */
  IF ~~ THEN DO ~EraseJournalEntry(34112)
EraseJournalEntry(34113)
SetGlobal("RescuedMother","GLOBAL",1)
AddexperienceParty(500)
EscapeAreaObject("tran0700")
~ SOLVED_JOURNAL #47531 /* ~Find the boy's mother inside the circus tent

The mother who was trapped inside the circus tent has been returned to her normal form now that Kalah is dead. She left immediately to reunite with her son.~ */ EXIT
END
