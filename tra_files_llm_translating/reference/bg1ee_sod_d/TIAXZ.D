// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TIAXZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TIAXZ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #30602 /* ~Тиакс никогда не будет править с «друзьями» типа тебя. Пора искать новых друзей!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #30603 /* ~А я думал, это МОИ шутки плохи. Не приближайся ко мне!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
SetDialogue("None")
LeaveParty()
EscapeArea()
~ EXIT
END
