// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XZARZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XZARZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30603 /* ~А я думал, это МОИ шутки плохи. Не приближайся ко мне!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("Montaron",SetDialogue("None"))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
