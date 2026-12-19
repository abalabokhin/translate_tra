// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SGUARD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SGUARD2~

IF ~NumTimesTalkedTo(0)
InParty("Anomen")
See("Anomen")
Global("AnomenDecide","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #25512 /* ~What th...! You're not supposed to be here! Men! Intruders!~ */
  IF ~~ THEN DO ~SetGlobalTimer("SaerkGuards","GLOBAL",1)~ EXIT
END

IF ~NumTimesTalkedTo(0)
OR(2)
!InParty("Anomen")
!Global("KillSaerk","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #26615 /* ~What th...! You're not supposed to be here! Men! Intruders!~ */
  IF ~~ THEN DO ~SetGlobalTimer("SaerkGuards","GLOBAL",1)~ EXIT
END
