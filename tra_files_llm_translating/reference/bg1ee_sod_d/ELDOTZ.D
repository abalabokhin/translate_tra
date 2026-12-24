// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ELDOTZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ELDOTZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30598 /* ~Видимо, я злоупотребил оказанным радушием.~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("Skie",SetDialogue("None"))
ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
