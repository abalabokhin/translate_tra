// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWTR62.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWTR62~

IF ~  Global("bd_sdd1248_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #66151 /* ~Я хочу это кольцо! Отметьте, что я хочу кольцо.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ EXTERN ~BDFIST64~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66170 /* ~Возможно, нам следует поступить так, как говорит герой.~ */
  IF ~~ THEN EXTERN ~BDFIST64~ 4
END

IF ~  GlobalGT("bd_sdd1248_plot","global",1)
~ THEN BEGIN 2 // from:
  SAY #66185 /* ~Нам не о чем больше говорить.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd1248_plot","global",1)
~ THEN BEGIN 3 // from:
  SAY #66188 /* ~Каэлар здесь нет, если ты её ищешь.~ */
  IF ~~ THEN EXTERN ~BDFIST64~ 11
END
