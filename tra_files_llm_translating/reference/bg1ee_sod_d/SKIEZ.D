// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SKIEZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SKIEZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30592 /* ~Ты еще хуже Дорна!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("Eldoth",SetDialogue("None"))
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
