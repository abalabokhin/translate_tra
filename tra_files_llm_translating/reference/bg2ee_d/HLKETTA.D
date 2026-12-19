// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HLKETTA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HLKETTA~

IF ~Global("TalkedToHlketta","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #56250 /* ~It would appear so. An ice storm trap next time?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToHlketta","GLOBAL",1)
~ EXTERN ~HLSION~ 1
END
