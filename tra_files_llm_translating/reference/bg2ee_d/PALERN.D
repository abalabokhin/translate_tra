// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PALERN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PALERN~

IF ~NumDeadGT("Flyfgt",6)
~ THEN BEGIN 0 // from:
  SAY #35133 /* ~You... you saved me? W-why? You're not debt collectors, are you? I swear, I had the gold and I meant to get it to you, but...~ */
  IF ~~ THEN REPLY #35136 /* ~Just run. NOW!~ */ GOTO 2
  IF ~~ THEN REPLY #35137 /* ~Get going, you're free now. ~ */ GOTO 1
  IF ~~ THEN REPLY #35138 /* ~I don't know you at all, and you don't know me. Let's keep it that way.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #35140 /* ~Thank you, thank you, thank you! Free! Hurray!~ */
  IF ~~ THEN DO ~EraseJournalEntry(96391)
AddJournalEntry(96391,QUEST_DONE)
AddJournalEntry(96390,QUEST)
SetGlobal("RescuedPalern","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #11854 /* ~Perform Bodhi's tasks to receive her aid

Palern Flynn has been set free, unharmed, his captors dead. Now it is time to return to Bodhi and tell her that the deed is done.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #35142 /* ~Right. Well then. Thank you, whatever your reasons.~ */
  IF ~~ THEN DO ~EraseJournalEntry(96391)
AddJournalEntry(96391,QUEST_DONE)
AddJournalEntry(96390,QUEST)
SetGlobal("RescuedPalern","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #11854 /* ~Perform Bodhi's tasks to receive her aid

Palern Flynn has been set free, unharmed, his captors dead. Now it is time to return to Bodhi and tell her that the deed is done.~ */ EXIT
END
