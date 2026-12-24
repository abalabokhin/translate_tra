// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINSCZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINSCZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30584 /* ~Нет, Бу, мне <PRO_HESHE> тоже больше не нравится. Пойдем раздавать пинки под зад во имя добра куда-нибудь еще!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
ActionOverride("Dynaheir",SetDialogue("None"))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
