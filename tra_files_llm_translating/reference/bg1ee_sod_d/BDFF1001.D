// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1001.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1001~

IF ~  OR(2)
GlobalGT("bd_plot","global",28)
Dead("bdkorlas")
AreaCheck("bd0120")
~ THEN BEGIN 0 // from:
  SAY #64142 /* ~Дело сделано. Мы можем вернуться к герцогам с высоко поднятой головой.~ */
  IF ~~ THEN REPLY #69731 /* ~Работа не закончена. В этом месте я хочу сделать больше.~ */ GOTO 1
  IF ~~ THEN REPLY #69732 /* ~Я уже готов<PRO_HIMHER> вернуться в Дворец Герцогов и доложить о нашем успехе.~ */ EXTERN ~BDIMOEN~ 35
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69733 /* ~Просто скажи одному из нас, когда ты будешь готов уйти.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",3)
!Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #64272 /* ~Кажется, всё идет хорошо.~ [BD64272] */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",4)
~ THEN BEGIN 3 // from:
  SAY #64272 /* ~Кажется, всё идет хорошо.~ [BD64272] */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #64121 /* ~Не возражаешь, если я задам тебе вопрос?~ [BD64121] */
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #64122 /* ~Да, пожалуйста.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",1)
~ GOTO 8
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #64123 /* ~Если вопросы — это худшее, с чем мне придётся иметь дело, я буду счастлив<PRO_HIMHER>.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",1)
~ GOTO 8
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #64122 /* ~Да, пожалуйста.~ */ GOTO 13
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #64123 /* ~Если вопросы — это худшее, с чем мне придётся иметь дело, я буду счастлив<PRO_HIMHER>.~ */ GOTO 13
  IF ~~ THEN REPLY #64124 /* ~У меня нет на это времени.~ */ GOTO 12
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #65208 /* ~Если это не слишком затруднит, у меня к тебе есть еще один вопрос.~ [BD65208] */
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65209 /* ~Не затруднит. Спрашивай.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",2)
~ GOTO 9
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65210 /* ~Я так и знал, это именно то, что я получу в награду за предыдущий.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",2)
~ GOTO 9
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65209 /* ~Не затруднит. Спрашивай.~ */ GOTO 13
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65210 /* ~Я так и знал, это именно то, что я получу в награду за предыдущий.~ */ GOTO 13
  IF ~~ THEN REPLY #65211 /* ~Думаешь, сейчас подходящее время задавать мне вопросы? Молчи, дурак.~ */ GOTO 12
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #65212 /* ~Прости, <CHARNAME>, я просто... не каждый день спасите<PRO_SONDAUGHTER> Врат Балдура говорит со мной.~ */
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65213 /* ~Так значит, у тебя ко мне есть ещё вопрос? Я слушаю.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",3)
~ GOTO 10
  IF ~  !Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65214 /* ~И не каждый день спасите<PRO_SONDAUGHTER> Врат Балдура станет тебя игнорировать, если ты поскорее не задашь свой проклятый вопрос.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",3)
~ GOTO 10
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65213 /* ~Так значит, у тебя ко мне есть ещё вопрос? Я слушаю.~ */ GOTO 13
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65214 /* ~И не каждый день спасите<PRO_SONDAUGHTER> Врат Балдура станет тебя игнорировать, если ты поскорее не задашь свой проклятый вопрос.~ */ GOTO 13
  IF ~~ THEN REPLY #65215 /* ~На сегодня вопросов хватит. Молчи. У меня есть дела поважнее.~ */ GOTO 12
END

IF ~  Global("BD_NEXT_QUESTION","GLOBAL",3)
Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #65216 /* ~Не будет ли слишком грубо задать тебе ещё один вопрос?~ [BD65216] */
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65217 /* ~Спрашивай.~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",4)
~ GOTO 13
  IF ~  Global("BD_PAMPHLET_RESPONSE","GLOBAL",1)
~ THEN REPLY #65218 /* ~Не грубее предыдущего. В чём дело?~ */ DO ~SetGlobal("BD_NEXT_QUESTION","GLOBAL",4)
~ GOTO 13
  IF ~~ THEN REPLY #65219 /* ~Нет, но то, что я сделаю с тобой после этого, точно будет грубо.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 4.0 4.1
  SAY #64125 /* ~Я интересуюсь, правду ли говорят, что ты спускался в шахты в Нашкеле и сражался с демонами. Я слышал, там были СОТНИ демонов, все с шипами на хвостах и горящими копьями...~ */
  IF ~~ THEN REPLY #64126 /* ~Не демоны, всего лишь кобольды. Некоторые шахтеры приняли их за демонов, но я-то знаю правду.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #64807 /* ~Я не хочу это обсуждать.~ */ GOTO 12
  IF ~~ THEN REPLY #64127 /* ~Сотни демонов? Да их там были тысячи! Я убил их всех и отправил обратно в Бездну. Кто скажет, что это не так, солжёт.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",-1)
~ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 5.0 5.1
  SAY #64128 /* ~Один Бард мне рассказывал, что тебя обвиняли в убийстве какого-то бедолаги в Кендлкипе. И ты скрывался от Кулака, пока не смог очистить свое имя! Это действительно было?~ */
  IF ~~ THEN REPLY #64129 /* ~Да, это было. К счастью, правда выяснилась, но мне не приятно вспоминать этот случай.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #64807 /* ~Я не хочу это обсуждать.~ */ GOTO 12
  IF ~~ THEN REPLY #64130 /* ~Я убил того человека, чтобы отвлечь моих врагов от моих НАСТОЯЩИХ целей в Кендлкипе. Всё было под контролем.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",-1)
~ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 6.0 6.1
  SAY #64131 /* ~А как насчёт нападения на Дворец Герцогов во время железного кризиса? Говорят, сотни доппельгангеров атаковали, с длинными когтями и огромными клыками, и быть бы герцогам разорванными на куски, но единственное, что их спасло — это ты.~ */
  IF ~~ THEN REPLY #64132 /* ~Не больше десяти оборотней. Защищал герцогов Пламенный Кулак, я лишь помогал. Саревок тогда сбежал, но драка была славная.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #64807 /* ~Я не хочу это обсуждать.~ */ GOTO 12
  IF ~~ THEN REPLY #64133 /* ~Чистая правда! С клыков доппельгангеров капал яд, а одним когтем они запросто могли снести голову человеку. Если бы не я, Совет Четверых, несомненно бы погиб.~ */ DO ~IncrementGlobal("bd_MDD004za_morale","global",-1)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.0 8.2 9.0 9.2 10.0 10.2
  SAY #64134 /* ~Ах, вот оно что! Ну и история. Спасибо, что рассказали, <PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.4 5.4 6.4 7.2 8.1 9.1 10.1
  SAY #64135 /* ~Конечно. В другой раз, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 4.2 4.3 5.2 5.3 6.2 6.3 7.0 7.1
  SAY #64808 /* ~Я видел листовку, которую вы подняли. Вы что-нибудь знаете об этом Освободительном походе на севере? Мы подумываем о присоединении.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PAMPHLET_RESPONSE","GLOBAL",2)
~ EXTERN ~BDFF1002~ 3
END

IF ~  False()
~ THEN BEGIN 14 // from:
  SAY #55673 /* ~Чего ты ждешь? Найди Корлаз и разберись с ней. Великие Герцоги хотят видеть её мертвой или в тюрьме, так или иначе.~ */
  IF ~~ THEN EXIT
END
