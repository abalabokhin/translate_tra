// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKORME1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKORME1~

IF ~  GlobalLT("BD_MERC_MACHINE_OT","BD0130",3)
~ THEN BEGIN 0 // from:
  SAY #64149 /* ~Стоять! Нам поручено охранять это устройство, и ты дальше не пройдешь.~ */
  IF ~~ THEN REPLY #64150 /* ~Вы наемники? Возможно, мы сможем договориться.~ */ GOTO 3
  IF ~~ THEN REPLY #64151 /* ~Я уже здесь. Ты не сможешь меня остановить.~ */ GOTO 6
  IF ~~ THEN REPLY #64152 /* ~Готовься к смерти.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64662 /* ~Люди говорят, она не очень разборчива. Эй! Кто идёт?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #64149 /* ~Стоять! Нам поручено охранять это устройство, и ты дальше не пройдешь.~ */
  IF ~~ THEN REPLY #64150 /* ~Вы наемники? Возможно, мы сможем договориться.~ */ GOTO 3
  IF ~~ THEN REPLY #64151 /* ~Я уже здесь. Ты не сможешь меня остановить.~ */ GOTO 6
  IF ~~ THEN REPLY #64152 /* ~Готовься к смерти.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0
  SAY #64153 /* ~Мы уже договорились с Корлаз. И мы выполняем соглашение.~ */
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #64154 /* ~Я восхищаюсь твоей преданностью. Но готов ли ты умереть за это? Я убил всех твоих подельников. И ты следующий в списке.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #64154 /* ~Я восхищаюсь твоей преданностью. Но готов ли ты умереть за это? Я убил всех твоих подельников. И ты следующий в списке.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #64155 /* ~Беги быстрее. Я обещаю рассказать всем, кто спросит, что ты погиб, исполняя ваш договор. Хотя сомневаюсь, что кто-то спросит.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,WIS)
~ THEN REPLY #64155 /* ~Беги быстрее. Я обещаю рассказать всем, кто спросит, что ты погиб, исполняя ваш договор. Хотя сомневаюсь, что кто-то спросит.~ */ GOTO 4
  IF ~~ THEN REPLY #64156 /* ~Тогда твоя жизнь сейчас закончится.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3
  SAY #64157 /* ~У меня есть репутация, которую я поддерживаю, и работа, которую я выполняю. В атаку!~ */
  IF ~~ THEN DO ~SetGlobal("BD_MERC_MACHINE_OT","BD0130",3)
ActionOverride("BDKORME2",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.2
  SAY #64158 /* ~Если на то пошло, кажется, разумнее уйти. Мы подумываем о присоединении к Освободительному походу на севере. Говорят, они хорошо платят. Делай, что хочешь, мы уходим.~ */
  IF ~~ THEN DO ~SetGlobal("BD_MERC_MACHINE_OT","BD0130",3)
SetGlobal("BD_MERC_ESCAPE","BD0130",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1 0.2 2.1 2.2 3.4
  SAY #64159 /* ~К оружию!~ */
  IF ~~ THEN DO ~SetGlobal("BD_MERC_MACHINE_OT","BD0130",3)
ActionOverride("BDKORME2",Enemy())
Enemy()
~ EXIT
END
