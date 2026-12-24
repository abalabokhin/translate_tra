// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDANJI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDANJI~

IF ~  Global("SDD705_PANIC","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 0 // from:
  SAY #40844 /* ~Ох, проклятье, снова...~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDSDD705",TRUE)
~ EXIT
  IF ~  !Dead("bdbardyl")
Range("bdbardyl",25)
~ THEN EXTERN ~BDBARDYL~ 0
END

IF ~  NumTimesTalkedTo(0)
AreaCheck("bd5100")
~ THEN BEGIN 1 // from:
  SAY #40828 /* ~Снова ты. Погрейся у огня, если хочешь.~ */
  IF ~~ THEN EXTERN ~BDSPENSS~ 1
  IF ~  GlobalGT("BD_SDD705_TURIN","GLOBAL",0)
~ THEN EXTERN ~BDSPENSS~ 2
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #40829 /* ~Это был наёмник по имени Фэриус. Знаешь его? Не такая большая потеря, если ты... болван уронил флакон с зельем огненного дыхания в котел. Никак не пойму, что более удивительно: что он выжил или то, что Брасбрикер не убила его, когда всё успокоилось и воздух очистили.~ */
  IF ~~ THEN REPLY #40830 /* ~Отчистили воздух?~ */ EXTERN ~BDBARDYL~ 4
  IF ~  GlobalGT("BD_SDD705_TURIN","GLOBAL",0)
~ THEN REPLY #40831 /* ~Я только что разговаривал<PRO_HIMHER> с Брасбрикер. Уж лучше выпить зелье огненного дыхания, чем перейти ей дорогу.~ */ EXTERN ~BDSPENSS~ 4
  IF ~~ THEN REPLY #40832 /* ~Его следовало казнить за такую грубую некомпетентность.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40835 /* ~Тебе понравится.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #40839 /* ~Я хотел разрезать идиота пополам.~ */
  IF ~~ THEN EXTERN ~BDBARDYL~ 4
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #40842 /* ~Уронил в котел целый флакон с зельем огненного дыхания. И через десять секунд... Ба-бах!~ */
  IF ~~ THEN EXIT
END
