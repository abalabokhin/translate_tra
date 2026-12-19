// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRJASSA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRJASSA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82776 /* ~Intruders!~ [OH82776] */
  IF ~~ THEN DO ~Enemy()
Shout(ALERT)
~ EXIT
  IF ~  !Dead("OHRSHANI")
InMyArea("OHRSHANI")
!Dead("OHRSEPHO")
~ THEN DO ~CloseDoor("DOOR04")
Lock("DOOR04")
SetGlobalTimer("OHR_TIMER_SHANI","GLOBAL",30)
Enemy()
Shout(ALERT)
~ EXTERN ~OHRSEPHO~ 0
  IF ~  Dead("OHRSEPHO")
!Dead("OHRSHANI")
InMyArea("OHRSHANI")
~ THEN DO ~CloseDoor("DOOR04")
Lock("DOOR04")
SetGlobalTimer("OHR_TIMER_SHANI","GLOBAL",30)
Enemy()
Shout(ALERT)
~ EXIT
END
