// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNANTRI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNANTRI~

IF ~  Global("BD_SDD114_Play","BD0106",1)
~ THEN BEGIN 0 // from:
  SAY #44364 /* ~Остановитесь, остановитесь! Всем успокоиться. Эй, здесь - герой Врат Балдура!~ */
  IF ~~ THEN REPLY #44365 /* ~Этот титул немного преувеличен. Я только сделал то, что сделал бы на моём месте любой.~ */ DO ~SetGlobal("BD_SDD114_Play","BD0106",2)
ActionOverride("BDAUTINN",DialogueInterrupt(TRUE))
~ GOTO 1
  IF ~~ THEN REPLY #44366 /* ~Ты спутал меня с кем-то другим, друг.~ */ DO ~SetGlobal("BD_SDD114_Play","BD0106",2)
ActionOverride("BDAUTINN",DialogueInterrupt(TRUE))
~ GOTO 1
  IF ~~ THEN REPLY #44367 /* ~И что если так?~ */ DO ~SetGlobal("BD_SDD114_Play","BD0106",2)
ActionOverride("BDAUTINN",DialogueInterrupt(TRUE))
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44368 /* ~Это ты, я уверен в этом! Ты поможешь с этим разобраться? Я не хочу вызывать Итхтил и другие силы.~ */
  IF ~~ THEN EXTERN ~BDLUCILL~ 0
END

IF ~  OR(2)
Global("bd_sailor_retreat","BD0106",2)
Global("bd_defuse_fight","bd0106",1)
~ THEN BEGIN 2 // from:
  SAY #44422 /* ~Приветствую тебя, герой.~ */
  IF ~  Global("bd_defuse_fight","bd0106",0)
~ THEN REPLY #44423 /* ~Добрый день.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 3
  IF ~  Global("bd_defuse_fight","bd0106",1)
~ THEN REPLY #44423 /* ~Добрый день.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 4
  IF ~  Global("bd_defuse_fight","bd0106",0)
~ THEN REPLY #63785 /* ~Привет. Я решил вопрос с этими хулиганами для тебя.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 3
  IF ~  Global("bd_defuse_fight","bd0106",1)
~ THEN REPLY #63785 /* ~Привет. Я решил вопрос с этими хулиганами для тебя.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 4
  IF ~  Global("bd_defuse_fight","bd0106",0)
~ THEN REPLY #44425 /* ~У меня нет настроения болтать попусту.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 3
  IF ~  Global("bd_defuse_fight","bd0106",1)
~ THEN REPLY #44425 /* ~У меня нет настроения болтать попусту.~ */ DO ~SetGlobal("bd_sailor_retreat","BD0106",3)
SetGlobal("bd_defuse_fight","bd0106",2)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2 2.4
  SAY #44426 /* ~Несмотря на то, что ты нанёс немного ущерба бару, ты быстро расправился с ними. Спасибо тебе за помощь. Вот, выпей. За счёт заведения.~ */
  IF ~~ THEN DO ~PlaySound("gulp")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.3 2.5
  SAY #44427 /* ~Как ты смог заставить этих моряков отступить, я не понимаю. Возьми немного золота в знак благодарности. Я рад, что мне не пришлось звать Итхтила сюда вниз!~ */
  IF ~~ THEN REPLY #44428 /* ~Оставь своё золото себе. Я просто рад, что смог помочь.~ */ GOTO 6
  IF ~~ THEN REPLY #44429 /* ~Очень признателен.~ */ DO ~GiveGoldForce(200)
~ GOTO 5
  IF ~~ THEN REPLY #44430 /* ~Это все, что у тебя есть? Думаю, сойдёт.~ */ DO ~GiveGoldForce(200)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2
  SAY #44431 /* ~Пусть <DAYNIGHTALL> наполнится удачей, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #44432 /* ~Вы очень щедры, <PRO_SIRMAAM>! Вот, выпейте за счёт заведения!~ */
  IF ~~ THEN DO ~ReputationInc(1)
PlaySound("gulp")
~ EXIT
END

IF ~  True()
~ THEN BEGIN 7 // from:
  SAY #44422 /* ~Приветствую тебя, герой.~ */
  IF ~~ THEN REPLY #44423 /* ~Добрый день.~ */ GOTO 8
  IF ~~ THEN REPLY #44424 /* ~Что у вас сегодня из специальных напитков для героев?~ */ GOTO 9
  IF ~~ THEN REPLY #44425 /* ~У меня нет настроения болтать попусту.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #46393 /* ~Что я могу вам предложить?~ */
  IF ~~ THEN REPLY #46394 /* ~Давай посмотрим, что у тебя есть.~ */ GOTO 9
  IF ~~ THEN REPLY #46395 /* ~Сейчас ничего.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0
  SAY #46396 /* ~Изысканные вина в фужерах.~ */
  IF ~~ THEN DO ~StartStore("bd0106",LastTalkedToBy)
~ EXIT
  IF ~  TimeOfDay(NIGHT)
OR(2)
Race(Player1,HALFLING)
Race(LastTalkedToBy,HALFLING)
~ THEN DO ~StartStore("bd0106a",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2 8.1
  SAY #46397 /* ~Добрый день.~ */
  IF ~~ THEN EXIT
END
