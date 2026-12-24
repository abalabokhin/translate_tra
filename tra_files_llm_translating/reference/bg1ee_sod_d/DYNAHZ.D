// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DYNAHZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DYNAHZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30581 /* ~Что за безумие побудило тебя натравить на меня этого зверя? Минск, нам пора уходить.~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("Minsc",SetDialogue("None"))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
