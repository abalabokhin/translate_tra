// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHROVS9.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHROVS9~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82902 /* ~What is this—? ~ */
  IF ~~ THEN EXTERN ~OHRSHM9~ 0
  IF ~  Dead("OHRSHM9")
~ THEN DO ~SetGlobalTimer("OHR_TOB_SHRN_ALARM_DELAY","LOCALS",18)
Shout(151)
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 207
END
