// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLLUIS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLLUIS~

IF ~  Global("BD_SDD142_BEGIN","BD0040",0)
~ THEN BEGIN 0 // from:
  SAY #57571 /* ~Ну, ну, кто у нас тут?~ */
  IF ~~ THEN REPLY #57572 /* ~Некоторые называют меня спасите<PRO_SONDAUGHTER> Врат Балдура.~ */ DO ~SetGlobal("BD_SDD142_BEGIN","BD0040",1)
~ GOTO 1
  IF ~~ THEN REPLY #57573 /* ~Просто заинтересованный горожанин.~ */ DO ~SetGlobal("BD_SDD142_BEGIN","BD0040",1)
~ GOTO 1
  IF ~~ THEN REPLY #57574 /* ~Тот, кто обрушит поток боли, какой ты никогда не знал, на тебя и всю вашу жалкую шайку.~ */ DO ~SetGlobal("BD_SDD142_BEGIN","BD0040",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #57575 /* ~Правда? Ну, может, тебе стоит просто отвалить, пока тебе не сделали больно.~ */
  IF ~~ THEN REPLY #57576 /* ~И позволить тебе красть? Я подслушал - я знаю, что ты ищешь жертву, чтобы ограбить.~ */ GOTO 2
  IF ~~ THEN REPLY #57577 /* ~Здравый совет. Тогда я пойду.~ */ GOTO 3
  IF ~~ THEN REPLY #57578 /* ~Я не тот, кому сейчас будет больно.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57579 /* ~И...? Ты предлагаешь выбрать тебя? Я думаю, ты похож на того, у кого водятся монеты в кармане.~ */
  IF ~~ THEN EXTERN ~BDGOLT~ 1
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #57580 /* ~Теперь поздно, друг. У тебя, похоже, водятся монеты в кармане.~ */
  IF ~~ THEN EXTERN ~BDGOLT~ 1
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #57581 /* ~Уверен? А вот мы и посмотрим. У тебя, похоже, монеты водятся.~ */
  IF ~~ THEN EXTERN ~BDGOLT~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #57583 /* ~А как насчёт того, чтобы отдать все свои деньги, и, может быть, мы тебя отпустим?~ */
  IF ~  OR(4)
Kit(Player1,BARBARIAN)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #57584 /* ~Ты настолько слеп, что не видишь опытного воина, когда он стоит перед тобой? Подумай дважды, прежде чем нарываться. Твоя шайка головорезов не первая, которую я уничтожил.~ */ EXTERN ~BDASERY~ 1
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #57585 /* ~Я не отличаюсь ни терпением, ни слабостью. Убирайтесь, пока я не порвал вас всех в клочья.~ */ EXTERN ~BDASERY~ 1
  IF ~~ THEN REPLY #57586 /* ~Вы бандиты и хулиганы. Вы не получите от меня ни одной монеты.~ */ EXTERN ~BDGOLT~ 2
  IF ~~ THEN REPLY #57587 /* ~Я не ищу проблем. Вот, возьми все мои деньги.~ */ GOTO 8
  IF ~~ THEN REPLY #57588 /* ~Как насчёт того, чтобы ТЫ отдал МНЕ всё своё золото и, может быть, я вас отпущу?~ */ EXTERN ~BDDIRLA~ 2
END

IF ~  Global("BD_ASERY_COWARD","BD0040",1)
~ THEN BEGIN 6 // from:
  SAY #57592 /* ~Даже на одного меньше, мы его одолеем. Бей его!~ */
  IF ~~ THEN DO ~ActionOverride("BDGOLT",Enemy())
ActionOverride("BDDIRLA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #57594 /* ~Бей его!~ */
  IF ~~ THEN DO ~ActionOverride("BDGOLT",Enemy())
ActionOverride("BDDIRLA",Enemy())
ActionOverride("BDASERY",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.3
  SAY #57595 /* ~Мы заберём их с твоего тела, вместе со всем, что у тебя есть - бей его!~ */
  IF ~~ THEN DO ~ActionOverride("BDGOLT",Enemy())
ActionOverride("BDDIRLA",Enemy())
ActionOverride("BDASERY",Enemy())
Enemy()
~ EXIT
END
