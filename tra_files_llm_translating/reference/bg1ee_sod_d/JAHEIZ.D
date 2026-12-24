// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JAHEIZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JAHEIZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30591 /* ~Горион перевернулся бы в своей могиле, если бы узнал, каким чудовищем ты стал.~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("KHALID",SetDialogue("None"))
ActionOverride("KHALID",LeaveParty())
ActionOverride("KHALID",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
