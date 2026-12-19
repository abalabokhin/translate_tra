// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHGIBB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHGIBB01~

IF ~~ THEN BEGIN 0 // from:
  SAY #33529 /* ~Hee hee hehehehehe hehehe HEEHEE!~ */
  IF ~~ THEN DO ~EraseJournalEntry(2319)
EraseJournalEntry(2320)
EraseJournalEntry(2321)
EraseJournalEntry(15743)
ActionOverride("uhkid01",EscapeArea())
ActionOverride("uhkid02",EscapeArea())
ActionOverride("uhkid03",EscapeArea())~ SOLVED_JOURNAL #6609 /* ~Idle hands in Imnesvale

Did I ask how much trouble they could get into? I just ran into the three kids from Imnesvale that I bought the ale and the swords for, and they were being chased across the forest by a gibberling which they drunkenly mistook for a dragon. Ah, youth...~ */ EXIT
END
