// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTM02~

IF ~Global("Avatar","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #30406 /* ~Soon to sleep and wake. No sooner dead than born. Stay here too long and you may find yourself strapped to the wheel of fortune too.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Avatar","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #34707 /* ~Railed against the beast, have you? Struggled against hate, did you? You cannot fight hate with hate. Only resolving the pain can defeat hate. Only healing can truly destroy the loathing.~ */
  IF ~~ THEN EXIT
END
