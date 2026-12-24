// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSAFANA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSAFANA~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67449 /* ~Я не думаю, что ты сможешь сделать это без меня, дорогая. Я сражаюсь вместе с тобой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_safana_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60567 /* ~Я ухожу.~ [BD60567] */
  IF ~~ THEN REPLY #60568 /* ~Мне действительно жаль это слышать.~ */ GOTO 2
  IF ~~ THEN REPLY #60569 /* ~Ты уходишь? Почему, дьявол побери, ты хочешь сделать это?~ */ GOTO 4
  IF ~~ THEN REPLY #60570 /* ~Жаль, но я не могу сказать, что удивлён. Ты всегда искал самый простой выход.~ */ GOTO 5
  IF ~~ THEN REPLY #60571 /* ~Ты никуда не уйдёшь. Не будь глупцом.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0 5.0
  SAY #60572 /* ~Когда решишь перестать делать из нас худших героев на Побережье Меча, дай мне знать. Или не давай. Честно говоря, не могу сказать, что сейчас меня это сильно заботит. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #60573 /* ~Да, я УХОЖУ, куда-нибудь подальше. Я был глупцом, когда думал, что с тобой я стану хорошим и доблестным воином. А теперь я знаю правду. Разговор окончен.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #60574 /* ~У нас абсолютно разные цели. Я жажду ажиотажа, опасности и веселья! А ты...~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #60575 /* ~Я искала возможность весело провести время, но ты покончил<PRO_HIMHER> с ЭТОЙ надеждой.~ */
  IF ~~ THEN GOTO 2
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66279 /* ~Ты хочешь оставить меня в этом богами забытом месте?~ [BD66279] */
  IF ~~ THEN REPLY #66280 /* ~Подожди меня здесь. Я вернусь за тобой, когда нужно.~ */ GOTO 7
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("safana")
~ THEN REPLY #66281 /* ~Возвращайся ко входу в склеп. Я скоро там с тобой встречусь.~ */ GOTO 8
  IF ~~ THEN REPLY #66282 /* ~Забудь эту мысль. Ты остаёшься со мной.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #66283 /* ~Я не та женщина, которая любит тратить своё время попусту, <CHARNAME>. Я буду ждать тебя здесь, по крайней мере, пока не появится лучшее предложение. Хотя, откуда оно может взяться в этом мрачном месте - это ещё тот вопрос.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #66284 /* ~Да, я уже слышала это раньше. Но надежда умирает последней. Я сделаю, как ты говоришь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #66285 /* ~Как ты пожелаешь... Но так долго, как я захочу.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #56932 /* ~Что ты хочешь от меня?~ [BD56932] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #56933 /* ~Хочу что бы ты немного подождала меня здесь.~ */ GOTO 11
  IF ~  Gender(Player1,FEMALE)
!Global("bd_sapphana","locals",1)
~ THEN REPLY #56933 /* ~Хочу что бы ты немного подождала меня здесь.~ */ GOTO 12
  IF ~  Gender(Player1,FEMALE)
Global("bd_sapphana","locals",1)
~ THEN REPLY #56933 /* ~Хочу что бы ты немного подождала меня здесь.~ */ GOTO 13
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("safana")
~ THEN REPLY #56934 /* ~Возвращайся в лагерь. Если возникнет потребность в тебе, я тебя разыщу.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 14
  IF ~~ THEN REPLY #56935 /* ~Возникло мимолётное желание, чтобы ты ушла, но, кажется я передумал.~ */ GOTO 15
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #56936 /* ~Ты бросаешь меня? Неужели я для тебя настолько скучна, что ты решил избавиться от меня? Ну и ладно, сделаю как будет тебе угодно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #56937 /* ~На твоём месте я бы побеспокоилась о том, что меня уведёт кто-нибудь другой. Возможно, в таком случает у меня будет более приятная компания. Ой всё, иди уже, я останусь тут. ~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #65816 /* ~Я понимаю. Мое присутствие может быть... отвлекающим. Надеюсь, приятно отвлекающим, но приятное отвлечение всё же может быть опасно. Я сделаю, как ты просишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.3
  SAY #56938 /* ~Что-что? А как же то, чего хочу я? Можешь не утомлять меня своим ответом, слышать его не хочу. Значит в лагерь? Ладно. Увидимся там, если ты не помрёшь где-нибудь без меня, думаю... это возможно... хоть и мало вероятно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 10.4
  SAY #56939 /* ~И ты решил что мне должно стать от этого легче? Боги, <CHARNAME>, ты такой самовлюблённый. Я не собираюсь терпеть все эти твои выходки.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #65631 /* ~Откуда ты это знаешь?~ [BD65631] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 18
  IF ~  !Dead("dorn")
!InParty("dorn")
Range("dorn",30)
~ THEN EXTERN ~BDDORN~ 14
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 17 // from:
  SAY #65637 /* ~Вот и ещё одна сильная женщина пала перед превосходящей силой элиты Побережья Меча. Мне было бы грустно - если бы ведьма не натворила дел.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_safana_argument","bd0110",0)
~ THEN BEGIN 18 // from:
  SAY #34872 /* ~Проклинаю тот день, когда услышала твое жалкое имя, слизняк!~ */
  IF ~~ THEN DO ~SetGlobal("bd_safana_argument","bd0110",1)
ActionOverride("BDCORAN",DialogueInterrupt(TRUE))
~ EXTERN ~BDCORAN~ 7
END

IF ~~ THEN BEGIN 19 // from:
  SAY #34874 /* ~У меня есть кинжал, знаешь. Ты думаешь, что я не воспользуюсь им? ПОШЕЛ! Убирайся отсюда! УБИРАЙСЯ ОТСЮДА!~ */
  IF ~~ THEN DO ~MoveToPoint([912.598])
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~  Global("bd_safana_argument","bd0110",1)
Gender(Player1,MALE)
~ THEN BEGIN 20 // from:
  SAY #34901 /* ~Проклятье Девяти Кругов Ада на твою голову, Коран! Клянусь, я собираюсь... Ой. Привет.~ [BD34901] */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34902 /* ~Приветствую. Как проходит <DAYNIGHTALL>, Сафана?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ EXTERN ~BDDYNAHJ~ 27
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34902 /* ~Приветствую. Как проходит <DAYNIGHTALL>, Сафана?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 21
  IF ~~ THEN REPLY #34903 /* ~Привет, Сафана. Прошло немало времени. Выглядишь хорошо.~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 26
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34904 /* ~Как вы поживаете сегодня, миледи?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ EXTERN ~BDDYNAHJ~ 28
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34904 /* ~Как вы поживаете сегодня, миледи?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 28
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #34905 /* ~Весьма неприятно до сих пор, но с каждой секундой становится лучше. Заходи, <CHARNAME>, заходи. Устраивайся поудобнее.~ [BD34905] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 26.0
  SAY #34906 /* ~Что привело тебя ко мне?~ [BD34906] */
  IF ~~ THEN REPLY #34907 /* ~Мне нужна твоя помощь. Я собираюсь присоединиться к утреннему каравану Пламенного Кулака, двигающегося на север, чтобы сразиться с крестовым походом Каэлар. Нам бы пригодилась женщина с твоими талантами.~ */ GOTO 23
  IF ~~ THEN REPLY #34908 /* ~Желания увидеть тебя не достаточно?~ */ GOTO 27
  IF ~~ THEN REPLY #34909 /* ~Сегодня вечером ассасины проникли во Дворец Герцогов и попытались убить меня. Их послала Каэлар Аргент.~ */ GOTO 31
  IF ~~ THEN REPLY #34910 /* ~Ничего особенного. И есть другие места, куда мне нужно успеть, пока <DAYNIGHTALL> еще в самом разгаре. Всего хорошего, Сафана.~ */ GOTO 33
END

IF ~~ THEN BEGIN 23 // from: 22.0 27.1 31.0
  SAY #34911 /* ~«Мы»? Или «ты»?~ [BD34911] */
  IF ~~ THEN REPLY #34912 /* ~Я. Я хочу, чтобы ты пошла с нами.~ */ GOTO 25
  IF ~~ THEN REPLY #34913 /* ~Которое из них заставит тебя сказать да?~ */ GOTO 24
  IF ~~ THEN REPLY #34914 /* ~Мы.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1 23.2
  SAY #34915 /* ~Ты ранишь мои чувства, <CHARNAME>, но я никогда не могла отказать тебе. Однако, я даже не знаю, что ты можешь предложить, чтобы я захотела это сделать...~ [BD34915] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.0 27.0
  SAY #34916 /* ~Я никогда не могла отказать тебе, <CHARNAME>. Однако, я даже не знаю, что ты можешь предложить, чтобы я захотела это сделать...~ [BD34916] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 20.2
  SAY #34920 /* ~Ты знаешь, что я всегда восхищалась тобою, <CHARNAME>? У тебя обострена наблюдательность. Ну, не стой столбом — заходи.~ [BD34920] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 27 // from: 22.1
  SAY #34921 /* ~Хорошая попытка, <CHARNAME>. Я провела последний месяц в компании двуликого эльфа, Корана. Льстивый язык ни к чему тебя не приведет. Что ты хочешь, на самом деле?~ [BD34921] */
  IF ~~ THEN REPLY #34922 /* ~Мне нужна твоя помощь, Сафана. Экспедиция Пламенного Кулака отправляется утром на север навстречу крестовому походу Каэлар. Я пойду с ними и хочу, чтобы ты присоединилась ко мне. Нам бы пригодилась женщина, с такими талантами, как у тебя.~ */ GOTO 25
  IF ~~ THEN REPLY #34923 /* ~Ты очень проницательна. Это правда — у меня был личный повод, чтобы прийти сюда. Несколько, конечно, но один из них, который сейчас важен, так это то, что нам нужна твоя помощь.~ */ GOTO 23
  IF ~~ THEN REPLY #34924 /* ~Твою компанию, чтобы отправиться на север. Я собираюсь выступить навстречу Сияющей Леди, Каэлар Аргент.~ */ GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 20.4
  SAY #34925 /* ~Мой день становится всё лучше с каждой секундой. Как тебя зовут, милашка?~ [BD34925] */
  IF ~~ THEN REPLY #34926 /* ~Позволь мне представиться. Меня зовут <CHARNAME>.~ */ GOTO 35
  IF ~~ THEN REPLY #34927 /* ~Не так уж прошло много времени, когда в последний раз мы виделись, Сафана. Конечно, ты помнишь?~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 30.1
  SAY #34930 /* ~Эта мерзость? Зачем ты вообще это спрашиваешь?~ [BD34930] */
  IF ~~ THEN REPLY #34931 /* ~Просто так. Казалось, что... ну, это не важно. Мне нужна твоя помощь, Сафана. Я утром отправляюсь в Драконье Копье. Мне не помешала бы компания.~ */ GOTO 36
  IF ~~ THEN REPLY #34932 /* ~Мне пригодится его помощь в путешествии, в которое я собираюсь отправиться.~ */ GOTO 40
  IF ~~ THEN REPLY #34933 /* ~То есть его тут нет? Тогда, я лучше пойду. Приятной ночи, миледи.~ */ GOTO 33
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #34934 /* ~<CHARNAME>, я слышала, что ты гостишь во Дворце Герцогов. Что привело тебя ко мне в этот день? Не стесняйся сказать, что ты тут ради меня.~ [BD34934] */
  IF ~~ THEN REPLY #34936 /* ~Я тут ради тебя. Утром я собираюсь отправиться в путешествие на север. Мне не помешала бы компания.~ */ GOTO 36
  IF ~~ THEN REPLY #34938 /* ~На самом деле я хочу поговорить с... как еще раз его имя?.. С Кораном. ~ */ GOTO 29
  IF ~~ THEN REPLY #34939 /* ~Э-э, нет... Нет, не из-за этого. И мне еще многое нужно сделать, прежде чем <DAYNIGHTALL> закончится, так что надеюсь, это получится. Всего хорошего.~ */ GOTO 34
END

IF ~~ THEN BEGIN 31 // from: 22.2 27.2
  SAY #34963 /* ~Кто?~ [BD34963] */
  IF ~~ THEN REPLY #34964 /* ~Каэлар Аргент. Она в ответе за непрерывно растущий поток людей, которые стекаются в город. Мы собираемся сразиться с ней и нам не помешала бы твоя помощь.~ */ GOTO 23
  IF ~~ THEN REPLY #34965 /* ~Знаешь что? Неважно. Я разберусь с этим самостоятельно.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.1 37.1
  SAY #34966 /* ~Ох, уходи, но не так, пожалуйста, <CHARNAME>.~ [BD34966] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 22.3 29.2
  SAY #34970 /* ~Не спеши так уходить, <CHARNAME>. У меня есть немного свободного времени. Не могу придумать лучшего варианта с кем провести его, чем с тобой.~ [BD34970] */
  IF ~~ THEN REPLY #34971 /* ~Я бы с удовольствием, моя дорогая. Но если это произойдет, то не здесь. Утром я отправляюсь навстречу Сияющей Леди, Каэлар. Ты могла бы присоединиться ко мне...~ */ GOTO 36
  IF ~~ THEN REPLY #34972 /* ~Всё нормально. У меня уже была сыпь. Прощай, Сафана.~ */ GOTO 41
  IF ~~ THEN REPLY #34973 /* ~Я так не думаю.~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 30.2 33.2 35.2
  SAY #34975 /* ~Ну, я не буду просить тебя остаться. Хорошего дня. Не такого хорошего, каким бы он МОГ оказаться, будь ты терпеливее. Да. Нормального дня тебе. Прощай.~ [BD34975] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 28.0
  SAY #34978 /* ~Спасите<PRO_SONDAUGHTER> Врат Балдура? Вот так сюрприз. Я слышала, что ты находишься во Дворце Герцогов. Я Сафана. Что привело тебя ко мне в этот день?~ [BD34978] */
  IF ~~ THEN REPLY #34979 /* ~Я ищу компанию в путешествии на север навстречу Сияющей Леди, Каэлар Аргент.~ */ GOTO 37
  IF ~~ THEN REPLY #34980 /* ~Не лучшее направление. Желаю хорошо провести <DAYNIGHTALL>, миледи.~ */ GOTO 39
  IF ~~ THEN REPLY #34981 /* ~Я правда не могу вспомнить. Мне нужно идти.~ */ GOTO 34
END

IF ~~ THEN BEGIN 36 // from: 29.0 30.0 33.0 40.0
  SAY #52851 /* ~Считай, что убедил<PRO_HIMHER> меня. Я присоединяюсь к тебе. Давай уйдем подальше от этого несчастного места, прежде чем КОЕ-кто вернется и сделает его ещё более несчастным...~ [BD52851] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.0
  SAY #59702 /* ~Кто?~ [BD34963] */
  IF ~~ THEN REPLY #59703 /* ~Каэлар Аргент. Женщина, ответственная за растущий поток людей, прибывающих в город. Я иду на войну с ней. Мне нужна твоя помощь.~ */ GOTO 38
  IF ~~ THEN REPLY #59704 /* ~Ты это знаешь? Не важно. Я разберусь с этим по-своему.~ */ GOTO 32
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #59705 /* ~Смена обстановки сейчас может быть неплохой вещью, если подумать. Ладно, считай, ты меня убедил. Я присоединюсь к тебе. Давай уйдём из этого несчастного места до того, как кто-то придёт и сделает его ещё несчастнее...~ [BD59705] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 35.1
  SAY #34982 /* ~Проведу. И если ты решишь, что хочешь провести его со мной, не стесняйся сообщить.~ [BD34982] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 29.1
  SAY #34988 /* ~Забудь эту развратную свинью, <CHARNAME>. Я женщина, которая тебе нужна.~ [BD34988] */
  IF ~~ THEN REPLY #34989 /* ~Тогда присоединяйся ко мне.~ */ GOTO 36
  IF ~~ THEN REPLY #52852 /* ~Нет. Ты не та.~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 33.1 40.1
  SAY #35013 /* ~Ты столь же никчемная личность, как этот жалкий эльф. Убирайся! Убирайся сейчас-же! Меня тошнит от твоего вида! УБИРАЙСЯ!~ [BD35013] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 18
END

IF ~~ THEN BEGIN 42 // from:
  SAY #52854 /* ~Ты почувствуешь, как стул разбивается об твой череп, если вмиг не уберёшься, слабоумный чурбан. Иди!~ [BD52854] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~  Global("bd_safana_argument","bd0110",1)
Gender(Player1,FEMALE)
~ THEN BEGIN 43 // from:
  SAY #35016 /* ~Проклятье Девяти Кругов Ада на твою голову, Коран! Клянусь, я собираюсь... Прошу прощения, кто ты?~ [BD35016] */
  IF ~~ THEN REPLY #35017 /* ~Приветствую, Сафана.~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 44
  IF ~~ THEN REPLY #35018 /* ~Ты не помнишь? Ты что, пытаешься ранить мои чувства?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 44
  IF ~~ THEN REPLY #35019 /* ~Я <CHARNAME>. Ты не знаешь меня?~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 45
  IF ~~ THEN REPLY #35020 /* ~Уверяю тебя, ничего важного.~ */ DO ~SetGlobal("bd_safana_argument","bd0110",2)
SetGlobal("BD_Spoken_Safana","GLOBAL",1)
~ GOTO 57
END

IF ~~ THEN BEGIN 44 // from: 43.0 43.1
  SAY #35021 /* ~<CHARNAME>. Что привело тебя сюда в это недоброе время?~ [BD35021] */
  IF ~~ THEN REPLY #35022 /* ~Ты. Я присоединяюсь к экспедиции на север навстречу крестовому походу Каэлар. Нам бы пригодилась женщина с такими талантами, как у тебя.~ */ GOTO 52
  IF ~~ THEN REPLY #35023 /* ~Ранее этой ночью ассасины проникли во Дворец Герцогов и пытались убить меня. Их послала Каэлар.~ */ GOTO 46
  IF ~~ THEN REPLY #35024 /* ~Мимолетная прихоть. Вообще, есть много мест, где я нужнее в это недоброе время. Прощай.~ */ GOTO 54
END

IF ~~ THEN BEGIN 45 // from: 43.2
  SAY #35025 /* ~Спасите<PRO_SONDAUGHTER> Врат Балдура здесь? Хм-м-м, это... интересно. Меня зовут Сафана. Что привело тебя в «Эльфийскую песнь» в это недоброе время?~ [BD35025] */
  IF ~~ THEN REPLY #35026 /* ~Я ищу искателей приключений, которые выступят со мною на север навстречу Каэлар, Сияющей Леди.~ */ GOTO 53
  IF ~~ THEN REPLY #35027 /* ~Плохое чувство направления. Пусть <DAYNIGHTALL> благоволит тебе.~ */ GOTO 55
  IF ~~ THEN REPLY #35028 /* ~Я правда не могу вспомнить. Мне нужно идти.~ */ GOTO 54
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #35029 /* ~Кому?~ [BD34963] */
  IF ~~ THEN REPLY #35030 /* ~Каэлар Аргент. Сияющая Леди. Женщина, ответственная за нарастающий поток беженцев в город. Мы собираемся сразиться с ней.~ */ GOTO 48
  IF ~~ THEN REPLY #35031 /* ~Стало понятно, что ты не та, кого я хочу видеть с собой на этом задании. Прощай.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #35032 /* ~Ты думаешь я буду работать с кем-то, вроде тебя? Ты льстишь себе, дорогуша. Теперь уходи.~ [BD35032] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.0
  SAY #35034 /* ~Ах, так вот почему в последнее время так чертовски многолюдно. Интересно.~ [BD35034] */
  IF ~~ THEN REPLY #35035 /* ~Интересно, в самом худшем смысле этого слова. Каэлар нужно остановить.~ */ GOTO 49
  IF ~~ THEN REPLY #35036 /* ~Герцоги обеспокоены. Пламенный Кулак и я вскоре отправимся на север. Нам бы пригодились твои способности.~ */ GOTO 52
  IF ~~ THEN REPLY #35037 /* ~В твоей голове нет ни одной мысли, не так ли?~ */ GOTO 56
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #35038 /* ~Удачи с этим.~ [BD35038] */
  IF ~~ THEN REPLY #35039 /* ~Ты не хочешь помочь? Очень хорошо. Ты знаешь, где я могу найти эльфа Корана?~ */ GOTO 50
  IF ~~ THEN REPLY #35040 /* ~Думаю, что улыбка Тиморы озаряет тех, кто путешествует с тобой. Как насчет того, чтобы присоединиться ко мне?~ */ GOTO 58
  IF ~~ THEN REPLY #35041 /* ~Благодарю. До свидания.~ */ GOTO 54
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #35042 /* ~Ты же не всерьез хочешь взять с собой эту мерзкую шавку? Оставь его. Если ты в таком отчаянии, я присоединюсь к тебе.~ [BD35042] */
  IF ~~ THEN REPLY #35043 /* ~Очень хорошо. Собирай свои пожитки и присоединяйся ко мне.~ */ GOTO 51
  IF ~~ THEN REPLY #35044 /* ~Я ценю твое предложение, но я не в отчаянии. Да и вряд ли когда-нибудь буду. ~ */ GOTO 56
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #35050 /* ~Мы не сможем уйти так быстро, как хотелось. Но лучше находиться подальше отсюда, когда этот жалкий развратник и его грызун снова появятся здесь.~ [BD35050] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 44.0 48.1
  SAY #35054 /* ~Думаю, ты сможешь. М-м-м-м... Отдохнуть от города — и одного конкретного, остроухого жителя в зеленой маске — было бы весьма кстати. И мое путешествие с тобой будет, безусловно, полезным. Очень хорошо. Я присоединюсь к тебе.~ [BD35054] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 53 // from: 45.0
  SAY #35055 /* ~И тебе довелось услышать, что Сафана — хорошая компаньонка. Хм. Отдохнуть от города — и одного конкретного, раздражающего, эльфийского, маско-носящего жителя, по крайней мере — это пошло бы мне на пользу. Очень хорошо. Я с тобой.~ [BD35055] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 44.2 45.2 49.2
  SAY #35058 /* ~Береги себя, <CHARNAME>. Во Вратах Балдура сейчас опасные времена для одинокой женщины. Даже для такой выдающейся и сильной, как ты — возможно даже более опасные, для такой, как ты. Народ любит тебя, но между любовью и ненавистью тонкая грань. Поверь мне.~ [BD35058] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 45.1
  SAY #35060 /* ~Прощай.~ [BD35060] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 48.2 50.1
  SAY #35061 /* ~Грубо. А ведь мы так хорошо ладили до этого. Тебе лучше уйти, пока я не сделал ничего, о чём потом буду жалеть.~ [BD35061] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 43.3
  SAY #35062 /* ~Тогда уйду с тобой.~ [BD35062] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 19
END

IF ~~ THEN BEGIN 58 // from: 49.1
  SAY #35063 /* ~Ты хочешь, чтобы я составила компанию тебе? Твоя выгода очевидна. Моя — не очень. Хотя...~ [BD35063] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #35065 /* ~Отдохнуть от города — и одного конкретного жителя, по крайней мере — было бы неплохо. И, скорее всего, выгодно, хоть и немного опасно... Что ж, я с тобой.~ [BD35065] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
AddJournalEntry(59700,INFO)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~  Global("bd_safana_argument","bd0110",2)
Global("bd_safana_join","global",0)
~ THEN BEGIN 60 // from:
  SAY #41976 /* ~Да, да, что на этот раз?~ [BD41976] */
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #41977 /* ~Я тут подумал<PRO_HIMHER>, Сафана.~ */ EXTERN ~BDMINSCJ~ 20
  IF ~  !IsValidForPartyDialogue("Minsc")
Gender(Player1,FEMALE)
~ THEN REPLY #41977 /* ~Я тут подумал<PRO_HIMHER>, Сафана.~ */ GOTO 61
  IF ~  !IsValidForPartyDialogue("Minsc")
Gender(Player1,MALE)
~ THEN REPLY #41977 /* ~Я тут подумал<PRO_HIMHER>, Сафана.~ */ GOTO 62
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #41978 /* ~Сафана. Завтра я отправляюсь в Драконье Копье, чтобы сразиться с Каэлар, Сияющей Леди, и хочу, чтобы ты присоединилась ко мне.~ */ EXTERN ~BDMINSCJ~ 21
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #41978 /* ~Сафана. Завтра я отправляюсь в Драконье Копье, чтобы сразиться с Каэлар, Сияющей Леди, и хочу, чтобы ты присоединилась ко мне.~ */ GOTO 63
  IF ~~ THEN REPLY #41979 /* ~Уходи. Мне нечего сказать тебе.~ */ GOTO 68
END

IF ~~ THEN BEGIN 61 // from: 60.1
  SAY #41980 /* ~Не напрягайся так, <CHARNAME>.~ [BD41980] */
  IF ~~ THEN REPLY #41981 /* ~Вот. Этот юмор, этот дух. Вот почему я хочу, чтобы ты присоединилась ко мне в моем походе на север.~ */ GOTO 63
  IF ~~ THEN REPLY #41982 /* ~Я тут подумал<PRO_HIMHER>, что, несмотря на твой норов, мне хочется, чтобы ты присоединилась ко мне в моем путешествии в Драконье Копье.~ */ GOTO 63
  IF ~~ THEN REPLY #41983 /* ~Не буду, по крайне мере, с этого момента. Хорошо тебе провести <DAYNIGHTALL>.~ */ GOTO 66
END

IF ~~ THEN BEGIN 62 // from: 60.2
  SAY #41984 /* ~Молодец! Какой УМНЫЙ мальчик.~ [BD41984] */
  IF ~~ THEN REPLY #41985 /* ~Вот. Этот юмор, этот дух. Вот почему я хочу, чтобы ты присоединилась ко мне в моем походе на север.~ */ GOTO 70
  IF ~~ THEN REPLY #41986 /* ~Я тут подумал<PRO_HIMHER>, что, несмотря на твой норов, мне хочется, чтобы ты присоединилась ко мне в моем путешествии в Драконье Копье.~ */ GOTO 63
  IF ~~ THEN REPLY #41987 /* ~Следи за языком, женщина.~ */ GOTO 64
END

IF ~~ THEN BEGIN 63 // from: 60.4 61.0 61.1 62.1 64.0 70.0
  SAY #41988 /* ~С чего бы мне это делать?~ [BD41988] */
  IF ~~ THEN REPLY #41989 /* ~Каэлар угрожает не только городу, но и всему Побережью Меча. Я не знаю, что она планирует, но считаю её нужно остановить любой ценой.~ */ GOTO 69
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #41990 /* ~Бегство и путешествие с другим мужчиной разозлят Корана.~ */ GOTO 67
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #41991 /* ~Недавно я слышал<PRO_HIMHER>, как ты ссорилась с Кораном. Мне кажется, тебе не помешает отдохнуть от него.~ */ GOTO 67
  IF ~~ THEN REPLY #41992 /* ~Не мне это решать. Предложение прозвучало. Присоединяйся или нет.~ */ GOTO 71
END

IF ~~ THEN BEGIN 64 // from: 62.2
  SAY #41993 /* ~Возможно, тебе стоит в этом мне помочь.~ [BD41993] */
  IF ~~ THEN REPLY #41994 /* ~Возможно, стоит. Я утром отправляюсь в замок Драконье Копье навстречу крестовому походу Каэлар. Присоединяйся ко мне.~ */ GOTO 63
  IF ~~ THEN REPLY #41995 /* ~Фу. Нет. Забудь, что я сказал<PRO_HIMHER>.~ */ GOTO 65
  IF ~~ THEN REPLY #41996 /* ~Я могу отрезать его и всегда носить с собой.~ */ GOTO 66
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #41997 /* ~Тогда прощай.~ [BD41997] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from: 61.2 64.2
  SAY #41998 /* ~Это не то, что я имела в виду. Прощай.~ [BD41998] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 63.1 63.2
  SAY #41999 /* ~Мне нравится ход твоих мыслей, <CHARNAME>. Ты упомянул<PRO_HIMHER> о том, чтобы ненадолго уехать из Врат Балдура, а это мне как раз необходимо прямо сейчас. Хорошо, я с тобой.~ [BD41999] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 60.5
  SAY #42002 /* ~Мое сердце разбито. В таком случае, прощай.~ [BD42002] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 22
END

IF ~~ THEN BEGIN 69 // from: 63.0
  SAY #42003 /* ~Самопожертвование не мой стиль. Но я думаю, что бегство из города... и от Корана — это неплохая затея. Хорошо, ты убедил<PRO_HIMHER> меня... Я с тобой.~ [BD42003] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 70 // from: 62.0
  SAY #42004 /* ~Хорошо. Это говорит о том, почему ты не хочешь брать меня с собой, но без ответа остался один важный вопрос. Так скажи мне, присоединяясь к тебе...~ [BD42004] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 71 // from: 63.3
  SAY #42005 /* ~Не самое привлекательное предложение в моей жизни. Но какое-то время вдали от города... с его двуличными, похотливыми и нахальными эльфами, у которых лица, как у хорьков, возможно, именно то, что мне нужно. То, что нужно... Хорошо. Я принимаю твое предложение.~ [BD42005] */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
SetGlobal("BD_Spoken_Safana","GLOBAL",2)
RemoveMapNote([922.620],67505)
JoinParty()
~ EXIT
END

IF ~  Global("bd_plot","global",57)
AreaCheck("bd0101")
GlobalGT("BD_Spoken_Safana","GLOBAL",0)
~ THEN BEGIN 72 // from:
  SAY #35388 /* ~Момент настал. А вместе с ним пришла и та, которую ты ждал. Я здесь.~ [BD35388] */
  IF ~  GlobalGT("BD_Spoken_Safana","GLOBAL",0)
Gender(Player1,FEMALE)
~ THEN REPLY #35389 /* ~Знаешь, после недолгих раздумий, мое решение изменилось. Я хочу, чтобы ты присоединилась ко мне или у тебя другие планы?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 73
  IF ~  GlobalGT("BD_Spoken_Safana","GLOBAL",0)
Gender(Player1,MALE)
~ THEN REPLY #35389 /* ~Знаешь, после недолгих раздумий, мое решение изменилось. Я хочу, чтобы ты присоединилась ко мне или у тебя другие планы?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 74
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
~ THEN REPLY #66844 /* ~Я понимаю это. Каков твой план? Не хочешь присоединиться ко мне?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 73
  IF ~~ THEN REPLY #35390 /* ~Еще не поздно уйти.~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 76
  IF ~~ THEN REPLY #35391 /* ~Я вижу. Но почему?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 78
END

IF ~~ THEN BEGIN 73 // from: 72.0 72.2
  SAY #35392 /* ~Мой единственный план — свалить как можно дальше от этого идиотского эльфа, с его идиотскими глазами, идиотским носом и ИДИОТСКОЙ маской. Если пообещаешь мне, что мы это сделаем — я в твоем распоряжении.~ [BD35392] */
  IF ~~ THEN DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
JoinParty()
~ EXIT
  IF ~  Global("bd_safana_join","global",0)
~ THEN DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
SetGlobal("bd_safana_join","global",1)
AddJournalEntry(59634,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 74 // from: 72.1
  SAY #35393 /* ~У современной женщины всегда есть планы, <CHARNAME>. Но ради тебя... я поменяю их. Надеюсь, ты примешь это за комплимент.~ [BD35393] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("bd_safana_join","global",0)
~ THEN DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
SetGlobal("bd_safana_join","global",1)
AddJournalEntry(59634,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 76.0
  SAY #56310 /* ~Ну, кто бы ни был. Когда уходит эта пестрая компания?~ [BD56310] */
  IF ~~ THEN DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
JoinParty()
~ EXIT
  IF ~  Global("bd_safana_join","global",0)
~ THEN DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
SetGlobal("bd_safana_join","global",1)
AddJournalEntry(59634,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 72.3
  SAY #35394 /* ~Ты так легко от меня не отделаешься.~ [BD35394] */
  IF ~~ THEN REPLY #35395 /* ~Это всего лишь шутка, Сафана. Мне радостно, что ты здесь.~ */ GOTO 75
  IF ~~ THEN REPLY #35396 /* ~Я серьезно. Я не хочу тебя здесь видеть.~ */ GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 76.1
  SAY #35397 /* ~Тогда я найду того, кто хочет. Судя по взглядам других участников путешествия, проблем с этим возникнуть не должно.~ [BD35397] */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[575.845])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 78 // from: 72.4
  SAY #35398 /* ~Помнится, у тебя было чувство юмора, <CHARNAME>. Куда же оно делось?~ [BD35398] */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #66845 /* ~Если подумать, не бери в голову. Мне все равно.~ [BD66845] */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[575.845])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~  AreaCheck("BD3000")
Global("BD_THE_TRAITOR","BD3000",0)
GlobalLT("bd_plot","global",350)
~ THEN BEGIN 80 // from:
  SAY #48437 /* ~<CHARNAME>. При обычных обстоятельствах я бы никогда не сказала этого, но... мне может понадобиться помощь.~ [BD48437] */
  IF ~~ THEN REPLY #48438 /* ~Что случилось, Сафана?~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 82
  IF ~~ THEN REPLY #48439 /* ~Из твоих уст, это довольно удивительное признание.~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 81
  IF ~~ THEN REPLY #48440 /* ~Мне-то, что с этого?~ */ DO ~SetGlobal("BD_THE_TRAITOR","BD3000",1)
~ GOTO 82
END

IF ~~ THEN BEGIN 81 // from: 80.1
  SAY #48441 /* ~Это остроумие, которое делает меня такой счастливой во-время путешествия с тобой.~ [BD48441] */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 80.0 80.2 81.0
  SAY #48449 /* ~За последние несколько дней я, эх, окунула свои пальцы в несколько карманов. У одного оказался мешочек с барахлом и эта записная книжка. Она содержит сведения о обороне лагеря, имена командиров и фрагменты разговора.~ [BD48449] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #48458 /* ~Только шпион мог бы оставить такие заметки. Среди нас есть предатель.~ [BD48458] */
  IF ~~ THEN REPLY #48459 /* ~У кого ты стащила эту записную книжку?~ */ GOTO 84
  IF ~~ THEN REPLY #48460 /* ~Мм-хммм... кто предатель...?~ */ GOTO 84
  IF ~~ THEN REPLY #48461 /* ~Командиры должны знать об этом.~ */ GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 83.0 83.1
  SAY #48462 /* ~В этом и проблема. Пока я была занята делом, я не обращала внимания на лица. Она может быть чей угодно.~ [BD48462] */
  IF ~~ THEN REPLY #48463 /* ~Какие предметы были в мешочке?~ */ GOTO 87
  IF ~~ THEN REPLY #48464 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 93
  IF ~~ THEN REPLY #48465 /* ~Мы должны сообщить об этом командирам.~ */ GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 83.2 84.2
  SAY #48466 /* ~Чтобы надеть на меня кандалы? Я так НЕ думаю.~ [BD48466] */
  IF ~~ THEN REPLY #48467 /* ~Ладно, давай продолжим. Какие вещи были в мешочке?~ */ GOTO 87
  IF ~~ THEN REPLY #48468 /* ~Проклятие, ты раскрыла мой хитрый план.~ */ GOTO 86
  IF ~~ THEN REPLY #48470 /* ~Забудь, что я сказал. Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 93
END

IF ~~ THEN BEGIN 86 // from: 85.1
  SAY #48474 /* ~Продолжай шутить. Вряд ли предатель сможет подорвать все наши усилия, пока мы болтаем. Ой, постой, именно это он и делает.~ [BD48474] */
  IF ~~ THEN REPLY #48475 /* ~Намёк ясен. Что ещё было в мешочке с записной книжкой?~ */ GOTO 87
  IF ~~ THEN REPLY #48476 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 93
END

IF ~~ THEN BEGIN 87 // from: 84.0 85.0 86.0 88.0 90.0 92.0 93.1
  SAY #48477 /* ~Там была записная книжка, конечно. Зелье, свеча и этот лист бумаги, покрытый какими-то рунами.~ [BD48477] */
  IF ~~ THEN REPLY #48481 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 93
  IF ~~ THEN REPLY #48478 /* ~Что за зелье?~ */ GOTO 88
  IF ~~ THEN REPLY #48479 /* ~Опиши мне эту свечу.~ */ GOTO 89
  IF ~~ THEN REPLY #48480 /* ~Руны?~ */ GOTO 91
  IF ~~ THEN REPLY #48482 /* ~Это вся информация, которая мне нужна. Подожди здесь, я поспрашиваю вокруг и попытаюсь выяснить личность предателя.~ */ GOTO 94
  IF ~~ THEN REPLY #48486 /* ~Хорошо. Присоединяйся ко мне, и посмотрим, отыщем ли мы этого твоего шпиона.~ */ GOTO 95
END

IF ~~ THEN BEGIN 88 // from: 87.1
  SAY #48483 /* ~Я похожа на алхимика? Это может быть лечебное зелье, просто в странном флаконе. Может, предатель купил его в лагере.~ [BD48483] */
  IF ~~ THEN REPLY #48484 /* ~Ещё раз скажи мне, что было в мешочке.~ */ GOTO 87
  IF ~~ THEN REPLY #48485 /* ~Помнишь ли ты кого-нибудь из тех, кого ты ограбила?~ */ GOTO 93
  IF ~~ THEN REPLY #48482 /* ~Это вся информация, которая мне нужна. Подожди здесь, я поспрашиваю вокруг и попытаюсь выяснить личность предателя.~ */ GOTO 94
  IF ~~ THEN REPLY #48486 /* ~Хорошо. Присоединяйся ко мне, и посмотрим, отыщем ли мы этого твоего шпиона.~ */ GOTO 95
END

IF ~~ THEN BEGIN 89 // from: 87.2
  SAY #48487 /* ~Это тебе не просто сальная палочка. Золотой лист приклеплён сбоку, и он довольно тяжёлый.~ [BD48487] */
  IF ~~ THEN GOTO 90
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 216
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #48494 /* ~Больше ничего в ней особенного. Может быть, священник мог бы рассказать нам больше.~ [BD48494] */
  IF ~~ THEN REPLY #48495 /* ~Ещё раз скажи мне, что было в мешочке.~ */ GOTO 87
  IF ~~ THEN REPLY #48496 /* ~Ты помнишь что-нибудь о тех, кого ты ограбила? Хоть что-нибудь?~ */ GOTO 93
  IF ~~ THEN REPLY #48497 /* ~Это вся информация, которая мне нужна. Подожди здесь, я поспрашиваю вокруг и попытаюсь выяснить личность предателя.~ */ GOTO 94
  IF ~~ THEN REPLY #48486 /* ~Хорошо. Присоединяйся ко мне, и посмотрим, отыщем ли мы этого твоего шпиона.~ */ GOTO 95
END

IF ~~ THEN BEGIN 91 // from: 87.3
  SAY #48498 /* ~Похоже на то, что страница была вырвана из книги. Я НЕ могу разобраться в рунах.~ [BD48498] */
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48499 /* ~Значит, никаких следов книги, откуда она могла появиться?~ */ EXTERN ~BDKHALIJ~ 89
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48499 /* ~Значит, никаких следов книги, откуда она могла появиться?~ */ GOTO 92
  IF ~  OR(2)
Class(Player1,FIGHTER_ALL)
CheckStatGT(Player1,15,INT)
~ THEN REPLY #48500 /* ~Для меня это выглядит как военный кодекс. Может быть, один из высокопоставленных офицеров в лагере знает что-то об этом.~ */ GOTO 92
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48501 /* ~По-моему похоже на белиберду. Ты больше ничего не знаешь об этой странице?~ */ EXTERN ~BDKHALIJ~ 89
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #48501 /* ~По-моему похоже на белиберду. Ты больше ничего не знаешь об этой странице?~ */ GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.1 91.2 91.4
  SAY #48503 /* ~Всё, что я знаю, это то, что она появилась из чьего-то кармана.~ [BD48503] */
  IF ~~ THEN REPLY #48504 /* ~Ещё раз пройдись, что было в мешочке, Сафана.~ */ GOTO 87
  IF ~~ THEN REPLY #48505 /* ~Ты ничего не хочешь мне рассказать о тех, кого ограбила, Сафана?~ */ GOTO 93
  IF ~~ THEN REPLY #48506 /* ~Это вся информация, которая мне нужна. Подожди здесь, я поспрашиваю вокруг и попытаюсь выяснить личность предателя.~ */ GOTO 94
  IF ~~ THEN REPLY #48486 /* ~Хорошо. Присоединяйся ко мне, и посмотрим, отыщем ли мы этого твоего шпиона.~ */ GOTO 95
END

IF ~~ THEN BEGIN 93 // from: 84.1 85.2 86.1 87.0 88.1 90.1 92.1
  SAY #48507 /* ~«Ограбила» - это сильно сказано. Предпочитаю рассматривать это, как облегчение физической нагрузки друзей. Что касается вопроса, то они все были солдатами. Мне так кажется.~ [BD48507] */
  IF ~~ THEN REPLY #48508 /* ~Значит нам нужно найти солдата в военном лагере. Это немного сужает круг. Присоединяйся ко мне, и посмотрим, отыщем ли мы этого твоего шпиона.~ */ GOTO 95
  IF ~~ THEN REPLY #48509 /* ~Что именно было в этом мешочке?~ */ GOTO 87
  IF ~~ THEN REPLY #48510 /* ~Это вся информация, которая мне нужна. Подожди здесь, я поспрашиваю вокруг и попытаюсь выяснить личность предателя.~ */ GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 87.4 88.2 90.2 92.2 93.2
  SAY #48515 /* ~Не подведи меня.~ [BD48515] */
  IF ~~ THEN DO ~SetGlobal("SDD303","GLOBAL",1)
SetGlobal("SDD303_PAPER","GLOBAL",1)
SetGlobal("SDD303_BOTTLE","GLOBAL",1)
SetGlobal("SDD303_CANDLE","GLOBAL",1)
~ UNSOLVED_JOURNAL #58633 /* ~Предатель

Я должен поговорить с людьми в лагере и расспросить о свече, бутылочке с зельем и странице с рунами.

Сафана подошла ко мне после того, как прошлась по карманам в лагере. У одной из её жертв была записная книжка с конфиденциальной информацией, что означает, что в нашем лагере может находиться шпион. Мне нужно расследовать это и выяснить, кто предатель. Всё зацепки, какие у меня есть - это вещи, украденные Сафаной.

Первый предмет - бутылка с зельем необычной формы. Она могла быть куплена в лагере. Второй предмет - тяжёлая свеча в золотой оправе. Похоже, такая может использоваться при религиозных обрядах. Последняя вещь - страница с необычными рунами.~ */ EXIT
END

IF ~~ THEN BEGIN 95 // from: 87.5 88.3 90.3 92.3 93.0
  SAY #48515 /* ~Не подведи меня.~ [BD48515] */
  IF ~~ THEN DO ~SetGlobal("SDD303","GLOBAL",1)
SetGlobal("SDD303_PAPER","GLOBAL",1)
SetGlobal("SDD303_BOTTLE","GLOBAL",1)
SetGlobal("SDD303_CANDLE","GLOBAL",1)
SetGlobal("bd_safana_join","global",1)
JoinParty()
~ UNSOLVED_JOURNAL #58633 /* ~Предатель

Я должен поговорить с людьми в лагере и расспросить о свече, бутылочке с зельем и странице с рунами.

Сафана подошла ко мне после того, как прошлась по карманам в лагере. У одной из её жертв была записная книжка с конфиденциальной информацией, что означает, что в нашем лагере может находиться шпион. Мне нужно расследовать это и выяснить, кто предатель. Всё зацепки, какие у меня есть - это вещи, украденные Сафаной.

Первый предмет - бутылка с зельем необычной формы. Она могла быть куплена в лагере. Второй предмет - тяжёлая свеча в золотой оправе. Похоже, такая может использоваться при религиозных обрядах. Последняя вещь - страница с необычными рунами.~ */ EXIT
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_safana_romanceactive","global",2)
Global("bd_SafanaRomance22","GLOBAL",1)
Global("bd_player_exiled","global",0)
~ THEN BEGIN 96 // from:
  SAY #53750 /* ~Забавно. Я всегда думала, что в такой ситуации, я буду на той стороне решётки.~ [BD53731] */
  IF ~~ THEN REPLY #53732 /* ~Сафана, это не то что ты думаешь. Ты должна поверить мне.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 97
  IF ~~ THEN REPLY #53733 /* ~Честно говоря, я тоже.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 98
  IF ~~ THEN REPLY #53734 /* ~Ты пришла сюда, чтобы издеваться надо мной?~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 99
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #53751 /* ~Может быть и верю. Я не знаю. Это не имеет значения.~ [BD53751] */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 98 // from: 96.1
  SAY #53752 /* ~Ха! Отношения в такое-то время. Мне нравится.~ [BD53752] */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 96.2 97.0 98.0
  SAY #53753 /* ~Есть кое-что, что тебе нужно знать. Убери это выражение со своего лица, это ещё не конец света.~ [BD53753] */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #53754 /* ~Дело в том, что ты целуешься хуже некуда.~ [BD53680] */
  IF ~~ THEN REPLY #53755 /* ~Что? Почему ты так говоришь?~ */ GOTO 101
  IF ~~ THEN REPLY #53756 /* ~Ты хочешь меня расстроить?~ */ GOTO 101
  IF ~~ THEN REPLY #53757 /* ~Я тоже ожидал от тебя немного большего.~ */ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.0 100.1 100.2
  SAY #53758 /* ~Нет ничего, что нельзя улучшить практикой, но я осталась к тебе холодна. Все эти разговоры и жалкие попытки любовных ухаживаний были... неловкими.~ [BD53684] */
  IF ~~ THEN REPLY #53759 /* ~Ты навестила меня в тюрьме, чтобы сказать мне ЭТО?~ */ GOTO 102
  IF ~~ THEN REPLY #53760 /* ~Я стал тебе слишком близок? Ты поэтому так злишься?~ */ GOTO 102
  IF ~~ THEN REPLY #53761 /* ~Ты просто жалок.~ */ GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0 101.1 101.2
  SAY #53762 /* ~Ха! Ну, я думаю, я также могу сказать тебе, что в последний раз, когда мы были в лагере, я выпила чашу вина с Вогильном после того, как ты заснул.~ [BD53688] */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #53763 /* ~Уж он то знал, как польстить женщине, это точно. Я отблагодарила его поцелуем... или двумя... или тремя. Нам пришлось вести себя тихо, так как ты был в соседней палатке.~ [BD53689] */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #53764 /* ~Просто хотела, чтобы ты узнал правду до того, как я оставлю тебя гнить в этой тюремной клетке.~ [BD53764] */
  IF ~~ THEN REPLY #53765 /* ~Не дай всему так закончиться, Сафана. Мои чувства к тебе были искренними. Выпусти меня отсюда.~ */ GOTO 105
  IF ~~ THEN REPLY #53766 /* ~Я поступлю ещё лучше. Я больше никогда не заговорю с тобой. Когда я выберусь отсюда, а я ВЫБЕРУСЬ, для меня ты будешь мертва.~ */ GOTO 105
  IF ~~ THEN REPLY #53767 /* ~Мы могли бы стать действительно хорошей парой, куколка.~ */ GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 104.0 104.1 104.2
  SAY #53768 /* ~Вбей это в свою тупую башку, чемпион. Всё кончено.~ [BD53768] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_safana_romanceactive","global",2)
~ THEN BEGIN 106 // from:
  SAY #53731 /* ~Забавно. Я всегда думала, что в такой ситуации, я буду на той стороне решётки.~ [BD53731] */
  IF ~~ THEN REPLY #53732 /* ~Сафана, это не то что ты думаешь. Ты должна поверить мне.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 107
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53733 /* ~Честно говоря, я тоже.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 109
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53733 /* ~Честно говоря, я тоже.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 108
  IF ~~ THEN REPLY #53734 /* ~Ты пришла сюда, чтобы издеваться надо мной?~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 110
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #53735 /* ~Вера в тебя, вот из-за чего я вляпалась в эту историю, в первую очередь!~ [BD53735] */
  IF ~~ THEN GOTO 111
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 106.2 107.1
  SAY #70301 /* ~Я думал, что с тобой будет иначе, знаешь ли. Я думал, ТЕБЕ можно доверять.~ */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 109 // from: 106.1
  SAY #53736 /* ~Серьёзно? Ты мне хамишь в такой ситуации?~ [BD53736] */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 110 // from: 106.3
  SAY #53737 /* ~Возможно, пришла. Возможно, ты это ЗАСЛУЖИВАЕШЬ.~ [BD53737] */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 111 // from: 107.0 108.0 109.0 110.0
  SAY #53738 /* ~Я не должна удивляться, но, дьявол, удивлена. Ты на самом деле меня обманул, чемпион. Cто процентный лох, это я.~ [BD53738] */
  IF ~~ THEN REPLY #53739 /* ~Ты не лох, Сафана. Я не отказываюсь от своих слов.~ */ GOTO 112
  IF ~~ THEN REPLY #53740 /* ~Я не хотел причинять тебе боль. И я не убивал Ски.~ */ GOTO 112
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53741 /* ~Если ты даже не собираешься прислушиваться к тому, что я хочу сказать, можешь просто уходить.~ */ GOTO 116
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53741 /* ~Если ты даже не собираешься прислушиваться к тому, что я хочу сказать, можешь просто уходить.~ */ GOTO 115
END

IF ~~ THEN BEGIN 112 // from: 111.0 111.1
  SAY #53742 /* ~О, да! Я уверена, что ты по-настоящему любил меня, и это всё ужасное недоразумение! Так?~ [BD53742] */
  IF ~~ THEN GOTO 117
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.1 115.0
  SAY #70302 /* ~Череп и слёзы выплавлены в камне вокруг тебя. Мертвая девочка у твоих ног, её кровь на твоих руках, её душа уже ушла. Неприятная ситуация, не так ли? И я прошу прощения - да, мне действительно жаль - но это не тот риск, что я хочу брать на себя.~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #70303 /* ~Я закончил с тобой.~ [BD70303] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 115 // from: 111.3
  SAY #70304 /* ~Ты ничего не можешь сказать, что было бы сейчас важно. Я заботился о тебе, но ты не только ты. Куда бы ты ни пошёл, твой отец следует за тобой. Ты не сможешь убежать от него, и я больше не могу его игнорировать.~ */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 116 // from: 111.2
  SAY #53743 /* ~Не тебе говорить, что мне делать.~ [BD53743] */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 117 // from: 112.0 116.0
  SAY #53744 /* ~Ты не лучше мрази. Тебе следовало остаться в аду, где тебе самое место, капитанишка. Надеюсь, ты будешь гнить вечно в тюрьме, пустышка.~ [BD53744] */
  IF ~~ THEN REPLY #53745 /* ~Сафана, пожалуйста. Ты разбиваешь мне сердце.~ */ GOTO 119
  IF ~~ THEN REPLY #53746 /* ~Дай мне шанс доказать свою невиновность.~ */ GOTO 119
  IF ~~ THEN REPLY #53747 /* ~Я даже не знаю, что означает половина этих слов.~ */ GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.2
  SAY #53748 /* ~Шутник до конца. Думаю, что шутишь надо мной.~ [BD53748] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 119 // from: 117.0 117.1
  SAY #53749 /* ~С меня хватит. Ты воспользовался моей... моей слабостью, и я этого никогда не забуду. Дьявол, может быть, я воспользуюсь некоторыми твоими приёмами в следующий раз, когда буду играть дурочку.~ [BD53749] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 120 // from:
  SAY #66286 /* ~Так, так, так. Смотрите, кто ползёт обратно.~ [BD66286] */
  IF ~~ THEN REPLY #66287 /* ~Мне трудно ползать, Сафана.~ */ GOTO 121
  IF ~~ THEN REPLY #66288 /* ~Я совершил ошибку. И надеюсь исправить её. Вернись ко мне, пожалуйста.~ */ GOTO 122
  IF ~~ THEN REPLY #66289 /* ~Не обольщайся. Оставайся здесь и жди меня.~ */ GOTO 123
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #66290 /* ~Значит, ты здесь не для того, чтобы просить меня о помощи, после того, как ты так недальновидно отбросил меня в сторону?~ */
  IF ~~ THEN REPLY #66291 /* ~Когда ты так говоришь, я в это верю. Прости меня, Сафана. Я не должен был расставаться с тобой.~ */ GOTO 122
  IF ~~ THEN REPLY #66292 /* ~Ты сделаешь, как я скажу, Сафана. Раньше ты была не нужна. Теперь ты можешь быть полезна. Пойдем со мной.~ */ DO ~JoinParty()
~ GOTO 123
  IF ~~ THEN REPLY #66293 /* ~Оставайся здесь. Если ты мне понадобишься, я вернусь.~ */ GOTO 123
END

IF ~~ THEN BEGIN 122 // from: 120.1 121.0
  SAY #66294 /* ~Первым шагом в решении проблемы является признание того, что проблема существует. Ладно, я помогу тебе. Видят боги, тебе это нужно.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 123 // from: 120.2 121.1 121.2
  SAY #66295 /* ~Ты забыл волшебное слово, <CHARNAME>. Но я пропущу это мимо ушей. Пока что.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("xzar")
~ THEN EXTERN ~BDXZARJ~ 4
END

IF ~  GlobalLT("BD_Spoken_Safana","GLOBAL",2)
~ THEN BEGIN 124 // from:
  SAY #65817 /* ~Ты что-то хочешь от меня? Большинство хотят...~ [BD65817] */
  IF ~  OR(2)
Global("BD_Spoken_Safana","GLOBAL",1)
BeenInParty("safana")
~ THEN REPLY #65818 /* ~Как ты тут оказалась, Сафана?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 128
  IF ~  Global("BD_Spoken_Safana","GLOBAL",0)
!BeenInParty("safana")
~ THEN REPLY #65819 /* ~Кто ты?~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 125
  IF ~~ THEN REPLY #65820 /* ~У тебя нет того, что я хочу. Доброго дня.~ */ DO ~SetGlobal("BD_Spoken_Safana","GLOBAL",2)
~ GOTO 129
END

IF ~~ THEN BEGIN 125 // from: 124.1
  SAY #65821 /* ~Меня зовут Сафана... По крайней мере те, кто знает моё имя.~ */
  IF ~~ THEN GOTO 126
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN EXTERN ~BDVICONJ~ 155
END

IF ~~ THEN BEGIN 126 // from: 125.0
  SAY #65823 /* ~Герой Врат Балдура почтил нас своим присутствием. Такая честь.~ */
  IF ~~ THEN REPLY #65824 /* ~Ты всё так же саркастична. Но я к этому привык. Присоединишься ко мне?~ */ GOTO 127
  IF ~~ THEN REPLY #65825 /* ~Наслаждайся этой честью, но она будет недолгой. Прощай.~ */ GOTO 129
END

IF ~~ THEN BEGIN 127 // from: 126.0 128.0
  SAY #65826 /* ~Я думала, ты никогда не спросишь. Давай пойдём подальше от этого сброда. Эта компания слишком груба для честной девушки.~ */
  IF ~~ THEN DO ~SetGlobal("bd_safana_join","global",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 128 // from: 124.0
  SAY #65827 /* ~Пламенный Кулак разослал сообщение, что все желающие могут присоединиться к ним против Освободительного похода. Еда, путешествие, свежий воздух, никаких нарциссических эльфов в зеленых масках... Какая разумная девушка устоит? Но это всё, что ты хотел - поздороваться?~ */
  IF ~~ THEN REPLY #65828 /* ~Нет. Я бы хотел, чтобы ты была со мной.~ */ GOTO 127
  IF ~~ THEN REPLY #65829 /* ~Пока что да. Доброго тебе дня.~ */ GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 124.2 126.1 128.1
  SAY #65830 /* ~И тебе... я полагаю...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 130 // from:
  SAY #56921 /* ~<CHARNAME>? Хочешь я что-нибудь сделаю для тебя?~ [BD56921] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #56922 /* ~Твоё общество доставляет мне удовольствие, Сафана. Присоединяйся ко мне.~ */ GOTO 131
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #56922 /* ~Твоё общество доставляет мне удовольствие, Сафана. Присоединяйся ко мне.~ */ GOTO 133
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #56923 /* ~Идём со мной. И мы обсудим в деталях всё то, что ты можешь для меня сделать.~ */ GOTO 131
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #56923 /* ~Идём со мной. И мы обсудим в деталях всё то, что ты можешь для меня сделать.~ */ GOTO 132
  IF ~~ THEN REPLY #56924 /* ~Было бы любезно с твоей стороны сделать своё «что-нибудь» подальше от меня.~ */ GOTO 135
  IF ~~ THEN REPLY #56925 /* ~Не сейчас. При необходимости я дам знать.~ */ GOTO 134
END

IF ~~ THEN BEGIN 131 // from: 130.0 130.2
  SAY #56926 /* ~Слишком много желающих моего общества, но не все желающие достойны этого. Надеюсь, ты всё ещё способен развлечь меня. Я присоединюсь к тебе, по крайней мере сейчас.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 132 // from: 130.3
  SAY #56927 /* ~Ты льстишь мне, миледи. Я пойду с тобой. Женское общество мне по особенному приятно, хотя и не думаю что это полностью взаимно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sapphana","locals",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 133 // from: 130.1
  SAY #56928 /* ~Здесь так уныло. Очень надеюсь, что я получу гораздо больше возбуждения рядом с тобой, чем тут. Я пойду с тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 134 // from: 130.5
  SAY #56929 /* ~Когда обращаешься ко мне, держи себя в руках, и попытайся проявить хоть каплю уважения, хорошо? Ведь я вполне заслуживаю этого.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 135 // from: 130.4
  SAY #56930 /* ~Ты оскорбил меня, <CHARNAME>. Даже не знаю, смогу ли я оправиться от такого.~ */
  IF ~~ THEN GOTO 136
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #56931 /* ~И вот я уже в порядке. Хм. Всё произошло слишком БЫСТРО, верно...?~ */
  IF ~~ THEN EXIT
END
