// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOROTEA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOROTEA~

IF ~~ THEN BEGIN 0 // from:
  SAY #28552 /* ~Убьем бедолагу в самом конце, Сенджак. Ради приличия.~ [DN8] */
  IF ~~ THEN REPLY #28553 /* ~Что за вероломство?~ */ EXTERN ~SENJACK~ 2
  IF ~~ THEN REPLY #28554 /* ~Можешь попробовать, эльфийка!~ */ EXTERN ~SENJACK~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28555 /* ~Прислушайся к Сенджаку, <GIRLBOY>. Думаю, ты видишь наших ребят, их стрелы уже нацелены в твое сердце. Поднимешь на нас руку, и они тебя прикончат.~ [DN10] */
  IF ~~ THEN REPLY #28556 /* ~Если я умру, то и вас заберу с собой.~ */ DO ~SetGlobal("senjack_dialog","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("CUTDN1B",TRUE)
~ EXIT
  IF ~  CheckStatGT(Player1,15,INT)
~ THEN REPLY #28557 /* ~Может, договоримся?~ */ DO ~SetGlobal("senjack_dialog","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("CUTDN1B",TRUE)
~ EXIT
  IF ~  CheckStatLT(Player1,16,INT)
~ THEN REPLY #28558 /* ~Тогда берите, что хотите, и подавитесь!~ */ DO ~SetGlobal("senjack_dialog","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("CUTDN1B",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28559 /* ~Рада видеть тебя, Дорн. Бросить тебя и обвинить во всем было задумкой Симмеона... это он тебе нужен, а не мы.~ [DN13] */
  IF ~~ THEN EXTERN ~DORN~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28560 /* ~Сенджак первый согласился с Симмеоном... он всегда тебя ненавидел... но ты-то знаешь, что я к тебе относилась иначе.~ [DN16] */
  IF ~~ THEN EXTERN ~SENJACK~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28561 /* ~Этому не бывать. Мы одолели тебя тогда, Дорн. Одолеем и сейчас. Вперед!~ [DN17B] */
  IF ~~ THEN DO ~SetGlobal("senjack_combat","GLOBAL",1)
~ EXIT
END
