// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDANYS.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDANYS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #84857 /* ~We're getting close to eliminating him. The vast majority of the Sun Soul believes he is behind the massacre at the Athkatla temple. It's only a matter of time before Rasaad yn Bashir falls before the Dark Moon.~ [OH84857] */
  IF ~~ THEN EXTERN ~OHRFASSA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84865 /* ~I'm glad you're here, Bashir. You've saved us some trouble. Kill them!~ [OH84865] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(94028,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #84866 /* ~I'm glad you're here. You've saved us some trouble. Kill them!~ [OH84866] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(94028,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84867 /* ~<CHARNAME>? How did you—? It matters not.~ [OH84867] */
  IF ~~ THEN GOTO 2
END
