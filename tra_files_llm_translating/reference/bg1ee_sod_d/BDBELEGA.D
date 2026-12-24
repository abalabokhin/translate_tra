// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBELEGA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBELEGA~

IF ~  Global("bd_belegarm_first_time","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #70444 /* ~Приветствую, <CHARNAME>. Если тебе нужны припасы в дорогу, я могу помочь тебе... за разумную плату, разумеется.~ */
  IF ~~ THEN REPLY #70485 /* ~Приятно слышать. Я уверен, мы ещё поговорим.~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 14
  IF ~  !AreaCheck("bd4100")
Global("SDD303_BOTTLE","GLOBAL",1)
Global("SDD303","GLOBAL",1)
Global("SDD303_NOT_HELPING","LOCALS",0)
~ THEN REPLY #58069 /* ~У меня к тебе вопрос об этой бутылочке с зельем.~ */ GOTO 21
  IF ~~ THEN REPLY #50494 /* ~Дай мне посмотреть, что у тебя есть из оружия.~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #50495 /* ~Какая у тебя есть броня на продажу?~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #50496 /* ~Покажи мне свои свитки и зелья.~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #50497 /* ~У тебя есть какие-нибудь особенные магические предметы?~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #70486 /* ~Ты, наверное, шутишь. Ты хочешь, чтобы я заплатил за «честь» спасения города еще раз?~ */ DO ~SetGlobal("bd_belegarm_first_time","GLOBAL",1)
~ GOTO 4
END

IF ~  OR(2)
GlobalLT("bd_plot","global",395)
AreaCheck("bd4100")
~ THEN BEGIN 1 // from:
  SAY #40888 /* ~О, это ты. Тебе что-то нужно?~ */
  IF ~  !AreaCheck("bd4100")
Global("SDD303_BOTTLE","GLOBAL",1)
Global("SDD303","GLOBAL",1)
Global("SDD303_NOT_HELPING","LOCALS",0)
~ THEN REPLY #58069 /* ~У меня к тебе вопрос об этой бутылочке с зельем.~ */ GOTO 21
  IF ~  !AreaCheck("bd4100")
Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_belegram_story","global",1)
~ THEN REPLY #58070 /* ~Можно вопрос? Это твоя первая крупная военная кампания?~ */ GOTO 29
  IF ~  !AreaCheck("bd4100")
Global("bd_sdd328_luckycharm","GLOBAL",1)
PartyHasItem("BDMISC34")
~ THEN REPLY #58071 /* ~Рядовому Хельвдару нужна новая пара сапог из этой медвежьей шкуры.~ */ GOTO 15
  IF ~  !AreaCheck("bd4100")
OR(2)
Global("bd_sdd328_luckycharm","GLOBAL",2)
Global("bd_sdd328_ordinaryboots","GLOBAL",1)
GlobalTimerExpired("bd_sdd328_timer","locals")
~ THEN REPLY #58072 /* ~Эти сапоги уже готовы?~ */ GOTO 20
  IF ~~ THEN REPLY #50490 /* ~Мне нужно оружие.~ */ GOTO 6
  IF ~~ THEN REPLY #50493 /* ~Какая у тебя есть броня на продажу?~ */ GOTO 7
  IF ~~ THEN REPLY #50491 /* ~Покажи мне свои свитки и зелья.~ */ GOTO 8
  IF ~~ THEN REPLY #50492 /* ~У тебя есть какие-нибудь особенные магические предметы?~ */ GOTO 9
  IF ~  !AreaCheck("bd4100")
~ THEN REPLY #66848 /* ~У тебя имеются обо мне какие-то подозрения, сэр?~ */ GOTO 2
  IF ~  !AreaCheck("bd4100")
Global("bd_belegarm_plot","bd0101",1)
~ THEN REPLY #40889 /* ~Я ищу квартирмейстера.~ */ DO ~SetGlobal("bd_belegarm_plot","bd0101",2)
~ GOTO 11
  IF ~~ THEN REPLY #40891 /* ~Ничего, спасибо. Просто осматриваюсь.~ */ GOTO 14
END

IF ~~ THEN BEGIN 2 // from: 1.8
  SAY #66849 /* ~Вообще, да. Совет может думать, что солнце светит с твоей помощью, но я слышал слухи. Может, ты и герой, о котором поют барды. А может быть, ты был в сговоре с Саревоком.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #66850 /* ~Полагаю, время даст нам ответ на этот вопрос. До тех пор, пока это не произойдет, у меня есть приказ снабжать тебя — по крайней мере, пока у тебя есть деньги, чтобы платить.~ */
  IF ~~ THEN REPLY #66851 /* ~А что у тебя за снаряжение?~ */ GOTO 5
  IF ~~ THEN REPLY #66852 /* ~Деньги? Это не торговая экспедиция. Я пытаюсь спасти Врата Балдура.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.6 3.1
  SAY #66853 /* ~У меня есть всё необходимое для солдат. Ты тут не один. Вступи в Пламенный Кулак, и ты получишь снаряжение бесплатно. В противном случае, ты должен заплатить мне немного золота.~ */
  IF ~~ THEN REPLY #66854 /* ~А что у тебя за снаряжение?~ */ GOTO 5
  IF ~~ THEN REPLY #66855 /* ~В таком случае не беспокойся. Я пойду дальше.~ */ GOTO 14
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0 15.4 21.3 29.12
  SAY #40892 /* ~Что ты ищешь?~ */
  IF ~~ THEN REPLY #50494 /* ~Дай мне посмотреть, что у тебя есть из оружия.~ */ GOTO 6
  IF ~~ THEN REPLY #50495 /* ~Какая у тебя есть броня на продажу?~ */ GOTO 7
  IF ~~ THEN REPLY #50496 /* ~Покажи мне свои свитки и зелья.~ */ GOTO 8
  IF ~~ THEN REPLY #50497 /* ~У тебя есть какие-нибудь особенные магические предметы?~ */ GOTO 9
  IF ~~ THEN REPLY #50498 /* ~На данный момент ничего. Но спасибо.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.4 5.0 11.0
  SAY #50499 /* ~Оружие - это, в основном, то, что у меня есть. Инструменты насилия и убийства, если ты это ищешь.~ */
  IF ~~ THEN DO ~StartStore("bdbelega",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 1.5 5.1 11.1
  SAY #50500 /* ~Да, вот. Это то, что у меня хранится.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg2",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.4 1.6 5.2 11.2
  SAY #50501 /* ~Вот, посмотри.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg3",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.5 1.7 5.3 11.3
  SAY #50502 /* ~Я, возможно, смогу помочь тебе. Взгляни на это.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg4",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.4
  SAY #50503 /* ~Я делаю только то, что должен. Если тебе понадобится что-нибудь ещё, я буду здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.9
  SAY #40893 /* ~Тебе повезло: он перед тобой. Еще что-нибудь нужно?~ */
  IF ~~ THEN REPLY #55713 /* ~Да. Меня интересует оружие.~ */ GOTO 6
  IF ~~ THEN REPLY #55714 /* ~Покажи, какая у тебя есть броня на продажу.~ */ GOTO 7
  IF ~~ THEN REPLY #55715 /* ~У тебя есть какие-нибудь магические вещи: зелья, свитки и тому подобное?~ */ GOTO 8
  IF ~~ THEN REPLY #55716 /* ~У тебя есть какие-то особенные предметы для продажи? Я бы хотел их посмотреть.~ */ GOTO 9
  IF ~~ THEN REPLY #40895 /* ~Нет, спасибо, всё в порядке.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from:
  SAY #40896 /* ~Смотри, но осторожно... Если что-то сломаешь, придется купить.~ */
  IF ~~ THEN DO ~StartStore("bdbelega",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.4
  SAY #40897 /* ~Я вижу, что ты в порядке, но тебе что-нибудь нужно? Нет? Хорошо. Если тебе что-то понадобится по пути на север, дайте мне знать, и я сделаю всё, что могу для тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 0.0 1.10 4.1 15.5 21.4 29.13
  SAY #40898 /* ~Если тебе что-нибудь нужно во время путешествия в Драконье Копье, найди меня, и я посмотрю, что смогу сделать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 1.2
  SAY #51350 /* ~Да неужели? Ему НУЖНЫ новые ботинки или он ХОЧЕТ новые ботинки?~ */
  IF ~~ THEN REPLY #51351 /* ~Они нужные ему. Он считает, что без талисмана он погибнет в битве.~ */ GOTO 16
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #51352 /* ~Он уверен, что без этих ботинок, он погибнет в бою. Такой настрой повлияет на его способность сражаться. Это даже может привести к гибели других.~ */ GOTO 16
  IF ~~ THEN REPLY #51353 /* ~Он хочет их. Я хочу, чтобы ты сделал их для него. Сделай для нас троих любезность и дай нам двум то, что мы хотим.~ */ GOTO 16
  IF ~~ THEN REPLY #51354 /* ~Какая разница? Он солдат, а ты интендант. Сделай ботинки.~ */ GOTO 16
  IF ~~ THEN REPLY #60289 /* ~Дай мне немного подумать над этим. А пока покажи, что у тебя есть.~ */ GOTO 5
  IF ~~ THEN REPLY #60290 /* ~Вернусь, когда узнаю. Счастливо.~ */ GOTO 14
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2 15.3
  SAY #51355 /* ~Ладно ладно. На это уйдёт целый день. Я не понимаю, почему он не может пользоваться той ДРУГОЙ хорошо сделанной парой.~ */
  IF ~~ THEN REPLY #51356 /* ~Постой, у тебя есть готовые новые ботинки? Могу я получить пару для него и эксклюзивные для себя?~ */ DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",2)
TakePartyItem("BDMISC34")
SetGlobalTimer("bd_sdd328_timer","locals",ONE_DAY)
~ GOTO 18
  IF ~~ THEN REPLY #51357 /* ~Суеверие не подчиняется логике.~ */ DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",2)
TakePartyItem("BDMISC34")
SetGlobalTimer("bd_sdd328_timer","locals",ONE_DAY)
~ GOTO 17
  IF ~~ THEN REPLY #51358 /* ~Спасибо. Я вернусь через день.~ */ DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",2)
TakePartyItem("BDMISC34")
SetGlobalTimer("bd_sdd328_timer","locals",ONE_DAY)
~ GOTO 19
  IF ~~ THEN REPLY #51359 /* ~Сделай их хорошо. Я хочу получить хорошую награду за них.~ */ DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",2)
TakePartyItem("BDMISC34")
SetGlobalTimer("bd_sdd328_timer","locals",ONE_DAY)
~ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #67130 /* ~Полагаю, этого достаточно. Хорошо, я посмотрю, что можно сделать. Дай мне день, чтобы поработать над ними и возвращайся.~ */
  IF ~~ THEN DO ~AddJournalEntry(67131,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #51360 /* ~Конечно. Они свободны для солдат, кто НУЖДАЕТСЯ в них. Меня не волнует, что ты делаешь с новыми, когда они закончены.~ */
  IF ~~ THEN REPLY #51361 /* ~Спасибо, я возьму пару обычных ботинок.~ */ DO ~GiveItemCreate("BDMISC35",Player1,0,0,0)
SetGlobal("bd_sdd328_ordinaryboots","GLOBAL",1)
~ GOTO 19
  IF ~~ THEN REPLY #51362 /* ~На самом деле, мне не нужна пара обычных ботинок.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 16.2 16.3 18.0 18.1
  SAY #51363 /* ~Теперь ты доволен? Теперь уходи! Дай мне работать!~ */
  IF ~~ THEN DO ~AddJournalEntry(67131,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.3
  SAY #51364 /* ~Вот они. А также хорошая пара ботинок. За это же время я мог сделать три обычные пары, но нет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",3)
SetGlobal("bd_sdd328_ordinaryboots","GLOBAL",2)
GiveItemCreate("BDMISC36",Player1,0,0,0)
AddJournalEntry(61509,QUEST)
~ EXIT
  IF ~  GlobalGT("bd_sdd328_luckycharm","GLOBAL",3)
~ THEN DO ~SetGlobal("bd_sdd328_ordinaryboots","GLOBAL",2)
GiveItemCreate("BDMISC36",Player1,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 0.1 1.0
  SAY #48520 /* ~Флакон? Флакон? Я пытаюсь координировать поставки для сотни отрядов и ты спрашиваешь меня о флаконе? Серьёзно?~ */
  IF ~  OR(2)
Class(Player1,MAGE_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #48522 /* ~Этот флакон может привести меня к мощному заклинанию, которое мы можем использовать, чтобы уничтожить наших врагов. Мне нужно узнать больше о нём.~ */ GOTO 24
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #48523 /* ~Это займёт всего лишь минуту. Ты можешь мне рассказать что-то об этом флаконе? Находка его владельца может оказать значительное влияние на наши усилия против Освободительного похода.~ */ GOTO 24
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #48523 /* ~Это займёт всего лишь минуту. Ты можешь мне рассказать что-то об этом флаконе? Находка его владельца может оказать значительное влияние на наши усилия против Освободительного похода.~ */ GOTO 22
  IF ~~ THEN REPLY #60285 /* ~Могу я хотя бы что-то купить у тебя?~ */ GOTO 5
  IF ~~ THEN REPLY #60286 /* ~Ну, тогда я пойду.~ */ GOTO 14
END

IF ~~ THEN BEGIN 22 // from: 21.2
  SAY #48526 /* ~Не надо на меня кричать. Совет считает, что ты важная персона, но я думаю, что тебе не повезло. До меня дошли слухи, я знаю, что говорят о тебе...~ */
  IF ~  Global("bd_sdd302_uncommon_cold","global",3)
~ THEN REPLY #48527 /* ~Я много сделал для коалиции. Я помог Досе исцелить больных солдат - это ничего не значит?~ */ GOTO 25
  IF ~  OR(3)
CheckStatGT(Player1,15,STR)
Kit(Player1,Blackguard)
Race(Player1,HALFORC)
~ THEN REPLY #48528 /* ~Помоги мне с этим флаконом, или я покажу тебе, насколько тебе может не повезти.~ */ GOTO 28
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #48529 /* ~Я не собираюсь угрожать тебе, Белегарм, я просто буду говорить искренне и от души. Я пытаюсь делать так, как лучше всем в этом лагере. И я бы не стал тратить твоё время впустую, если бы не искренне верил, что ты мог бы помочь мне в этом.~ */ GOTO 24
  IF ~~ THEN REPLY #48530 /* ~Мне никак не удастся переубедить тебя?~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.3
  SAY #48531 /* ~Нет. Теперь я возвращаюсь к работе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.0 21.1 22.2
  SAY #48532 /* ~Хорошо. Если это так важно, позволь мне взглянуть на этот невероятно важный флакон...~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 22.0
  SAY #48533 /* ~Дося что-то упоминала об этом, теперь, когда я подумал об этом. Хорошо, я могу уделить минутку. Позволь мне взглянуть на флакон.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0
  SAY #48534 /* ~Я узнаю эту форму. Дворф Хельвдар, который охраняет северную баррикаду лагеря - держит все свои зелья в таких странных флаконах.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #48538 /* ~Теперь прошу прощения, мне действительно нужно вернуться к работе.~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_BOTTLE","GLOBAL",2)
AddJournalEntry(58634,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 22.1
  SAY #48540 /* ~Я знал, что ты из жестоких. Тьма витает в твоих глазах. Нет, я не буду помогать тебе. Иди своей дорогой.~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_NOT_HELPING","LOCALS",1)
AddJournalEntry(61864,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 1.1
  SAY #51066 /* ~Ты понимаешь, что я самая занятая персона в этом лагере, не так ли? У меня нет времени на болтовню.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51067 /* ~Стражница Туэджд полагает, что я должен узнать больше о тех, кто сражается с Сияющей Леди. Я обещаю, что не займу у тебя много твоего времени.~ */ GOTO 31
  IF ~  CheckStatLT(Player1,14,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51067 /* ~Стражница Туэджд полагает, что я должен узнать больше о тех, кто сражается с Сияющей Леди. Я обещаю, что не займу у тебя много твоего времени.~ */ GOTO 30
  IF ~  Race(Player1,ELF)
~ THEN REPLY #51067 /* ~Стражница Туэджд полагает, что я должен узнать больше о тех, кто сражается с Сияющей Леди. Я обещаю, что не займу у тебя много твоего времени.~ */ GOTO 32
  IF ~  Race(Player1,HALF_ELF)
~ THEN REPLY #51067 /* ~Стражница Туэджд полагает, что я должен узнать больше о тех, кто сражается с Сияющей Леди. Я обещаю, что не займу у тебя много твоего времени.~ */ GOTO 33
  IF ~  CheckStatGT(Player1,12,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51068 /* ~Я постараюсь быстро. Я просто хочу понять причины всех, почему они здесь.~ */ GOTO 31
  IF ~  CheckStatLT(Player1,13,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51068 /* ~Я постараюсь быстро. Я просто хочу понять причины всех, почему они здесь.~ */ GOTO 30
  IF ~  Race(Player1,ELF)
~ THEN REPLY #51068 /* ~Я постараюсь быстро. Я просто хочу понять причины всех, почему они здесь.~ */ GOTO 32
  IF ~  Race(Player1,HALF_ELF)
~ THEN REPLY #51068 /* ~Я постараюсь быстро. Я просто хочу понять причины всех, почему они здесь.~ */ GOTO 33
  IF ~  CheckStatGT(Player1,10,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51069 /* ~Чем скорее ты заговоришь со мной, тем скорее я уйду.~ */ GOTO 31
  IF ~  CheckStatLT(Player1,11,CHR)
!Race(Player1,ELF)
!Race(Player1,HALF_ELF)
~ THEN REPLY #51069 /* ~Чем скорее ты заговоришь со мной, тем скорее я уйду.~ */ GOTO 30
  IF ~  Race(Player1,ELF)
~ THEN REPLY #51069 /* ~Чем скорее ты заговоришь со мной, тем скорее я уйду.~ */ GOTO 32
  IF ~  Race(Player1,HALF_ELF)
~ THEN REPLY #51069 /* ~Чем скорее ты заговоришь со мной, тем скорее я уйду.~ */ GOTO 33
  IF ~~ THEN REPLY #60287 /* ~В таком случае могу я что-то купить у тебя?~ */ GOTO 5
  IF ~~ THEN REPLY #60288 /* ~Я, пожалуй, пойду.~ */ GOTO 14
END

IF ~~ THEN BEGIN 30 // from: 29.1 29.5 29.9
  SAY #51070 /* ~Не-а. Нет, так не пойдёт. Возвращайся, когда всё уляжется. Скажем, в этот же день, но через год. Плюс-минус дней десять.~ */
  IF ~~ THEN DO ~SetGlobal("bd_belegram_story","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.0 29.4 29.8
  SAY #51071 /* ~Хорошо. Если ты потом отвяжешься, задавай свои вопросы.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 29.2 29.6 29.10
  SAY #51072 /* ~Ладно, хорошо. Так как ты эльф, полагаю, я могу уделить тебе несколько секунд.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 29.3 29.7 29.11
  SAY #51073 /* ~Хорошо. Полагаю, раз ты полуэльф, у меня найдётся на тебя несколько минут.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 31.0 32.0 33.0
  SAY #51074 /* ~Что ты хочешь узнать? Живее!~ */
  IF ~~ THEN REPLY #51075 /* ~Ты сказал, что был самой занятой персоной в лагере?~ */ GOTO 35
  IF ~~ THEN REPLY #51076 /* ~Что заставило тебя присоединиться к этой коалиции?~ */ GOTO 36
  IF ~~ THEN REPLY #51077 /* ~Это самая крупная битва, которую ты когда-либо снабжал?~ */ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 34.0 36.0 37.0
  SAY #51078 /* ~Есть сомнения? Войскам нужно оружие. Им нужна провизия, свежая вода, одежда, тёплая обувь, одеяла и спальные мешки! Да эта экспедиция и мили бы без меня не продержалась за стенами Врат Балдура.~ */
  IF ~~ THEN REPLY #51079 /* ~Что тебя заставило присоединиться к этим усилиям? Ты добровольно, или тебе приказали явиться?~ */ GOTO 36
  IF ~~ THEN REPLY #51080 /* ~Это самая крупная битва, которую ты когда-либо снабжал?~ */ GOTO 37
  IF ~~ THEN REPLY #51081 /* ~Спасибо, что ответил на мои вопросы.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 34.1 35.0 37.1
  SAY #51082 /* ~Раньше я снабжал маленькие стычки Пламенного Кулака и я горд тем, что являюсь гражданином Врат Балдура. Когда они ПОПРОСИЛИ мне прийти, я сразу же согласился.~ */
  IF ~~ THEN REPLY #51083 /* ~И у тебя много работы?~ */ GOTO 35
  IF ~~ THEN REPLY #51080 /* ~Это самая крупная битва, которую ты когда-либо снабжал?~ */ GOTO 37
  IF ~~ THEN REPLY #58677 /* ~Как и я. Большое спасибо за ответы на мои вопросы.~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 34.2 35.1 36.1
  SAY #51087 /* ~На сегодняшний день. Организация, которая требуется для поддержания этой операции, является ошеломляющим. Я не могу представить, как они справлялись с этим во время последней Войны Драконьего Копья.~ */
  IF ~~ THEN REPLY #51088 /* ~Ты говорил, что ты один из самых занятых людей в лагере?~ */ GOTO 35
  IF ~~ THEN REPLY #51089 /* ~Что заставило тебя присоединиться к этой коалиции?~ */ GOTO 36
  IF ~~ THEN REPLY #58678 /* ~Спасибо, что ответил на мои вопросы, интендант. Я высоко ценю это.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 35.2 36.2 37.2
  SAY #51091 /* ~Хе. Приятно поговорить о чём-то другом, кроме как, сколько клопов на рулон считается приемлемым. Если бы у меня было время, я бы рассказал тебе о Войне Драконьего Копья. Изверги извергаются из замка! Городская стража Вотердипа и Пламенный Кулак сражаются плечом к плечу!~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #51093 /* ~Затем выплеснулись дьяволы, рвали и метали всё на своём пути до Даггерфорда! Я слегка помешан на истории. Возможно, я смогу помочь им в этом начинание. Теперь мне нужно вернуться к работе. Удачи тебе.~ */
  IF ~~ THEN DO ~SetGlobal("bd_belegram_story","global",1)
AddJournalEntry(61454,QUEST)
AddJournalEntry(66970,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd326_heard_stories","bd3000",2)
~ THEN DO ~SetGlobal("bd_belegram_story","global",1)
IncrementGlobal("bd_sdd326_heard_stories","bd3000",1)
AddJournalEntry(61454,QUEST)
~ EXIT
END

IF ~  Global("bd_plot","global",395)
Global("bd_mdd1105za","locals",0)
~ THEN BEGIN 40 // from:
  SAY #60817 /* ~Да! А что теперь?~ */
  IF ~  Global("bd_wtf_happened_here","locals",0)
~ THEN REPLY #60818 /* ~Белегарм, ты знаешь, что здесь происходит?~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
SetGlobal("bd_wtf_happened_here","locals",1)
~ GOTO 41
  IF ~~ THEN REPLY #60819 /* ~Мне требуется лечение.~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 48
  IF ~~ THEN REPLY #60820 /* ~У тебя ещё остались снадобья?~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 43
  IF ~~ THEN REPLY #60821 /* ~Какую броню ты можешь мне предложить?~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 44
  IF ~~ THEN REPLY #60822 /* ~Оружие. Я мог бы кое-что использовать.~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 45
  IF ~~ THEN REPLY #60823 /* ~Если у тебя есть какие-нибудь магические вещи или свитки, возможно, я смог бы найти им применение.~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 43
  IF ~~ THEN REPLY #60824 /* ~В предстоящей битве мне нужно преимущество перед врагом. Что я могу взять из особых вещей?~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 46
  IF ~~ THEN REPLY #60825 /* ~Ничего. Продолжайте заниматься своими делами.~ */ DO ~SetGlobal("bd_mdd1105za","locals",1)
~ GOTO 49
END

IF ~~ THEN BEGIN 41 // from: 40.0 47.0
  SAY #60826 /* ~О, я знаю, что происходит. Каэлар решила так или иначе прекратить осаду. У освободителей есть дракон, чтобы поджечь лагерь. И пока мы следили за Драконьим Копьём, огненные гиганты-ходячие мертвецы напали на нас с юга. Ты убил Каэлар, а её приспешники в порыве мести атаковали лагерь.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #60827 /* ~От проходящих мимо солдат я слышал так много о том, что случилось, а за последний час мимо меня прошла ЦЕЛАЯ ТОЛПА солдат. Итак, чем я могу тебе помочь?~ */
  IF ~~ THEN REPLY #60828 /* ~Мне требуется лечение.~ */ GOTO 48
  IF ~~ THEN REPLY #60829 /* ~Какие у тебя есть снадобья?~ */ GOTO 43
  IF ~~ THEN REPLY #60830 /* ~Какое оружие ты можешь мне предложить?~ */ GOTO 45
  IF ~~ THEN REPLY #60831 /* ~Ты мог бы дать мне какую-нибудь броню, которая не спадала бы с моих плеч.~ */ GOTO 44
  IF ~~ THEN REPLY #60832 /* ~Я мог бы использовать магию.~ */ GOTO 43
  IF ~~ THEN REPLY #60833 /* ~Да. У тебя есть какие-нибудь необычные предметы, которые я мог бы использовать против наших врагов?~ */ GOTO 46
  IF ~~ THEN REPLY #60834 /* ~Похоже, ты занят. Занимайся своими делами. Счастливо.~ */ GOTO 49
END

IF ~~ THEN BEGIN 43 // from: 40.2 40.5 42.1 42.4 47.2 47.5 48.1 48.4
  SAY #60835 /* ~Посмотрим, что у меня есть.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg3",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 40.3 42.3 47.4 48.3
  SAY #60835 /* ~Посмотрим, что у меня есть.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg2",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 40.4 42.2 47.3 48.2
  SAY #60835 /* ~Посмотрим, что у меня есть.~ */
  IF ~~ THEN DO ~StartStore("bdbelega",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 40.6 42.5 47.6 48.5
  SAY #60835 /* ~Посмотрим, что у меня есть.~ */
  IF ~~ THEN DO ~StartStore("bdbeleg4",LastTalkedToBy)
~ EXIT
END

IF ~  Global("bd_plot","global",395)
~ THEN BEGIN 47 // from:
  SAY #60836 /* ~Что-то ещё?~ */
  IF ~  Global("bd_wtf_happened_here","locals",0)
~ THEN REPLY #60818 /* ~Белегарм, ты знаешь, что здесь происходит?~ */ DO ~SetGlobal("bd_wtf_happened_here","locals",1)
~ GOTO 41
  IF ~~ THEN REPLY #60837 /* ~Мне требуется лечение.~ */ GOTO 48
  IF ~~ THEN REPLY #60838 /* ~Какие у тебя есть снадобья?~ */ GOTO 43
  IF ~~ THEN REPLY #60839 /* ~Какое оружие ты можешь мне предложить?~ */ GOTO 45
  IF ~~ THEN REPLY #60840 /* ~Ты мог бы дать мне какую-нибудь броню, которая не спадала бы с моих плеч.~ */ GOTO 44
  IF ~~ THEN REPLY #60841 /* ~Я мог бы использовать магию.~ */ GOTO 43
  IF ~~ THEN REPLY #60842 /* ~Да. У тебя есть какие-нибудь необычные предметы, которые я мог бы использовать против наших врагов?~ */ GOTO 46
  IF ~~ THEN REPLY #60843 /* ~Этого хватит. Прощай, Белегарм.~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 40.1 42.0 47.1
  SAY #60844 /* ~В последнее время я не видел Мижену... Должно быть, у меня ещё остались лечебные снадобья, я точно не знаю - нужно проверить.~ */
  IF ~  !Alignment(Player1,MASK_EVIL)
~ THEN REPLY #60845 /* ~Что ж, попробую. Спасибо.~ */ GOTO 49
  IF ~~ THEN REPLY #60846 /* ~Посмотрим, какие у тебя есть снадобья.~ */ GOTO 43
  IF ~~ THEN REPLY #60847 /* ~Что у тебя есть из оружия?~ */ GOTO 45
  IF ~~ THEN REPLY #60848 /* ~Мне нужна броня и желательно такая, которая не будет спадать с плеч.~ */ GOTO 44
  IF ~~ THEN REPLY #60849 /* ~Тогда неважно. Что у тебя есть из магических предметов?~ */ GOTO 43
  IF ~~ THEN REPLY #60850 /* ~У тебя есть какие-нибудь необычные предметы, которые я мог бы использовать против наших врагов?~ */ GOTO 46
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN REPLY #60851 /* ~Тогда ты для меня бесполезен. Помоги этому сброду, а я позабочусь о себе сам.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 40.7 42.6 47.7 48.0 48.6
  SAY #60852 /* ~Будь осторожен там. Удачи.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedTo(0)
~ THEN BEGIN 50 // from:
  SAY #65641 /* ~Привет. Хорошая работа с Каэлар и порталом, и, знаешь... Адом и всё такое. Кулак не смог бы победить Освободительный поход без тебя.~ */
  IF ~~ THEN REPLY #70462 /* ~Мне нужно оружие.~ */ DO ~StartStore("bdbelega",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70463 /* ~У тебя есть броня?~ */ DO ~StartStore("bdbeleg2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70464 /* ~У тебя есть какие-нибудь свитки или зелья на продажу?~ */ DO ~StartStore("bdbeleg3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70465 /* ~Я хотел бы взглянуть на волшебные предметы, которые у тебя есть.~ */ DO ~StartStore("bdbeleg4",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70466 /* ~Сейчас я не могу говорить с тобой.~ */ GOTO 52
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedToGT(0)
~ THEN BEGIN 51 // from:
  SAY #65642 /* ~Да, да, что ты хочешь теперь?~ */
  IF ~~ THEN REPLY #70467 /* ~Мне нужно оружие. Что у тебя есть?~ */ DO ~StartStore("bdbelega",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70468 /* ~Волшебные товары - зелья, свитки и им подобное.~ */ DO ~StartStore("bdbeleg3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #70469 /* ~У тебя есть что-нибудь особенное на продажу? Если да, я хотел бы взглянуть.~ */ DO ~StartStore("bdbeleg4",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #50493 /* ~Какая у тебя есть броня на продажу?~ */ DO ~StartStore("bdbeleg2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #60286 /* ~Ну, тогда я пойду.~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 50.4 51.4
  SAY #70470 /* ~Прощай. Радуйся тому, что оставляет <DAYNIGHTALL>.~ */
  IF ~~ THEN EXIT
END
