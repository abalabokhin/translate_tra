// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KIVANZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KIVANZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30587 /* ~Не сомневаюсь, ты скоро подашься к бандитам. Скатертью дорога!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
LeaveParty()
EscapeArea()
~ EXIT
END
