// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMUNSCH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMUNSCH~

IF ~  Global("bd_munsch_plot","global",3)
AreaCheck("bd2000")
~ THEN BEGIN 0 // from:
  SAY #36298 /* ~Хорошо. К чему тогда это всё?~ */
  IF ~~ THEN REPLY #36299 /* ~Ты Баргест?~ */ DO ~SetGlobal("bd_munsch_plot","global",4)
~ GOTO 1
  IF ~~ THEN REPLY #36300 /* ~У меня послание Баргесту от Каэлар.~ */ DO ~SetGlobal("bd_munsch_plot","global",4)
~ GOTO 3
  IF ~~ THEN REPLY #36301 /* ~У меня сообщение из Врат Балдура для Баргеста.~ */ DO ~SetGlobal("bd_munsch_plot","global",4)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #36302 /* ~Я Делгар Манч. Правая рука полковника Корделла, персональный помощник Баргеста. Что всё это значит?~ */
  IF ~~ THEN REPLY #59514 /* ~Я пришёл, чтобы доставить сообщение командиру вашего лагеря.~ */ DO ~SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 3
  IF ~~ THEN REPLY #59515 /* ~Речь идёт об отправке сообщения.~ */ DO ~SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 2
  IF ~~ THEN REPLY #59516 /* ~Боюсь, ты не доживёшь, чтобы выяснить, Делгар Мюнш, правая рука полковника Корделла, личного помощника Баргеста.~ */ DO ~SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1
  SAY #36303 /* ~Сообщение говоришь? Ну давай послушаем.~ */
  IF ~~ THEN REPLY #36304 /* ~Оно не для твоих ушей.~ */ GOTO 3
  IF ~~ THEN REPLY #36305 /* ~Мне нужно передать его лично Баргесту.~ */ GOTO 3
  IF ~~ THEN REPLY #36306 /* ~Это сообщение лучше передать делом, чем словом. Твой труп будет отличным выразительным средством для этого.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0 2.0 2.1 5.0
  SAY #36312 /* ~Баргест персона занятая. Если хочешь с ним поговорить, тебе нужно пройти через меня. Но ты не пройдешь через меня. И вот что случится. Я возьму тебя под стражу. Ну, а затем, мы уже разберемся со всем этим. Как тебя такой вариант, нравится?~ */
  IF ~~ THEN REPLY #59517 /* ~Это очень срочно. Я сделаю, как ты говоришь, но, пожалуйста, побыстрее, чтобы я смог передать своё сообщение.~ */ GOTO 6
  IF ~~ THEN REPLY #59518 /* ~Так вот как ты относишься к посланнику Сияющей Леди? Каэлар не будет довольна.~ */ GOTO 9
  IF ~~ THEN REPLY #59519 /* ~Угрожать мне было самой большой твоей ошибкой. Приготовься встретить свою смерть, дурак!~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.2
  SAY #36325 /* ~Ты угрожаешь офицеру освободителей? Здесь, в лагере? У тебя с головой неладно? Ну, давай, атакуй меня, и тогда посмотрим, что от тебя оставят мои воины, которых тут полный лагерь.~ */
  IF ~~ THEN REPLY #59520 /* ~Похоже, это был мой счастливый день... Мои уши только начинали остывать.~ */ GOTO 10
  IF ~~ THEN REPLY #59521 /* ~Хм. Скажем так, план выглядит не таким уж хорошим, как когда я его задумывал...~ */ GOTO 7
  IF ~~ THEN REPLY #59522 /* ~Я сравняю весь лагерь с землёй - вот, что я имею в виду.~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #36331 /* ~Да ты знаешь, кто я? Знаешь?!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #59523 /* ~Хвала леди, голос разума восторжествовал. Если бы все показали такую мудрость. Следуй за мной.~ */
  IF ~~ THEN DO ~CreateCreature("cutspy",[3095.3160],S)
StartCutSceneMode()
StartCutSceneEx("bdcut21",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #59524 /* ~Будьте умницей, и ты сможешь прожить завтрашний день. За планы на послезавтра я не могу поручиться, пока Баргест не решит, что с тобой делать.~ */
  IF ~~ THEN REPLY #59525 /* ~Моя жизнь в твоих руках.~ */ GOTO 8
  IF ~~ THEN REPLY #59526 /* ~Учитывая ситуацию, ты, наверное, уже понял, что планирование на дальние сроки - не моя сильная сторона.~ */ GOTO 8
  IF ~~ THEN REPLY #59527 /* ~На твоём месте я бы не стал строить планы дальше пяти минут. И, я думаю, в любой план на эти пять следует включить твою ужасную смерть, поскольку, уверяю тебя, ты именно этим и будешь занят.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #59528 /* ~Ты там... Юссен, да? Оставайся на месте. Никого не впускать и не выпускать. Остальные, оружие наготове и пристально следить за нашим другом. За мной.~ */
  IF ~~ THEN DO ~CreateCreature("cutspy",[3095.3160],S)
StartCutSceneMode()
StartCutSceneEx("bdcut21",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.1
  SAY #59529 /* ~Я верю, что Сияющая Леди высоко оценит нашу верную ей службу. Юссен, оставайся на месте. Никого не впускать и не выпускать. Остальные - за мной, следите за нашим другом. Вперёд!~ */
  IF ~~ THEN DO ~CreateCreature("cutspy",[3095.3160],S)
StartCutSceneMode()
StartCutSceneEx("bdcut21",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.2 4.0 4.2 7.2
  SAY #59530 /* ~Что... К оружию, к оружию! Нас атакуют!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ALERT)
~ EXIT
END

IF ~  Global("bd_munsch_plot","global",4)
AreaCheck("bd2000")
~ THEN BEGIN 11 // from:
  SAY #58397 /* ~Хорошо, это хорошо. Оставайся здесь и будь милой и спокойной. Кто-нибудь придёт за тобой... когда-нибудь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_munsch_plot","global",5)
SetGlobalTimer("bd_merc_cage_timer","bd2000",FIVE_ROUNDS)
ActionOverride("cutspy",DestroySelf())
StartCutSceneMode()
StartCutSceneEx("bdcut22",FALSE)
~ EXIT
END

IF ~  Global("bd_munsch_plot","global",0)
AreaCheck("bd2000")
~ THEN BEGIN 12 // from:
  SAY #42713 /* ~Я тебя знаю?~ */
  IF ~~ THEN REPLY #42714 /* ~Я <CHARNAME>. Вступил<PRO_HIMHER> в ряды Каэлар на прошлой неделе.~ */ DO ~SetGlobal("bd_munsch_plot","global",1)
~ GOTO 13
  IF ~~ THEN REPLY #42715 /* ~Я так не думаю.~ */ DO ~SetGlobal("bd_munsch_plot","global",1)
~ GOTO 13
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #42716 /* ~Отойди в сторону. У меня есть более важные дела.~ */ DO ~SetGlobal("bd_munsch_plot","global",1)
~ GOTO 19
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #42716 /* ~Отойди в сторону. У меня есть более важные дела.~ */ DO ~SetGlobal("bd_munsch_plot","global",1)
~ GOTO 20
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1
  SAY #42717 /* ~Боги. Слишком много проклятого народа присоединяется к этому чертовому походу. Хорошо, хорошо. Я Манч, Делгар Манч. Правая рука полковника Корделла. Чем ты сейчас занимаешься?~ */
  IF ~  CheckStatGT(Player1,9,CHR)
~ THEN REPLY #42718 /* ~Тем же, чем и все остальные... Ожидаю приказа взять Бриджфорт.~ */ DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 16
  IF ~  CheckStatLT(Player1,10,CHR)
~ THEN REPLY #42718 /* ~Тем же, чем и все остальные... Ожидаю приказа взять Бриджфорт.~ */ DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 14
  IF ~~ THEN REPLY #42719 /* ~Всем, что помогло бы нам в нашем славном деле, сэр. В настоящее время очищаю уборные.~ */ DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 19
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #42720 /* ~Тем, что приказал мне генерал, пока ты не остановил меня. Еще раз, как твое имя?~ */ DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 16
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #42720 /* ~Тем, что приказал мне генерал, пока ты не остановил меня. Еще раз, как твое имя?~ */ DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 21
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #42721 /* ~Я тебя не узнаю.~ */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #42722 /* ~Я был<PRO_HIMHER> среди фермеров, которые пришли на прошлой неделе.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #42722 /* ~Я был<PRO_HIMHER> среди фермеров, которые пришли на прошлой неделе.~ */ GOTO 17
  IF ~~ THEN REPLY #42723 /* ~С чего бы тебе? Здесь много народу.~ */ GOTO 15
  IF ~~ THEN REPLY #42724 /* ~Это едва ли моя проблема.~ */ GOTO 21
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #42725 /* ~Ага. И они все получили от меня задания.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 13.0 13.3 14.0
  SAY #42726 /* ~Это похоже на правду. Тогда возвращайся к своим делам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1 20.0
  SAY #42735 /* ~Видишь весь этот народ? Я отдал им задания. Но я не припоминаю тебя.~ */
  IF ~~ THEN REPLY #42736 /* ~Вы уверены?~ */ GOTO 18
  IF ~~ THEN REPLY #42737 /* ~Крестовый поход не маленький.~ */ GOTO 22
  IF ~~ THEN REPLY #42738 /* ~Разве это моя проблема?~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 15.0 17.0
  SAY #42739 /* ~Я никогда на забываю лица, а твоего не помню. Похоже, мне стоит быть повнимательнее.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 12.2 13.2 18.0 21.0 22.0
  SAY #42740 /* ~Тогда возвращайся к своим делам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.3
  SAY #42741 /* ~«Отойди в сторону»? «Отойди в сторону», — <PRO_HESHE> говорит. Ты хоть знаешь, кто я такой?~ */
  IF ~~ THEN DO ~SetGlobal("bd_munsch_plot","global",2)
SetGlobal("bd_know_munsch_cordell","global",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 21 // from: 13.4 14.3 17.2
  SAY #42742 /* ~Осторожно. Ты разговариваешь со старшим офицером.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 22 // from: 17.1
  SAY #42743 /* ~Ага, так и есть. И становится всё больше с каждым днем.~ */
  IF ~~ THEN GOTO 19
END

IF ~  OR(2)
Global("bd_munsch_plot","global",1)
Global("bd_munsch_plot","global",2)
AreaCheck("bd2000")
~ THEN BEGIN 23 // from:
  SAY #42739 /* ~Я никогда на забываю лица, а твоего не помню. Похоже, мне стоит быть повнимательнее.~ */
  IF ~~ THEN EXIT
END
