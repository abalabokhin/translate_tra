// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1000.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1000~

IF ~  OR(2)
GlobalGT("bd_plot","global",28)
Dead("bdkorlas")
AreaCheck("bd0120")
~ THEN BEGIN 0 // from:
  SAY #64143 /* ~Задача выполнена. Было честью принимать в этом участие. Да пребудет с тобой Латандер.~ */
  IF ~~ THEN REPLY #69734 /* ~Я требую ваших услуг, прежде чем покину это место.~ */ GOTO 3
  IF ~~ THEN REPLY #69735 /* ~Я собираюсь исследовать гробницу дальше, пока мы не ушли.~ */ GOTO 1
  IF ~~ THEN REPLY #69736 /* ~Спасибо. Я готов<PRO_HIMHER> вернуться в Дворец Герцогов.~ */ EXTERN ~BDIMOEN~ 35
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #69737 /* ~Очень хорошо. Поговори с любым из нас, когда будешь готов<PRO_HIMHER> уйти.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #64136 /* ~Да хранит тебя Владыка Утра, <PRO_LADYLORD>. Чем я могу быть полезна?~ */
  IF ~~ THEN REPLY #64137 /* ~Мне нужно лечение.~ */ GOTO 3
  IF ~  !Kit(Player1,GODLATHANDER)
~ THEN REPLY #64814 /* ~Можешь дать совет по борьбе с нежитью?~ */ GOTO 4
  IF ~  Kit(Player1,GODLATHANDER)
~ THEN REPLY #66927 /* ~Пусть Латандер присматривает и за тобой, сестра. Мне нужен совет по борьбе с нежитью.~ */ GOTO 4
  IF ~~ THEN REPLY #64138 /* ~Сейчас ничего не нужно.~ */ GOTO 13
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0 10.0
  SAY #64139 /* ~Я могу исцелить, а также предложить несколько зелий и свитков, за небольшую плату.~ */
  IF ~~ THEN DO ~StartStore("bdff1000",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.2
  SAY #64815 /* ~Малая нежить - неразумные существа, которые слепо подчиняются своему хозяину. Холод и яд не вредят им, но магический огонь обычно против них работает хорошо.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #64816 /* ~Существует три основных типа нежити: скелетные, трупные и призрачные. О какой категории ты бы хотел узнать подробнее?~ */
  IF ~~ THEN REPLY #64817 /* ~Расскажи мне о скелетной нежити.~ */ GOTO 7
  IF ~~ THEN REPLY #64818 /* ~Я хотел бы узнать больше о трупной нежити.~ */ GOTO 9
  IF ~~ THEN REPLY #64819 /* ~Призрачная нежить - что ты можешь сказать о ней?~ */ GOTO 11
  IF ~~ THEN REPLY #64820 /* ~Мне достаточно информации.~ */ GOTO 13
END

IF ~~ THEN BEGIN 6 // from: 8.0 10.1 12.0
  SAY #64821 /* ~Рассказать тебе что-то ещё о нежити?~ */
  IF ~~ THEN REPLY #64817 /* ~Расскажи мне о скелетной нежити.~ */ GOTO 7
  IF ~~ THEN REPLY #64818 /* ~Я хотел бы узнать больше о трупной нежити.~ */ GOTO 9
  IF ~~ THEN REPLY #64819 /* ~Призрачная нежить - что ты можешь сказать о ней?~ */ GOTO 11
  IF ~~ THEN REPLY #64820 /* ~Мне достаточно информации.~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #64822 /* ~Скелетная нежить самая распространённая. Они опасны, но их физическая непрочность делает их уязвимее других типов мертвецов.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #64823 /* ~Мечи, копья и стрелы наносят им мало вреда. Смени рубящее и колющее оружие на молот и булаву, или любое с плоским краем, чтобы вернуть их в могилу.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 5.1 6.1
  SAY #64824 /* ~Трупная нежить включает в себя гулей, зомби и других существ. Держись на расстоянии от них. Они обычно медленные, но очень сильные, и их прикосновение вытягивает жизнь из жертв.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #64825 /* ~Их атаки часто распространяют болезнь или вызывают паралич. Я могу тебе предложить несколько зелий и свитков, которые помогают облегчить или устранить эти эффекты.~ */
  IF ~~ THEN REPLY #64826 /* ~Это будет полезно. Покажи мне, что у тебя есть.~ */ GOTO 3
  IF ~~ THEN REPLY #64827 /* ~Я хочу услышать больше о нежити.~ */ GOTO 6
  IF ~~ THEN REPLY #64828 /* ~Сейчас мне ничего не нужно.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 5.2 6.2
  SAY #64829 /* ~Призрачная нежить - самая опасная. Они хитрые и сильные, и только магическое оружие или заклинания могут нанести им вред.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #64830 /* ~Многие из них также обладают способностью к магии. Привидения, тени и призраки - всё это призрачная нежить.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 2.3 5.3 6.3 10.2
  SAY #64140 /* ~Продолжим путь?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #45945 /* ~Ты знаешь, что случилось здесь,<CHARNAME>. Пламенный Клак считает, что последняя союзница Саревока, Корлаз, скрывается в этой гробнице. Совет Четверых хочет, чтобы с ней разобрались.~ */
  IF ~~ THEN DO ~AddJournalEntry(56379,QUEST)
~ EXTERN ~BDIMOEN~ 43
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(56380,QUEST)
~ EXTERN ~BDIMOEN~ 43
END

IF ~~ THEN BEGIN 15 // from:
  SAY #45968 /* ~Ты знаешь, что случилось здесь,<CHARNAME>. Пламенный Клак считает, что последняя союзница Саревока, Корлаз, скрывается в этой гробнице. Совет Четверых хочет, чтобы с ней разобрались.~ */
  IF ~~ THEN DO ~AddJournalEntry(56379,QUEST)
~ EXTERN ~BDIMOEN~ 43
  IF ~  IsValidForPartyDialogue("Ajantis")
~ THEN DO ~AddJournalEntry(56379,QUEST)
~ EXTERN ~BDAJANTJ~ 0
  IF ~  !IsValidForPartyDialogue("Ajantis")
Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(56380,QUEST)
~ EXTERN ~BDIMOEN~ 43
  IF ~  IsValidForPartyDialogue("Ajantis")
Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(56380,QUEST)
~ EXTERN ~BDAJANTJ~ 0
END

IF ~  False()
!Dead("BDKORLAS")
GlobalLT("bd_plot","global",29)
~ THEN BEGIN 16 // from:
  SAY #55674 /* ~Ты знаешь задачу. Найти Корлаз и её слуг и разделаться с ними, так или иначе.~ */
  IF ~~ THEN REPLY #60684 /* ~Приспешников Саревока настигнет правосудие. Даю слово.~ */ GOTO 17
  IF ~~ THEN REPLY #55675 /* ~Да, правильно. Увидимся.~ */ GOTO 17
  IF ~  Global("bd_sent_effy_to_ff","bd0120",1)
~ THEN REPLY #46217 /* ~Я послал молодую девчушку, которую нашёл в гробнице, в твоём направлении. Она добралась сюда?~ */ DO ~SetGlobal("bd_sent_effy_to_ff","bd0120",2)
~ GOTO 22
  IF ~~ THEN REPLY #55676 /* ~Мне нужно лечение.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #55677 /* ~Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.3
  SAY #55678 /* ~Сделаю всё, что смогу.~ */
  IF ~~ THEN DO ~StartStore("bdff1000",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #59609 /* ~А Корлаз?~ */
  IF ~~ THEN REPLY #59610 /* ~Она поплатилась за свою подлость.~ */ GOTO 21
  IF ~~ THEN REPLY #59611 /* ~Мертва, как и подменыш.~ */ GOTO 21
  IF ~~ THEN REPLY #59612 /* ~Я убил её, как и её хозяина - с улыбкой на лице.~ */ GOTO 21
END

IF ~  False()
OR(2)
Dead("BDKORLAS")
GlobalGT("bd_plot","global",28)
GlobalLT("bd_plot","global",35)
~ THEN BEGIN 20 // from:
  SAY #46214 /* ~Закончено?~ */
  IF ~  Dead("BDKORLAS")
~ THEN REPLY #46215 /* ~Корлаз мертва.~ */ DO ~SetGlobal("bd_plot","global",35)
~ GOTO 21
  IF ~  !Dead("BDKORLAS")
GlobalGT("bd_plot","global",28)
!Allegiance("bdkorlas",ENEMY)
Range("bdkorlas",30)
~ THEN REPLY #46216 /* ~Спроси у мага. Но Корлаз! Здесь всё?~ */ DO ~SetGlobal("bd_plot","global",35)
~ EXTERN ~BDKORLAS~ 17
  IF ~  Global("bd_sent_effy_to_ff","bd0120",1)
~ THEN REPLY #46217 /* ~Я послал молодую девчушку, которую нашёл в гробнице, в твоём направлении. Она добралась сюда?~ */ DO ~SetGlobal("bd_sent_effy_to_ff","bd0120",2)
~ GOTO 22
  IF ~~ THEN REPLY #49468 /* ~Ещё нет. Когда буду, я тебе дам знать.~ */ GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.1 19.2 20.0 25.1
  SAY #46219 /* ~Корлаз была последним союзником Саревока. Его наследие превратилось в прах. Врата Балдура в неоплатном долгу перед тобой.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 22 // from: 16.2 20.2
  SAY #46223 /* ~Ребенок? Нет, мы ничего подобного не видели. ~ */
  IF ~  CheckStatGT(Player1,9,INT)
GlobalGT("bd_child_plot","bd0120",5)
~ THEN REPLY #46224 /* ~Я должен был понять это раньше. Должно быть, она была доппенгангером. Уже неважно.~ */ GOTO 23
  IF ~  IsValidForPartyDialogue("quayle")
~ THEN REPLY #46225 /* ~Ты не видел её? Как такое возможно?~ */ EXTERN ~BDQUAYLJ~ 1
  IF ~  !IsValidForPartyDialogue("quayle")
~ THEN REPLY #46225 /* ~Ты не видел её? Как такое возможно?~ */ GOTO 24
  IF ~  IsValidForPartyDialogue("quayle")
~ THEN REPLY #46226 /* ~Вы должны были видеть её. Другого пути отсюда нет.~ */ EXTERN ~BDQUAYLJ~ 2
  IF ~  !IsValidForPartyDialogue("quayle")
~ THEN REPLY #46226 /* ~Вы должны были видеть её. Другого пути отсюда нет.~ */ GOTO 24
  IF ~~ THEN REPLY #46227 /* ~Значит она потерялась или нашла собственный путь к побегу. В любом случае меня это не касается.~ */ GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #46228 /* ~Она была доппенгангер? Чертов Ад. Я ненавижу эти вещи.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.2 22.4
  SAY #46229 /* ~Я не могу точно сказать ничего, но то, что мы видели, был не ребёнок.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 22.5 23.0 24.0
  SAY #46230 /* ~Мы возвращаемся во Дворец Герцогов?~ */
  IF ~~ THEN REPLY #46231 /* ~Я продолжу осмотр тут.~ */ GOTO 27
  IF ~  Dead("BDKORLAS")
~ THEN REPLY #57790 /* ~Корлаз мертва. Мы сделали то, зачем пришли.~ */ DO ~SetGlobal("bd_plot","global",35)
~ GOTO 21
  IF ~  !Dead("BDKORLAS")
GlobalGT("bd_plot","global",28)
!Allegiance("bdkorlas",ENEMY)
Range("bdkorlas",30)
~ THEN REPLY #57791 /* ~Давайте посмотрим, что думает волшебница. Эй, Корлаз! Здесь уже всё?~ */ DO ~SetGlobal("bd_plot","global",35)
~ EXTERN ~BDKORLAS~ 17
END

IF ~~ THEN BEGIN 26 // from: 21.0
  SAY #46230 /* ~Мы возвращаемся во Дворец Герцогов?~ */
  IF ~~ THEN REPLY #46231 /* ~Я продолжу осмотр тут.~ */ GOTO 27
  IF ~~ THEN REPLY #46232 /* ~Хватит с меня этого места.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 20.3 25.0 26.0 30.2
  SAY #46233 /* ~Как пожелаешь. Когда будешь готов уйти отсюда, скажи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #46237 /* ~Как пожелаешь.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut00z",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 30.0 30.1
  SAY #46236 /* ~Хорошо. Улицы многолюдны и опасны сейчас, но уж лучше быть там, чем здесь.~ */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut00z",FALSE)
~ EXIT
END

IF ~  False()
GlobalGT("bd_plot","global",34)
AreaCheck("bd0120")
~ THEN BEGIN 30 // from:
  SAY #55696 /* ~Готов уйти сейчас?~ */
  IF ~~ THEN REPLY #55697 /* ~Да.~ */ DO ~SetGlobal("bd_plot","global",40)
~ GOTO 29
  IF ~~ THEN REPLY #55698 /* ~Чем быстрее, тем лучше.~ */ DO ~SetGlobal("bd_plot","global",40)
~ GOTO 29
  IF ~~ THEN REPLY #55699 /* ~Нет.~ */ GOTO 27
END
