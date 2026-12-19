// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AKAE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AKAE~

IF ~  Dead("Samia")
~ THEN BEGIN 0 // from:
  SAY #40966 /* ~You! You may have killed Samia, but I'll not let you leave with treasure rightfully ours! Do you hear?! I'll not!~ */
  IF ~~ THEN DO ~EraseJournalEntry(7167)
AddJournalEntry(5812,QUEST_DONE)
ActionOverride("Kaol",Enemy())
ActionOverride("Chak",Enemy())
ActionOverride("Legdor",Enemy())
ActionOverride("Deshar",Enemy())
Enemy()
~ EXIT
END
