// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDASERY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDASERY~

IF ~  Global("BD_SDD142_BEGIN","BD0040",0)
~ THEN BEGIN 0 // from:
  SAY #57570 /* ~Хочешь облегчить свой кошелёк, приятель?~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57589 /* ~Эй, да мы просто пошутили. Да, ребята?~ */
  IF ~~ THEN EXTERN ~BDDIRLA~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57591 /* ~Я только что вспомнил, что оставил входную дверь незапертой. Пока.~ */
  IF ~~ THEN DO ~SetGlobal("BD_ASERY_COWARD","BD0040",1)
RealSetGlobalTimer("BD_ASERY_TIMER","BD0040",2)
ClearAllActions()
AddexperienceParty(200)
SetCutSceneLite(TRUE)
MoveToPointNoInterrupt([1001.1189])
DestroySelf()
~ EXIT
END
