// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ELKART.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ELKART~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  !GlobalTimerNotExpired("Ransom","GLOBAL")
Global("RescuedSkie","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #17325 /* ~Я смотрю, вы явились за выкупом. Надеюсь, вы не думаете, что это вечно будет сходить вам с рук!~ */
  IF ~~ THEN DO ~GiveGoldForce(1000)
IncrementGlobal("RansomTaken","GLOBAL",1)
SetGlobalTimer("Ransom","GLOBAL",TWO_DAYS)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #17326 /* ~Убирайся с глаз моих!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  GlobalGT("RescuedSkie","GLOBAL",0)
OR(2)
Global("RansomTaken","GLOBAL",8)
Global("Chapter","GLOBAL",7)
~ THEN BEGIN 2 // from:
  SAY #17327 /* ~А вот и вымогате<SONDAUGHTER>, это стало уж слишком предсказуемо. ЭЙ! Добыча поспела, <HESHE> здесь!~ */
  IF ~~ THEN DO ~CreateCreature("FLAME",[343.148],SW)
CreateCreature("FLAME",[305.166],SW)
CreateCreature("FLAME",[363.180],SW)
CreateCreature("FLAME",[348.297],NW)
CreateCreature("FLAME",[384.281],NW)
CreateCreature("FLAME",[417.270],NW)
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~  GlobalTimerNotExpired("Ransom","GLOBAL")
GlobalGT("RansomTaken","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #17546 /* ~Ты слишком рано. Возвращайся позже и тогда получишь свои поганые кровавые деньги!~ */
  IF ~~ THEN EXIT
END
