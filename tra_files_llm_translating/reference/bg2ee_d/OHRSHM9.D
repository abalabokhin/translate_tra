// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHM9.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHM9~

IF ~~ THEN BEGIN 0 // from:
  SAY #82903 /* ~The mines are under assault! Help us!~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TOB_SHRN_ALARM_DELAY","LOCALS",18)
Shout(151)
ActionOverride("OHROVS9",Enemy())
Enemy()
~ EXIT
END
