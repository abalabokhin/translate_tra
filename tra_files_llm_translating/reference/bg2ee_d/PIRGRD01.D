// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRGRD01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRGRD01~

IF ~NumTimesTalkedTo(0)
See("pirprv01")
!Dead("pirprv01")~ THEN BEGIN 0 // from:
  SAY #48276 /* ~Stand here, sailor!~ */
  IF ~~ THEN EXTERN ~PIRPRV01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #48278 /* ~Save it. Your time on this life is over.~ */
  IF ~~ THEN EXTERN ~PIRPRV01~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #48280 /* ~Executioner!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
CreateCreatureObjectOffscreen("pirexe01",Myself,0,0,0)
ActionOverride("pirexe01",MoveToPoint([2673.1303]))
Wait(3)
ActionOverride("pirprv01",StartDialogueNoSet([PC]))~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #48283 /* ~Are you ready?~ */
  IF ~~ THEN EXTERN ~PIREXE01~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #48289 /* ~Do your duty, executioner!~ */
  IF ~~ THEN EXTERN ~PIRPRV01~ 4
END

IF ~Dead("pirprv01")~ THEN BEGIN 5 // from:
  SAY #48291 /* ~Well done, man! I'll meet you in the Vulgar Monkey.~ */
  IF ~~ THEN EXTERN ~PIREXE01~ 1
END

IF ~True()~ THEN BEGIN 6 // from:
  SAY #61289 /* ~Stay out of my business, bub.~ */
  IF ~~ THEN EXIT
END
