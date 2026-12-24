// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJOSPIL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJOSPIL~

IF ~  Global("bd_jospil_depressed","BD0102",0)
~ THEN BEGIN 0 // from:
  SAY #44731 /* ~Дела плохи. Всё ужасно.~ */
  IF ~~ THEN REPLY #44732 /* ~Хорошего тебе дня.~ */ GOTO 1
  IF ~~ THEN REPLY #44733 /* ~Ужасно? Что?~ */ GOTO 1
  IF ~~ THEN REPLY #44734 /* ~Мне пора идти. Прощай.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44735 /* ~Я слишком подавлен, чтобы разговаривать прямо сейчас. Пожалуйста, дай мне минутку. Мне нужно прийти в себя.~ */
  IF ~~ THEN DO ~AddJournalEntry(61593,QUEST)
SetGlobal("bd_jospil_depressed","BD0102",1)
~ EXIT
END

IF ~  Global("bd_jospil_depressed","BD0102",1)
~ THEN BEGIN 2 // from:
  SAY #56536 /* ~Дела плохи. Ужасны. Это не может так продолжаться. Просто не может.~ */
  IF ~~ THEN REPLY #44732 /* ~Хорошего тебе дня.~ */ GOTO 3
  IF ~~ THEN REPLY #44733 /* ~Ужасно? Что?~ */ GOTO 4
  IF ~~ THEN REPLY #44734 /* ~Мне пора идти. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44736 /* ~День-то хороший?~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0
  SAY #44737 /* ~Сообщения приходят с каждым часом сейчас. В мире катастрофа. Дома горят, беженцы заполняют Врата Балдура и только богам известно, сколько ещё на подходе...~ */
  IF ~~ THEN REPLY #44738 /* ~Откуда эти сообщения приходят?~ */ GOTO 5
  IF ~~ THEN REPLY #44739 /* ~Кто поджигает дома?~ */ GOTO 12
  IF ~~ THEN REPLY #44740 /* ~Почему так много беженцев?~ */ GOTO 18
  IF ~~ THEN REPLY #44741 /* ~Ты ничего не рассказываешь мне нового. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 5 // from: 4.0 11.0
  SAY #44742 /* ~С севера. Освободительный поход Каэлар уже захватил замок Драконьего Копья. Бриджфорт вскоре падёт, если уже не пал.~ */
  IF ~~ THEN REPLY #44743 /* ~Замок Драконьего Копья?~ */ GOTO 6
  IF ~~ THEN REPLY #44744 /* ~Бриджфорт?~ */ GOTO 7
  IF ~  Global("bd_wah011","LOCALS",0)
~ THEN REPLY #44745 /* ~У меня есть ещё один вопрос.~ */ GOTO 8
  IF ~  Global("bd_wah011","LOCALS",1)
~ THEN REPLY #44745 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44746 /* ~У меня нет времени обсуждать это. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44746 /* ~У меня нет времени обсуждать это. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44746 /* ~У меня нет времени обсуждать это. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0
  SAY #44748 /* ~Искатель приключений Даэрос Драконье Копьё построил замок на краю Высоких Топей, на полпути между Вратами Балдура и Вотердипом. Он умер много лет назад; замок оставался руинами на протяжении многих лет, и только монстры и бандиты приближались к нему, пока Освободительный поход не сделал из него свою базу.~ */
  IF ~~ THEN REPLY #44749 /* ~Ты говорил о месте под названием Бриджфорт?~ */ GOTO 7
  IF ~  Global("bd_wah011","LOCALS",0)
~ THEN REPLY #44750 /* ~У меня есть ещё один вопрос.~ */ GOTO 8
  IF ~  Global("bd_wah011","LOCALS",1)
~ THEN REPLY #44750 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44751 /* ~Мне пора идти. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44751 /* ~Мне пора идти. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44751 /* ~Мне пора идти. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0
  SAY #44753 /* ~Да. Это поселение рядом с Мостом Боарескир. В Смутное время, Цирик и Баал сражались там друг с другом. С тех пор вода к западу от Бриджфорта стала грязной, ядовитой и непригодной для питья.~ */
  IF ~~ THEN REPLY #44754 /* ~Ты упомянул замок Драконьего Копья?~ */ GOTO 6
  IF ~  Global("bd_wah011","LOCALS",0)
~ THEN REPLY #44755 /* ~Есть кое-что ещё, о чём бы я спросил...~ */ GOTO 8
  IF ~  Global("bd_wah011","LOCALS",1)
~ THEN REPLY #44755 /* ~Есть кое-что ещё, о чём бы я спросил...~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44756 /* ~Мне пора идти. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44756 /* ~Мне пора идти. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44756 /* ~Мне пора идти. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.1 7.1
  SAY #44757 /* ~Говори. Это всё, что мы можем сделать, не так ли? Не можем остановить марш Освободительного похода, не можем остановить их от взятия Моста Боарескира. Беспомощные - именно такие мы.~ */
  IF ~~ THEN REPLY #44758 /* ~Герцоги призывают лучших и самых сильных, которых земля может предложить. Мы подавим Освободительный поход.~ */ DO ~SetGlobal("bd_wah011","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",1)
~ GOTO 10
  IF ~  Class(Player1,MONK)
~ THEN REPLY #44759 /* ~Считать себя беспомощными - это признать поражение до битвы. Верь в свои способности, и ты победишь.~ */ DO ~SetGlobal("bd_wah011","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 10
  IF ~~ THEN REPLY #44760 /* ~Сейчас кажется так. Я всё-таки надеюсь, что ситуация решится в нашу пользу.~ */ DO ~SetGlobal("bd_wah011","LOCALS",1)
~ GOTO 9
  IF ~~ THEN REPLY #44761 /* ~Такие мысли никому не помогут. Возьми себя в руки.~ */ DO ~SetGlobal("bd_wah011","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #44762 /* ~Время покажет... Тебе ещё что-нибудь нужно от меня? Информация...?~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1 8.3
  SAY #44763 /* ~Возможно, ты прав. Может быть, мы можем изменить ситуацию. Я могу ещё что-нибудь тебе рассказать...?~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 5.3 6.2 7.2 9.0 10.0 12.3 13.2 14.2 16.0 17.0 18.3 19.2 22.2 24.0
  SAY #44764 /* ~Что ещё тебе рассказать?~ */
  IF ~~ THEN REPLY #44765 /* ~Ты говорил, что приходят сообщения. Приходят откуда?~ */ GOTO 5
  IF ~~ THEN REPLY #44766 /* ~Кто несёт ответственность за хаос, который свирепствует на севере?~ */ GOTO 12
  IF ~~ THEN REPLY #44767 /* ~Почему так много беженцев?~ */ GOTO 18
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44768 /* ~Мне пора идти. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44768 /* ~Мне пора идти. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44768 /* ~Мне пора идти. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 12 // from: 4.1 11.1
  SAY #44769 /* ~Каэлар Аргент и её безумный Освободительный поход, конечно. Как они её называют...? Ах, да. Сияющая Леди.~ */
  IF ~~ THEN REPLY #44770 /* ~Как ты думаешь, что Каэлар надеется достичь с этим Освободительным походом?~ */ GOTO 13
  IF ~~ THEN REPLY #44771 /* ~Это всё что ты можешь рассказать мне о «Сияющей Леди»?~ */ GOTO 14
  IF ~  Global("bd_wah020","LOCALS",0)
~ THEN REPLY #44772 /* ~У меня есть ещё один вопрос.~ */ GOTO 15
  IF ~  Global("bd_wah020","LOCALS",1)
~ THEN REPLY #44772 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44773 /* ~Мне нужно идти, чтобы подготовиться к встрече с Сияющей Леди. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44773 /* ~Мне нужно идти, чтобы подготовиться к встрече с Сияющей Леди. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44773 /* ~Мне нужно идти, чтобы подготовиться к встрече с Сияющей Леди. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 13 // from: 12.0 14.0
  SAY #44775 /* ~Никто, кажется, не знает конечной цели, но какая бы она не была, она требует огромное количество народу - у Каэлар есть армия, которая движется по Побережью Меча, и она растёт. Она утверждает, что её последователи находятся под божественной защитой от всех, кто бросает им вызов. Безумие, вот что я скажу.~ */
  IF ~~ THEN REPLY #44776 /* ~Расскажи мне больше об этой Каэлар.~ */ GOTO 14
  IF ~  Global("bd_wah020","LOCALS",0)
~ THEN REPLY #44777 /* ~У меня есть ещё один вопрос.~ */ GOTO 15
  IF ~  Global("bd_wah020","LOCALS",1)
~ THEN REPLY #44777 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44778 /* ~Мне пора уходить. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44778 /* ~Мне пора уходить. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44778 /* ~Мне пора уходить. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 14 // from: 12.1 13.0
  SAY #44780 /* ~Она Аргент, семья, которая известна своим служением Латандеру, Владыке Утра. Большинство её предков были паладинами Ордена Астры. Некоторые говорят, что в её венах течёт божественная кровь. Она убедила своих последователей, что они смогут противостоять любым врагам и одержать победу.~ */
  IF ~~ THEN REPLY #44781 /* ~Напомни мне, из-за чего весь этот Освободительный поход.~ */ GOTO 13
  IF ~  Global("bd_wah020","LOCALS",0)
~ THEN REPLY #44782 /* ~У меня есть ещё один вопрос.~ */ GOTO 15
  IF ~  Global("bd_wah020","LOCALS",1)
~ THEN REPLY #44782 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44783 /* ~Мне пора уходить. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44783 /* ~Мне пора уходить. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44783 /* ~Мне пора уходить. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 15 // from: 12.2 13.1 14.1
  SAY #44784 /* ~Всё, что я слышу каждый день - это разговоры об Освободительном походе. Кто-то должен положить конец этим собакам, либо Вотердип или Врата Балдура. Меня тошнит от того, что они сделали.~ */
  IF ~~ THEN REPLY #44785 /* ~Возможно, Каэлар знает то, чего мы не знаем. Кто говорит, что Освободительный поход не делает что-то хорошее в этом мире?~ */ DO ~SetGlobal("bd_wah020","LOCALS",1)
~ GOTO 16
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #44786 /* ~Как священник, я знаю, что вера может быть очень могущественна и иногда ирроцианальна. Но я считаю, что мы можем повернуть эти заблудшие души от их госпожи.~ */ DO ~SetGlobal("bd_wah020","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 17
  IF ~~ THEN REPLY #44787 /* ~Переубедить тех, у кого есть цель, непросто, но я намерен спасти как можно больше душ.~ */ DO ~SetGlobal("bd_wah020","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 17
  IF ~~ THEN REPLY #44788 /* ~Они в лучшем случае - фанатики, а в худшем - глупцы. Мы должны покончить с Освободительным походом, прежде чем больше народу умрёт.~ */ DO ~SetGlobal("bd_wah020","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #44789 /* ~Лорды Вотердипа и Врат Балдура, вот кто. Они не позволят бесчинству Каэлар остаться безнаказанным.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 17 // from: 15.1 15.2 15.3
  SAY #44790 /* ~Кто-то должен повернуть их, для их же блага. Они маршируют на собственную погибель.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 18 // from: 4.2 11.2
  SAY #44791 /* ~Освободители наносят большой ущерб поселениям на севере.~ */
  IF ~~ THEN REPLY #44792 /* ~Какого рода ущерба?~ */ GOTO 19
  IF ~~ THEN REPLY #44793 /* ~Поселениям?~ */ GOTO 20
  IF ~  Global("bd_wah029","LOCALS",0)
~ THEN REPLY #44794 /* ~У меня есть ещё один вопрос.~ */ GOTO 23
  IF ~  Global("bd_wah029","LOCALS",1)
~ THEN REPLY #44794 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44795 /* ~Мне пора уходить. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44795 /* ~Мне пора уходить. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44795 /* ~Мне пора уходить. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 19 // from: 18.0 22.0
  SAY #44797 /* ~Во время марширования на юг, освободители требуют еду, оружие, и остальные предметы снабжения из поселений, которые попадаются у них на пути. Что не отдаётся добровольно, освободители забирают силой.~ */
  IF ~~ THEN REPLY #44798 /* ~На какие поселения освободители нападают?~ */ GOTO 20
  IF ~  Global("bd_wah029","LOCALS",0)
~ THEN REPLY #44799 /* ~У меня есть ещё один вопрос.~ */ GOTO 23
  IF ~  Global("bd_wah029","LOCALS",1)
~ THEN REPLY #44799 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44800 /* ~Мне пора уходить. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44800 /* ~Мне пора уходить. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44800 /* ~Мне пора уходить. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 20 // from: 18.1 19.0
  SAY #44801 /* ~Фермы, деревни, даже маленькие города. Те, кто сопротивляются, выгнаны, но Освободительный поход вербует столько, сколько они вытесняют -даже больше.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #44802 /* ~Ветераны, которые десять лет назад отчистили замок Драконьего копья, когда дьяволы хлынули из него по всей округе, стремятся найти новый повод.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #44803 /* ~И те, кто лишился своего состояния во время железного кризиса, отчаянно нуждаются в какой-то надежде. Освободительный поход растёт с каждым днём.~ */
  IF ~~ THEN REPLY #44804 /* ~Ты говорил, что Освободительный поход наносит значительный ущерб?~ */ GOTO 19
  IF ~  Global("bd_wah029","LOCALS",0)
~ THEN REPLY #44805 /* ~У меня есть ещё один вопрос.~ */ GOTO 23
  IF ~  Global("bd_wah029","LOCALS",1)
~ THEN REPLY #44805 /* ~У меня есть ещё один вопрос.~ */ GOTO 11
  IF ~  GlobalGT("bd_jospil_score","LOCALS",4)
~ THEN REPLY #44806 /* ~Мне пора идти. Прощай.~ */ GOTO 26
  IF ~  GlobalGT("bd_jospil_score","LOCALS",1)
GlobalLT("bd_jospil_score","LOCALS",5)
~ THEN REPLY #44806 /* ~Мне пора идти. Прощай.~ */ GOTO 27
  IF ~  GlobalLT("bd_jospil_score","LOCALS",2)
~ THEN REPLY #44806 /* ~Мне пора идти. Прощай.~ */ GOTO 28
END

IF ~~ THEN BEGIN 23 // from: 18.2 19.1 22.1
  SAY #44807 /* ~Благодаря Освободительному походу, двое моих братьев пропали без вести на севере. Я не могу перестать думать об этом, мне интересно знать, что с ними происходит... или произошло. ~ */
  IF ~~ THEN REPLY #44808 /* ~Зацикливаясь на этом, ты перестаёшь действовать тут. Чти их, но не впадай в отчаяние!~ */ DO ~SetGlobal("bd_wah029","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #44809 /* ~Много балад было сочинено теми, которые были отделены от семьи и друзей во время войны. Позволь мне спеть одну из них.~ */ DO ~SetGlobal("bd_wah029","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",2)
~ GOTO 24
  IF ~~ THEN REPLY #44810 /* ~Я сделаю всё возможное, чтобы положить конец этому Освободительному походу. Ты и твои браться воссоединитесь, если они ещё живы.~ */ DO ~SetGlobal("bd_wah029","LOCALS",1)
IncrementGlobal("bd_jospil_score","LOCALS",1)
~ GOTO 24
  IF ~~ THEN REPLY #44811 /* ~Будет лучше, если ты будешь считать их мёртвыми. Напрасно надеяться - только делает тебя слабее.~ */ DO ~SetGlobal("bd_wah029","LOCALS",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.2
  SAY #44812 /* ~От этого мне действительно становится легче. Возможно, я снова УВИЖУ своих братьев.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 25 // from: 23.3
  SAY #44813 /* ~Я не могу поверить в это! Не могу - не могу! Иди, проваливай. Я больше не хочу этого слышать.~ */
  IF ~~ THEN DO ~AddJournalEntry(61596,QUEST_DONE)
SetGlobal("bd_jospil_depressed","BD0102",2)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 5.4 6.3 7.3 11.3 12.4 13.3 14.3 18.4 19.3 22.3
  SAY #44814 /* ~Ты с легкостью поднял мне настроение. Спасибо, что показал светлую сторону вещей. Вот, возьми мой посох и щит. Пусть они помогут тебе в пути.~ */
  IF ~~ THEN DO ~AddJournalEntry(61594,QUEST_DONE)
SetGlobal("bd_jospil_depressed","BD0102",4)
AddexperienceParty(500)
GiveItem("SHLD17",Player1)
GiveItem("BDSTAF01",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 5.5 6.4 7.4 11.4 12.5 13.4 14.4 18.5 19.4 22.4
  SAY #44815 /* ~Ну, теперь я чувствую себя немного лучше. Это то, за что можно поблагодарить. Возьми мой посох с собой. Может быть, он поможет тебе. ~ */
  IF ~~ THEN DO ~AddJournalEntry(61595,QUEST_DONE)
SetGlobal("bd_jospil_depressed","BD0102",3)
AddexperienceParty(250)
GiveItem("BDSTAF01",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 2.2 4.3 5.6 6.5 7.5 11.5 12.6 13.5 14.5 18.6 19.5 22.5
  SAY #44816 /* ~Да прибудет тогда с тобой Тимора. Ты в ней нуджаешься.~ */
  IF ~~ THEN DO ~AddJournalEntry(61596,QUEST_DONE)
AddexperienceParty(100)
SetGlobal("bd_jospil_depressed","BD0102",2)
~ EXIT
END

IF ~  Global("bd_jospil_depressed","BD0102",4)
~ THEN BEGIN 29 // from:
  SAY #44817 /* ~Мы победим в этой войне! Дни Каэлар сочтены!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_jospil_depressed","BD0102",3)
~ THEN BEGIN 30 // from:
  SAY #44818 /* ~Всего доброго и удачи тебе в твоей миссии!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_jospil_depressed","BD0102",2)
~ THEN BEGIN 31 // from:
  SAY #44819 /* ~Больше сообщений... больше мёртвых...~ */
  IF ~~ THEN EXIT
END
