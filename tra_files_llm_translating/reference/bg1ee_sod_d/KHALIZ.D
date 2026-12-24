// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KHALIZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KHALIZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30583 /* ~Я н-никогда тебе не нравился!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("JAHEIRA",SetDialogue("None"))
ActionOverride("JAHEIRA",LeaveParty())
ActionOverride("JAHEIRA",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
