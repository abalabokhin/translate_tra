// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT3.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT3~

IF ~~ THEN BEGIN 0 // from:
  SAY #46564 /* ~Хиллкарвер? Я слышу тебя, но не вижу тебя...~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 28
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46566 /* ~Что ты делаешь?~ */
  IF ~~ THEN REPLY #46567 /* ~Чтобы она ни делала, это конец.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #46568 /* ~Тратит впустую зелье невидимости, вот что она делает.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #46569 /* ~Ничего. Она ничего не делает.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
END
