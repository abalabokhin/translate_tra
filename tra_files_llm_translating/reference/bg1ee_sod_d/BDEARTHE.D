// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDEARTHE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDEARTHE~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #44918 /* ~Ррррумбббббл.~ */
  IF ~~ THEN REPLY #44919 /* ~Привет! Ты меня понимаешь?~ */ GOTO 1
  IF ~~ THEN REPLY #44920 /* ~А я то думал, что МОЙ желудок издаёт громче звук, когда пуст.~ */ GOTO 1
  IF ~~ THEN REPLY #44921 /* ~Это угроза?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44922 /* ~РРРУМБББЛ.~ */
  IF ~~ THEN DO ~DisplayString(Myself,67499)
Enemy()
SetGlobal("BD_Engaged","LOCALS",1)
SetGlobal("BD_SDD118e","GLOBAL",1)
~ EXIT
END
