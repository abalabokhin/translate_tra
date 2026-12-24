// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFDOPP.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFDOPP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 36 60 47 39 32 even though they appear after this state */
~  !See([PC])
Global("BD_CELL_OPEN","BD0116",0)
~ THEN BEGIN 0 // from:
  SAY #46457 /* ~Там кто-нибудь есть?~ */
  IF ~  Global("BD_FOUND_KEY","BD0116",1)
~ THEN REPLY #62490 /* ~Это снова я.~ */ GOTO 1
  IF ~~ THEN REPLY #46458 /* ~Кто здесь?~ */ GOTO 7
  IF ~  HasItemEquiped("bdmisc01",LastTalkedToBy)
~ THEN REPLY #46459 /* ~О, да. Я дальше, чем ты можешь себе вообразить, мужчина.~ */ GOTO 7
  IF ~~ THEN REPLY #46461 /* ~Никому не интересно общаться с пленником Великих Герцогов. Прощай, кем-бы ты ни был.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #62491 /* ~Вы нашли способ открыть эту проклятую дверь?~ */
  IF ~  PartyHasItem("bdkey03")
~ THEN REPLY #46462 /* ~Я нашел здесь ключ, который может сработать.~ */ DO ~ActionOverride(LastTalkedToBy,OpenDoor("Door02"))
~ EXIT
  IF ~~ THEN REPLY #52866 /* ~Боюсь, ещё нет. Я продолжу поиски.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 4.3 7.6
  SAY #46469 /* ~Нет! Пожалуйста, ты должен помочь мне!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 7.2
  SAY #46474 /* ~Я дам тебе 150 золотых. Выпусти меня отсюда и они твои.~ */
  IF ~~ THEN REPLY #46475 /* ~Согласен. Отойди, Я посмотрю, что можно сделать с дверью.~ */ DO ~SetGlobal("BD_PROMISED_GOLD","BD0116",1)
~ GOTO 5
  IF ~~ THEN REPLY #46476 /* ~Подожди минуту. Я посмотрю, смогу ли я найти ключ.~ */ DO ~SetGlobal("BD_FOUND_KEY","BD0116",1)
SetGlobal("BD_PROMISED_GOLD","BD0116",1)
~ GOTO 5
  IF ~  PartyHasItem("bdkey03")
~ THEN REPLY #62492 /* ~Отойди, у меня есть ключ, которым можно открыть дверь.~ */ DO ~SetGlobal("BD_PROMISED_GOLD","BD0116",1)
ActionOverride(LastTalkedToBy,OpenDoor("Door02"))
~ EXIT
  IF ~~ THEN REPLY #46477 /* ~Недостаточно.~ */ DO ~SetGlobal("BD_PROMISED_GOLD","BD0116",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.3
  SAY #46478 /* ~300 золотых! Мне придется пойти штаб Кулака, чтобы забрать их, но я могу дать тебе 300 золотых.~ */
  IF ~~ THEN REPLY #62493 /* ~Согласен. Я посмотрю, что можно сделать с дверью.~ */ GOTO 5
  IF ~  PartyHasItem("bdkey03")
~ THEN REPLY #62494 /* ~Ладно. У меня есть ключ, которым можно открыть дверь. Сейчас.~ */ DO ~ActionOverride(LastTalkedToBy,OpenDoor("Door02"))
~ EXIT
  IF ~~ THEN REPLY #62495 /* ~Тебе будет хуже, чем в камере, если я не получу свои 300 золота, когда это сделаю. Подожди минутку. Я поищу ключ.~ */ DO ~SetGlobal("BD_FOUND_KEY","BD0116",1)
~ GOTO 5
  IF ~~ THEN REPLY #46482 /* ~Недостаточно. Наслаждайся пребыванием в этой клетке.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 1.1 3.0 3.1 4.0 4.2
  SAY #46483 /* ~Сделай это быстрее. Может быть, мне безопасней здесь, чем тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(61629,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 7.0
  SAY #65774 /* ~Доппельгангер обманом заставил меня открыть дверь, потом принял мой облик и запер меня здесь. Пожалуйста, найди ключ и выпусти меня!~ */
  IF ~~ THEN DO ~SetGlobal("BD_FOUND_KEY","BD0116",1)
AddJournalEntry(61629,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1 0.2 0.3
  SAY #46484 /* ~Я офицер Пламенного Кулака. Ты обязан<PRO_HIMHER> вытащить меня отсюда!~ */
  IF ~~ THEN REPLY #46485 /* ~Как ты туда попал?~ */ GOTO 6
  IF ~  PartyHasItem("bdkey03")
~ THEN REPLY #62496 /* ~У меня есть ключ, которым можно открыть дверь. Сейчас.~ */ DO ~ActionOverride(LastTalkedToBy,OpenDoor("Door02"))
~ EXIT
  IF ~~ THEN REPLY #62497 /* ~В самом деле? И во что ты оцениваешь свою свободу?~ */ GOTO 3
  IF ~  Global("BD_REVEALED_DOPP","BD0116",1)
CheckStatLT(Player1,6,INT)
~ THEN REPLY #52867 /* ~Только что здесь были другие из Кулака. Они не упоминали, что кто-то из них находится в камере.~ */ GOTO 8
  IF ~  Global("BD_DOPP_GUARDS","BD0116",1)
Global("BD_REVEALED_DOPP","BD0116",0)
~ THEN REPLY #52867 /* ~Только что здесь были другие из Кулака. Они не упоминали, что кто-то из них находится в камере.~ */ GOTO 8
  IF ~  Global("BD_REVEALED_DOPP","BD0116",1)
CheckStatGT(Player1,5,INT)
~ THEN REPLY #52868 /* ~Мне сообщили, что в единственной занятой камере здесь находится доппельгангер.~ */ GOTO 10
  IF ~~ THEN REPLY #46468 /* ~«Обязан<PRO_HIMHER>»? Нет. Я «обязан<PRO_HIMHER>» ничего не делать. Прощай.~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 7.3 7.4
  SAY #52869 /* ~Они не знали, что я здесь. Тебе нужно вытащить меня отсюда, быстро... хотя мне здесь может быть безопаснее, чем тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(61629,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #52871 /* ~Просто освободи меня! Прошу!~ */
  IF ~~ THEN DO ~AddJournalEntry(61629,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.5
  SAY #52872 /* ~Понятно. Хорошо, тогда, давай поговорим начистоту. Я могу многое предложить тебе, если ты дашь мне мою свободу.~ */
  IF ~~ THEN REPLY #56247 /* ~Освободить доппельгангера? Я, по твоему, дурак или как?~ */ GOTO 13
  IF ~~ THEN REPLY #56248 /* ~Будь поконкретнее в том, что ты предлагаешь, друг.~ */ GOTO 11
  IF ~~ THEN REPLY #56249 /* ~Всё, что ты получишь от меня - это насильственная смерть, монстр.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #56250 /* ~Открой дверь. Тогда мы поговорим.~ */
  IF ~~ THEN DO ~SetGlobalTimer("BD_SDD011C_TIMER","BD0116",ONE_MINUTE)
SetGlobal("BD_SDD011C_PLAY","BD0116",3)
SetGlobal("BD_PRISONER_TREASURE","BD0116",3)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 36 60 47 39 32 even though they appear after this state */
~  Global("BD_PRISONER_TREASURE","BD0116",3)
See([PC])
OR(2)
Global("BD_CELL_OPEN","BD0116",1)
OpenState("DOOR02",TRUE)
~ THEN BEGIN 12 // from:
  SAY #56251 /* ~Ах... Намного приятнее носить собственное лицо. Но перейдём к делу.~ */
  IF ~~ THEN DO ~SetGlobal("BD_REWARD_OFFERED","BD0116",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 10.0 10.2
  SAY #56252 /* ~Ты не выпустишь меня ни за что на свете? Тогда, думаю, нам больше нечего обсуждать.~ */
  IF ~~ THEN DO ~SetGlobalTimer("BD_SDD011C_TIMER","BD0116",ONE_MINUTE)
SetGlobal("BD_SDD011C_PLAY","BD0116",3)
SetGlobal("BD_PRISONER_TREASURE","BD0116",3)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #45734 /* ~Под зданием Железного Трона я спрятал тайник с оружием и ценностями... целое состояние. Позволь мне жить и оно всё твое.~ */
  IF ~~ THEN REPLY #45735 /* ~Это предложение, которое я мог бы найти заманчивым, но только не от доппельгангера и слуги Саревока. Нет, изменяющийся. Меня не поколеблет твоя ложь.~ */ GOTO 21
  IF ~~ THEN REPLY #45736 /* ~Скажи, где эти сокровища, и я отпущу тебя.~ */ GOTO 17
  IF ~  CheckStatLT(Player1,9,INT)
~ THEN REPLY #45737 /* ~О каком состоянии мы говорим здесь? Кроме того, что именно означает «целое»?~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("Minsc")
CheckStatGT(Player1,8,INT)
~ THEN REPLY #45738 /* ~О каком состоянии мы говорим здесь?~ */ EXTERN ~BDMINSCJ~ 26
  IF ~  !IsValidForPartyDialogue("Minsc")
CheckStatGT(Player1,8,INT)
~ THEN REPLY #45738 /* ~О каком состоянии мы говорим здесь?~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #45741 /* ~Это означает, что названная вещь не является ложной, нереальной или воображаемой. В данном случае это означает, что это целое состояние — я не преувеличиваю.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 14.4 15.0
  SAY #45742 /* ~Более 1000 золотых, пара мечей чрезвычайно высокого качества, зелья различных сортов... всё очень полезное.~ */
  IF ~~ THEN REPLY #45743 /* ~Заманчивое предложение, но я не могу его принять.~ */ GOTO 21
  IF ~~ THEN REPLY #45744 /* ~Ты сказал, что есть предметы, спрятанные в подвале Железного Трона? Где именно?~ */ GOTO 17
  IF ~~ THEN REPLY #45745 /* ~Очень полезно. Хорошо. Скажи мне место, где находится сокровище. Как только я увижу, что оно действительно существует, я освобожу тебя.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 14.1 16.1 16.2
  SAY #55830 /* ~Я должен поверить, что ты отпустишь меня ПОСЛЕ того, как я расскажу, где сокровище? Нет. Отпусти меня, и мы встретимся в подвале Железного Трона в течение трёх часов. Тогда я отдам тебе то, что у меня есть.~ */
  IF ~~ THEN REPLY #58003 /* ~Ладно. Иди.~ */ GOTO 18
  IF ~~ THEN REPLY #58004 /* ~У тебя сложилось впечатление, что я тебя отпущу? Нет, нет, этого не будет. Приношу искренние извинения за это недоразумение.~ */ GOTO 21
  IF ~~ THEN REPLY #58005 /* ~Ты останешься в камере, монстр. Сгниёшь в ней до конца твоих дней.~ */ GOTO 22
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #55831 /* ~Жду три часа в подвале Железного Трона. Не опаздывай.~ */
  IF ~~ THEN REPLY #52874 /* ~Не обманывай меня, доппельгангер. У меня есть дела и поважнее, чем охотиться за блуждающим по городу оборотнем. Вынудишь меня сделать это и очень дорого поплатишься.~ */ GOTO 20
  IF ~~ THEN REPLY #52875 /* ~Я буду там. Смотри, чтобы и ты тоже. ~ */ GOTO 20
  IF ~~ THEN REPLY #52876 /* ~Лучшие из вас пытались избежать моего гнева... и все лежат мёртвыми. Понял?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.2
  SAY #55832 /* ~Я клянусь своей жизнью, я тебя не обманываю. Сделка заключена, и я сделаю всё, что в моих силах, чтобы она была выполнена. Сейчас я пойду и буду ждать тебя в подвале Железного Трона. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61730,QUEST)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_PRISONER_TREASURE","BD0116",6)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.0 18.1
  SAY #55833 /* ~Сделка заключена, и я сделаю всё, что в моих силах, чтобы она была выполнена. Сейчас я пойду и буду ждать тебя в подвале Железного Трона. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61730,QUEST)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_PRISONER_TREASURE","BD0116",6)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 14.0 16.0 17.1
  SAY #55834 /* ~Придет день, когда ты пожалеешь об этом решении. Ты понятия не имеешь, чего лишаешься.~ */
  IF ~~ THEN DO ~SetGlobal("BD_ENEMYALLY_CHANGE","BD0116",2)
SetGlobal("BD_BACKINJAIL","BD0116",1)
SetGlobal("BD_EXIT_DOPP","BD0116",0)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcutdo3",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 31
END

IF ~~ THEN BEGIN 22 // from: 17.2
  SAY #58006 /* ~Возможно... но мой вид долгоживущий, и, я уверен, что со временем появятся другие, более прагматичные, чем ты... Время покажет. Если тебя не интересует то, что я предлагаю сейчас, извини.~ */
  IF ~~ THEN DO ~SetGlobal("BD_ENEMYALLY_CHANGE","BD0116",2)
SetGlobal("BD_BACKINJAIL","BD0116",1)
SetGlobal("BD_EXIT_DOPP","BD0116",0)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcutdo3",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46489 /* ~Я расскажу тебе, когда ты откроешь дверь. Найди ключ, быстрее. Здесь мне может быть безопаснее, чем тебе.~ */
  IF ~~ THEN DO ~SetGlobal("BD_FOUND_KEY","BD0116",1)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 36 60 47 39 32 even though they appear after this state */
~  Global("BD_PRISONER_TREASURE","BD0116",0)
See([PC])
OR(2)
Global("BD_CELL_OPEN","BD0116",1)
OpenState("DOOR02",TRUE)
~ THEN BEGIN 24 // from:
  SAY #46369 /* ~Слава богам! Я думал, что никогда не выберусь из этой камеры.~ */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45669 /* ~Ты ещё не заслужил этого, друг.~ */ EXTERN ~BDDYNAHJ~ 32
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45669 /* ~Ты ещё не заслужил этого, друг.~ */ GOTO 26
  IF ~~ THEN REPLY #45670 /* ~Ты кто такой?~ */ GOTO 26
  IF ~  Global("BD_PROMISED_GOLD","BD0116",1)
~ THEN REPLY #46490 /* ~Полагаю, ты пообещал мне немного золота?~ */ GOTO 29
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45672 /* ~Ты не выйдешь отсюда, пока не ответишь на мои вопросы.~ */ EXTERN ~BDMINSCJ~ 27
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45672 /* ~Ты не выйдешь отсюда, пока не ответишь на мои вопросы.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from:
  SAY #52879 /* ~Я... Я не понимаю, что ты имеешь в виду...~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.1 24.2 24.5 25.0
  SAY #45673 /* ~Меня зовут Идианеали. Я офицер Пламенного Кулака. Я наткнулся на мага на службе Саревока — она обманула меня и заперла меня в камере.~ */
  IF ~~ THEN REPLY #45674 /* ~Как ей это удалось?~ */ GOTO 29
  IF ~  Global("BD_DOPP_GUARDS","BD0116",1)
CheckStatGT(Player1,6,INT)
~ THEN REPLY #45676 /* ~Почему другие охранники не сказали мне об этом?~ */ GOTO 27
  IF ~  Global("BD_REVEALED_DOPP","BD0116",1)
CheckStatGT(Player1,8,INT)
~ THEN REPLY #45677 /* ~Другие охранники не говорили о тебе. Но они говорили о доппельгангере...~ */ GOTO 30
  IF ~~ THEN REPLY #62498 /* ~Офицера Пламенного Кулака обманом заперли в камере Дворца Герцогов? Какой позор.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #45685 /* ~Это случилось до их прихода. А теперь, если вы меня извините, я пойду доложу своему командиру. Я и так в достаточной беде, как это без добавления к нему в разговоре с вами.~ */
  IF ~~ THEN REPLY #45686 /* ~Иди, и да прибудет с тобой Тимора.~ */ GOTO 28
  IF ~~ THEN REPLY #45687 /* ~Уверен, твоё начальство не будет возражать, если ты поговоришь со мной. В конце концов, я герой Врат Балдура.~ */ GOTO 31
  IF ~~ THEN REPLY #45688 /* ~У тебя будут большие неприятности, если ты попытаешься уйти до того, как я с тобой закончу.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #45689 /* ~Прими мою благодарность. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61632,QUEST_DONE)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN DO ~AddJournalEntry(61632,QUEST_DONE)
~ EXTERN ~BDSAFANJ~ 24
END

IF ~~ THEN BEGIN 29 // from: 24.3 26.0 26.3 27.2
  SAY #45691 /* ~Я не могу просто стоять и болтать. Мне нужно поговорить с командиром! Прими мою благодарность... я бы дал тебе больше, если бы у меня было, что дать, но у меня нет. Теперь я должен попрощаться с тобой.~ */
  IF ~~ THEN DO ~AddJournalEntry(61632,QUEST_DONE)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 26.2
  SAY #45692 /* ~Они сделали, а? А жаль - за тебя...~ */
  IF ~~ THEN DO ~ReallyForceSpellRES("bdffdopp",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 27.1
  SAY #45693 /* ~ТЫ? Ты тот, кто убил Саревока? Тогда заплати за то, что бросил вызов Железному трону! УМРИ!~ */
  IF ~~ THEN DO ~ReallyForceSpellRES("bdffdopp",Myself)
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_TRUE_SIGHT","BD0116",1)
~ THEN BEGIN 32 // from:
  SAY #45695 /* ~Ах! Чума на тебя! Я увижу тебя мертвым из-за этого!~ */
  IF ~~ THEN DO ~SetGlobal("BD_TRUE_SIGHT","BD0116",2)
ReallyForceSpellRES("bdffdopp",Myself)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 36 60 47 39 even though they appear after this state */
~  AreaCheck("BD0116")
Global("BD_PRISONER_TREASURE","BD0116",4)
~ THEN BEGIN 33 // from:
  SAY #56253 /* ~Тебя предупреждали, <PRO_RACE>!~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
Enemy()
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 36 60 47 39 even though they appear after this state */
~  AreaCheck("BD0116")
Global("BD_PRISONER_TREASURE","BD0116",5)
~ THEN BEGIN 34 // from:
  SAY #56254 /* ~Ты должен отпустить меня, <PRO_RACE>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",6)
ReallyForceSpellRES("bdffdopp",Myself)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 36 60 47 39 even though they appear after this state */
~  AreaCheck("BD0116")
Global("BD_PRISONER_TREASURE","BD0116",6)
~ THEN BEGIN 35 // from:
  SAY #56254 /* ~Ты должен отпустить меня, <PRO_RACE>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",7)
Enemy()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 60 47 39 even though they appear after this state */
~  Global("BD_EXIT_DOPP","BD0116",1)
!GlobalGT("BD_PRISONER_TREASURE","BD0116",3)
~ THEN BEGIN 36 // from:
  SAY #45700 /* ~У меня нет времени говорить. Мой командир и так надерёт мне задницу без вас.~ */
  IF ~~ THEN REPLY #45701 /* ~Как тебя зовут, ещё раз?~ */ GOTO 37
  IF ~  CheckStatGT(Player1,12,WIS)
~ THEN REPLY #45702 /* ~Я тебя сильно не задержу, обещаю. Итак, Индианиликс, что с тобой случилось? Как эта ведьма смогла обманом запереть тебя в той камере?~ */ GOTO 44
  IF ~~ THEN REPLY #45703 /* ~У тебя не будет времени ни на что другое, если ты не перестанешь пытаться сбежать из этого места и не поговоришь со мной с глазу на глаз.~ */ GOTO 41
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #45704 /* ~Я же говорил, меня зовут Идианори.~ */
  IF ~~ THEN REPLY #45705 /* ~И ты говоришь, что маг обманула тебя и заперла в этой камере. Как именно она это сделала?~ */ GOTO 41
  IF ~  CheckStatGT(Player1,12,INT)
~ THEN REPLY #45706 /* ~Идианори? Несколько секунд назад ты сказал, что Идианеали.~ */ GOTO 38
  IF ~~ THEN REPLY #45707 /* ~Было приятно с тобой познакомиться, Идианори.~ */ GOTO 42
  IF ~~ THEN REPLY #45708 /* ~Твой голос утомляет меня. Прочь.~ */ GOTO 46
END

IF ~~ THEN BEGIN 38 // from: 37.1 44.1
  SAY #45709 /* ~Очень умно.~ */
  IF ~~ THEN DO ~SetGlobal("BD_CHANGE_FORM","BD0116",1)
StartCutSceneMode()
ReallyForceSpellRES("bdffdopp",Myself)
StartCutSceneEx("BDCUTDOP",FALSE)
~ EXIT
END

IF WEIGHT #1 ~  Global("BD_CHANGE_FORM","BD0116",1)
!GlobalGT("BD_PRISONER_TREASURE","BD0116",3)
~ THEN BEGIN 39 // from:
  SAY #45710 /* ~Ты был мне полезен, так что я оставлю тебя в живых. Но вмешайся в мой побег, и я без колебаний убью тебя.~ */
  IF ~~ THEN DO ~SetGlobal("BD_CHANGE_FORM","BD0116",2)
SetGlobal("BD_PRISONER_TREASURE","BD0116",4)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 45.0
  SAY #45710 /* ~Ты был мне полезен, так что я оставлю тебя в живых. Но вмешайся в мой побег, и я без колебаний убью тебя.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 36.2 37.0
  SAY #45711 /* ~Я не отвечу тебе. А сейчас извини, я должен идти.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 37.2
  SAY #45712 /* ~И тебе. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 44.0
  SAY #45717 /* ~Обычно так и есть. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 36.1
  SAY #45718 /* ~Это длинная история... дольше, чем я хочу попасть внутрь. Теперь я должен идти.~ */
  IF ~~ THEN REPLY #45719 /* ~Позаботься о себе. Это опасные времена в городе.~ */ GOTO 43
  IF ~  CheckStatGT(Player1,12,WIS)
~ THEN REPLY #45720 /* ~Я бы отпустил тебя, если бы мог, но, боюсь, ты позволишь мне называть тебя Идианиликсом. Это не то имя, которое вы называли при нашей встрече.~ */ GOTO 38
  IF ~~ THEN REPLY #45721 /* ~Ты только что совершил последнюю ошибку, обманщик.~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.2
  SAY #45722 /* ~Что? О. Я неправильно понял имя, не так ли? Очень умно.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 46 // from: 37.3
  SAY #45723 /* ~С удовольствием. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_PRISONER_TREASURE","BD0116",5)
~ EXIT
END

IF WEIGHT #2 ~  Global("BD_ENEMYALLY_CHANGE","BD0116",1)
~ THEN BEGIN 47 // from:
  SAY #45724 /* ~Помилуй! Пощади, пожалуйста, умоляю тебя!~ */
  IF ~  NearLocation(Myself,838,207,10)
~ THEN REPLY #52906 /* ~Пощадить? Я дам больше, чем ты заслуживаешь. Тебе нравится твоя камера? Ты будешь наслаждаться её комфортом ещё долгое время.~ */ GOTO 48
  IF ~  !NearLocation(Myself,838,207,10)
~ THEN REPLY #45725 /* ~Возвращайся в свою камеру, тварь.~ */ GOTO 48
  IF ~~ THEN REPLY #45726 /* ~Я дам тебе такую же милость, какую ты дал бы мне, чудовище.~ */ GOTO 51
  IF ~~ THEN REPLY #45727 /* ~Почему монстры всегда молят о пощаде после того, как я чуть не убил их? Представь, сколько времени мы бы сэкономили, если бы ты сдался сразу.~ */ GOTO 49
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45728 /* ~Ты думаешь, я безумен, чтобы пощадить такое существо, как ты?~ */ EXTERN ~BDMINSCJ~ 28
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45728 /* ~Ты думаешь, я безумен, чтобы пощадить такое существо, как ты?~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 47.0 47.1
  SAY #45729 /* ~Я лучше сгнию в камере, чем умру, но ты действительно этого хочешь? Я могу многое предложить, если ты отпустишь меня на свободу.~ */
  IF ~~ THEN GOTO 50
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 25
END

IF ~~ THEN BEGIN 49 // from: 47.3 47.5
  SAY #45733 /* ~Я могу многое предложить, если ты отпустишь меня на свободу.~ */
  IF ~~ THEN GOTO 50
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 25
END

IF ~~ THEN BEGIN 50 // from: 48.0 49.0 51.0
  SAY #45734 /* ~Под зданием Железного Трона я спрятал тайник с оружием и ценностями... целое состояние. Позволь мне жить и оно всё твое.~ */
  IF ~~ THEN REPLY #45735 /* ~Это предложение, которое я мог бы найти заманчивым, но только не от доппельгангера и слуги Саревока. Нет, изменяющийся. Меня не поколеблет твоя ложь.~ */ GOTO 58
  IF ~~ THEN REPLY #45736 /* ~Скажи, где эти сокровища, и я отпущу тебя.~ */ GOTO 54
  IF ~  CheckStatLT(Player1,9,INT)
~ THEN REPLY #45737 /* ~О каком состоянии мы говорим здесь? Кроме того, что именно означает «целое»?~ */ GOTO 52
  IF ~  IsValidForPartyDialogue("Minsc")
CheckStatGT(Player1,8,INT)
~ THEN REPLY #45738 /* ~О каком состоянии мы говорим здесь?~ */ EXTERN ~BDMINSCJ~ 25
  IF ~  !IsValidForPartyDialogue("Minsc")
CheckStatGT(Player1,8,INT)
~ THEN REPLY #45738 /* ~О каком состоянии мы говорим здесь?~ */ GOTO 53
  IF ~~ THEN REPLY #45739 /* ~Скажи мне, где он, или я убью тебя на месте.~ */ GOTO 59
END

IF ~~ THEN BEGIN 51 // from: 47.2
  SAY #45740 /* ~Нет! Послушай меня, пожалуйста. Мне есть что предложить.~ */
  IF ~~ THEN GOTO 50
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 25
END

IF ~~ THEN BEGIN 52 // from: 50.2
  SAY #45741 /* ~Это означает, что названная вещь не является ложной, нереальной или воображаемой. В данном случае это означает, что это целое состояние — я не преувеличиваю.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 50.4 52.0
  SAY #45742 /* ~Более 1000 золотых, пара мечей чрезвычайно высокого качества, зелья различных сортов... всё очень полезное.~ */
  IF ~~ THEN REPLY #45743 /* ~Заманчивое предложение, но я не могу его принять.~ */ GOTO 58
  IF ~~ THEN REPLY #45744 /* ~Ты сказал, что есть предметы, спрятанные в подвале Железного Трона? Где именно?~ */ GOTO 54
  IF ~~ THEN REPLY #45745 /* ~Очень полезно. Хорошо. Скажи мне место, где находится сокровище. Как только я увижу, что оно действительно существует, я освобожу тебя.~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 50.1 53.1 53.2
  SAY #45746 /* ~Ты думаешь я поверю, что ты отпустишь меня после того, как я раскрою местонахождение сокровищ? Нет. Встретимся в подвале Железного Трона. Там я отдам тебе то, что у меня есть.~ */
  IF ~~ THEN REPLY #45747 /* ~Согласен.~ */ GOTO 55
  IF ~~ THEN REPLY #45748 /* ~Поклянись, что не предашь меня, и я отпущу тебя.~ */ GOTO 56
  IF ~~ THEN REPLY #45749 /* ~Скажи мне, что я хочу знать, или я прикончу тебя.~ */ GOTO 59
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #45750 /* ~Скоро мы снова встретимся.~ */
  IF ~~ THEN DO ~AddJournalEntry(61633,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 54.1
  SAY #45751 /* ~Освободи меня, и сокровище будет твоим. Клянусь своей жизнью, я не стану тебя обманывать.~ */
  IF ~~ THEN REPLY #45752 /* ~Смотри, чтобы ты этого не делал. У меня есть дела поважнее, чем охотиться на странствующего двойника по городу.~ */ GOTO 57
  IF ~~ THEN REPLY #45753 /* ~Тебе лучше не делать этого.~ */ GOTO 57
  IF ~~ THEN REPLY #45754 /* ~Нарушишь клятву и лишишься жизни. Лучше бы ты пытался избежать моего гнева — на ком он, все лежат мертвыми. Понял?~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1 56.2
  SAY #45755 /* ~Сделка была заключена, я сделаю всё, что в моих силах, чтобы она была выполнена. Я пойду и буду ждать тебя в подвале Железного Трона. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61633,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 50.0 53.0
  SAY #45757 /* ~Я восхищаюсь твоей сдержанностью, если не чем иным.~ */
  IF ~~ THEN DO ~SetGlobal("BD_ENEMYALLY_CHANGE","BD0116",2)
SetGlobal("BD_BACKINJAIL","BD0116",1)
SetGlobal("BD_EXIT_DOPP","BD0116",0)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcutdo2",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 50.5 54.2
  SAY #45759 /* ~Тогда я умру, а ты не станешь богаче. Если ты действительно этого хочешь, я не в том положении, чтобы остановить тебя. Но если ты хочешь увидеть свои карманы полными, то встретишься со мной в подвале здания Железного Трона.~ */
  IF ~~ THEN DO ~AddJournalEntry(61633,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
END

IF WEIGHT #3 ~  Global("BD_ENEMYALLY_CHANGE","BD0116",2)
~ THEN BEGIN 60 // from:
  SAY #45760 /* ~Чего ты хочешь?~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #45761 /* ~То сокровище, о котором ты говорил.~ */ EXTERN ~BDSAFANJ~ 26
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #45761 /* ~То сокровище, о котором ты говорил.~ */ GOTO 63
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45762 /* ~Мне ничего от тебя не надо, чудовище.~ */ EXTERN ~BDDYNAHJ~ 33
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45762 /* ~Мне ничего от тебя не надо, чудовище.~ */ GOTO 67
END

IF ~~ THEN BEGIN 61 // from:
  SAY #52909 /* ~Уверяю тебя, сокровище вполне реально.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 62 // from:
  SAY #52911 /* ~Прислушаешься к словам этой рашеменской коровы и простишься с целым состоянием. Выбор за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from: 60.1 61.0
  SAY #45763 /* ~Выпусти меня из этой клетки, и оно будет твоим.~ */
  IF ~~ THEN REPLY #45764 /* ~Ты мерзкое создание обмана. Ни один здравомыслящий человек не выпустит тебя оттуда.~ */ GOTO 64
  IF ~~ THEN REPLY #45765 /* ~Поклянись. Поклянись, что не обманешь меня.~ */ GOTO 64
  IF ~~ THEN REPLY #45766 /* ~Ты держишь меня за дурака?~ */ GOTO 68
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.1 68.0
  SAY #45767 /* ~Освободи меня, и сокровище будет твоим. Клянусь своей жизнью, я не стану тебя обманывать.~ */
  IF ~~ THEN REPLY #45768 /* ~Всё в порядке. Выбирайся оттуда.~ */ GOTO 65
  IF ~~ THEN REPLY #45769 /* ~И я клянусь, также твоей жизнью, что если ты меня обманешь - это будет последняя вещь, которую ты сделаешь. Ладно. Иди.~ */ GOTO 66
  IF ~~ THEN REPLY #45770 /* ~Так как ты не покидаешь свою камеру, у тебя не будет шанса обмануть меня.~ */ GOTO 69
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #52912 /* ~Я с радостью сделаю это, как только ты освободишь меня.~ */
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #58007 /* ~Тогда ладно. Иди.~ */ EXTERN ~BDMINSCJ~ 30
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #58007 /* ~Тогда ладно. Иди.~ */ GOTO 66
  IF ~~ THEN REPLY #58008 /* ~У тебя сложилось впечатление, что я тебя отпущу? Нет, нет, этого не будет. Приношу искренние извинения за это недоразумение.~ */ GOTO 69
  IF ~~ THEN REPLY #58009 /* ~Ты останешься в камере, монстр. Сгниёшь в ней до конца твоих дней.~ */ GOTO 70
END

IF ~~ THEN BEGIN 66 // from: 64.1 65.1
  SAY #45771 /* ~Я буду ждать тебя в подвале штаб-квартиры Железного Трона столько, сколько смогу. Не откладывай встречу со мной.~ */
  IF ~~ THEN DO ~AddJournalEntry(61633,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_BDFFDOPP_BD0117","GLOBAL",1)
SetGlobal("BD_EXIT_DOPP","BD0116",1)
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 60.3
  SAY #45772 /* ~Тогда иди.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 68 // from: 63.2
  SAY #45773 /* ~Если ты не воспользуешься этой возможностью, то ты дурак.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 69 // from: 64.2 65.2
  SAY #45774 /* ~Неправильно, хотя это, это ваш выбор, чтобы сделать. Если ты не передумаешь, то умоляй.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 65.3
  SAY #58010 /* ~Возможно... но мой вид долгоживущий, и, я уверен, что со временем появятся другие, более прагматичные, чем ты... Время покажет. Если тебя не интересует то, что я предлагаю сейчас, извини.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~  AreaCheck("BD0117")
NumTimesTalkedTo(0)
~ THEN BEGIN 71 // from:
  SAY #45775 /* ~Ты уже пришёл.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #45776 /* ~Кто не рискует, тот не выигрывает.~ */ EXTERN ~BDSAFANJ~ 27
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #45776 /* ~Кто не рискует, тот не выигрывает.~ */ GOTO 73
  IF ~~ THEN REPLY #45777 /* ~Ты здесь. Я удивлён.~ */ GOTO 72
  IF ~~ THEN REPLY #45778 /* ~Я здесь за наградой, которую ты обещал мне. Если бы я не пришёл, я бы её не получил.~ */ GOTO 73
END

IF ~~ THEN BEGIN 72 // from: 71.2
  SAY #45779 /* ~Я же сказал, что ты получишь мои сокровища, если освободишь меня.~ */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45780 /* ~И ты хочешь сдержать своё обещание?~ */ EXTERN ~BDDYNAHJ~ 34
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45780 /* ~И ты хочешь сдержать своё обещание?~ */ GOTO 73
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #45781 /* ~Прости, я подозревал<PRO_HIMHER>, что ты не откровенен в своих намерениях.~ */ EXTERN ~BDSAFANJ~ 28
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #45781 /* ~Прости, я подозревал<PRO_HIMHER>, что ты не откровенен в своих намерениях.~ */ GOTO 73
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #45782 /* ~Я думаю, что ты врешь.~ */ EXTERN ~BDSAFANJ~ 28
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #45782 /* ~Я думаю, что ты врешь.~ */ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 71.1 71.3 72.1 72.3 72.5
  SAY #45783 /* ~Я не ссорился с тобой и не хочу начинать. Я достал сокровище из тайника в этой комнате и теперь отдаю его тебе. Возьми его, и я уйду отсюда.~ */
  IF ~~ THEN DO ~AddJournalEntry(61634,QUEST_DONE)
SetGlobal("BD_EXIT_DOPP","BD0117",2)
GiveGoldForce(250)
GiveItemCreate("rndtre08",LastTalkedToBy,0,0,0)
GiveItemCreate("rndtre08",LastTalkedToBy,0,0,0)
GiveItemCreate("rndtre08",LastTalkedToBy,0,0,0)
GiveItemCreate("rndwand",LastTalkedToBy,5,0,0)
~ EXIT
END

IF WEIGHT #12 ~  AreaCheck("BD0117")
~ THEN BEGIN 74 // from:
  SAY #45784 /* ~Наша сделка завершена.~ */
  IF ~~ THEN REPLY #45785 /* ~Ты не похож на тех доппельгангеров, с которыми я раньше сталкивался.~ */ GOTO 75
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45786 /* ~И это будет сделано, если мы больше не будем пересекаться.~ */ EXTERN ~BDMINSCJ~ 31
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45786 /* ~И это будет сделано, если мы больше не будем пересекаться.~ */ GOTO 77
  IF ~~ THEN REPLY #45787 /* ~Так и будет, как только я положу конец твоему жалкому существованию.~ */ GOTO 76
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #45788 /* ~Ты многого не знаешь. Мы не все одинаковы в отношениях или вере. Как и представители твоего рода, <PRO_RACE>, мы - разные, и каждый из нас индивидуум. Имей это в виду, когда в следующий раз встретишь кого-то из моего рода... или любое разумное существо, которое ты считаешь хуже себя.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 74.3
  SAY #45790 /* ~Я сделал всё, что обещал - и вот как ты отплатил мне? Да будет так!~ */
  IF ~~ THEN DO ~ReallyForceSpellRES("bdffdopp",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 74.2
  SAY #45791 /* ~Ты меня больше не увидишь, а если увидишь - не узнаешь. Прощай, герой Врат Балдура... и береги себя. Я слышал шёпот. Есть много людей, которые хотят видеть тебя мертвым... или того хуже.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
~ EXIT
END
