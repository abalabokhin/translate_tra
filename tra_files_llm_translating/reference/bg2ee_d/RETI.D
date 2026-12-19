// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RETI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RETI~

IF ~~ THEN BEGIN 0 // from:
  SAY #26628 /* ~We have to go, Camitis. We got company!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobalTimer("RetiRun","LOCALS",5)
EscapeAreaObjectMove("AR0500","TRAN0500",1490,3641,13)
~ EXTERN ~CAMITIS~ 2
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #26692 /* ~A blade would have ended this in Athkatla, but you were too slow! Now you die!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37845 /* ~Not me, Camitis. Our deal is blown! I'm heading for the hills!~ */
  IF ~~ THEN DO ~SetGlobalTimer("RetiRun","LOCALS",5)
SetGlobal("CamRetiEscape","GLOBAL",1)
EscapeAreaObjectMove("AR0500","TRAN0500",1490,3641,13)
~ EXIT
END
