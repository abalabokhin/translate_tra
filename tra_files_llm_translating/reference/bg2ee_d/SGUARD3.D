// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SGUARD3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SGUARD3~

IF ~NumTimesTalkedTo(0)
Global("sguard3yell","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #36983 /* ~Who in the blazes are you?~ */
  IF ~~ THEN DO ~Enemy()
CreateCreatureOffscreen("sguard4",0)
CreateCreatureOffscreen("sguard4",0)
SetGlobal("sguard3yell","GLOBAL",1)
Shout(99)~ EXIT
END
