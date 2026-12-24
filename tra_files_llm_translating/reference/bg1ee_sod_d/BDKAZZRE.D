// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAZZRE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAZZRE~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #62629 /* ~Приветствую и добро пожаловать! Я двоюродный брат Халбаззера, Каззрем, недавно прибыл из Калимшана. Хотите взглянуть на мои товары?~ */
  IF ~~ THEN REPLY #62630 /* ~Покажите, что у вас есть на продажу.~ */ GOTO 1
  IF ~~ THEN REPLY #62631 /* ~На какого рода вещах вы специализируетесь?~ */ GOTO 2
  IF ~~ THEN REPLY #62632 /* ~Не сейчас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #62633 /* ~Любой товар поставляется с гарантией возврата денег, со скидкой на износ.~ */
  IF ~~ THEN DO ~StartStore("BDKAZZRE",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #62634 /* ~У моего двоюродного брата Халбаззера отличный выбор зелий и других полезных предметов, но мои товары более уникальны. Хотите взглянуть?~ */
  IF ~~ THEN REPLY #62630 /* ~Покажите, что у вас есть на продажу.~ */ GOTO 1
  IF ~~ THEN REPLY #62632 /* ~Не сейчас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1
  SAY #62635 /* ~Тогда я должен уделить внимание другим покупателям. Прощайте, милорд.~ */
  IF ~~ THEN EXIT
END
