// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTIAX.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTIAX~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 43 even though they appear after this state */
~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66524 /* ~Ты хочешь чтобы Тиакс ушёл от тебя? Где в этом смысл? Его нет, говорит Тиакс, а Тиакс понимает смысл, когда он видел его.~ */
  IF ~~ THEN REPLY #66525 /* ~Оставайся здесь, Тиакс. Я приду за тобой, если ты понадобишься.~ */ GOTO 3
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("tiax")
~ THEN REPLY #66526 /* ~Возвращайся ко входу в склеп и жди моего возвращения.~ */ GOTO 5
  IF ~~ THEN REPLY #66527 /* ~Считать тебя со мной благоразумным? Я не уверен в этом, но сделаю это в любом случае - пока ты будешь сосредоточен на задаче.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66528 /* ~Ты думаешь, что Тиакс рассеянный? ТИАКС? РАССЕЯННЫЙ? Я говорю тебе нет! Тиакс так же сосредоточен, как гном с очками! Рассеянный! Цирик прольет на тебя нескончаемую смерть за это оскорбление!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #66529 /* ~Эх, о чем мы опять говорили?..?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #66530 /* ~Ты хочешь избавиться от могучего Тиакса? Как вы смеешь... подожди... Тиакс видит... умный, очень умный.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66531 /* ~Да, Тиакс будет ждать. Ждать тебя, и мы сыграем в игру по получению тел наших врагов и кровопролитию во имя Цирика.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #66532 /* ~Тиакс видит, что ты делаешь, богиня. Тиакс видит все. Ты умная, очень умная ... но ты Тиакс? Ты нет.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #66533 /* ~Так! Я буду ждать тебя в этой утробе склепа. И когда ты вернешься... мы увидим какой образ приветствия есть у Тиакса для тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 43 even though they appear after this state */
~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 7 // from:
  SAY #66534 /* ~Цирик сказал Тиаксу, что ты придешь.~ */
  IF ~~ THEN REPLY #66535 /* ~Он сказал что-нибудь еще?~ */ GOTO 8
  IF ~~ THEN REPLY #66536 /* ~Ты мне нужен. Пошли со мной.~ */ GOTO 10
  IF ~~ THEN REPLY #66537 /* ~Тогда я оставлю тебя поболтать с Цириком. Не хотелось бы прерывать этот разговор.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #66538 /* ~Множество вещей. Но это только для Тиакса и одного только Тиакса. Ты Тиакс? Тиакс так не думает.~ */
  IF ~~ THEN REPLY #66539 /* ~Присоединяйся ко мне и узнай.~ */ GOTO 10
  IF ~~ THEN REPLY #66540 /* ~Я ничего не хочу от тебя. Оставайся здесь, пока я не вернусь.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.2 8.1
  SAY #66541 /* ~Ты уходишь, да? Хорошо сыграно. Хорошо сыграно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1 8.0
  SAY #66542 /* ~Вы хочешь чтобы Тиакс остался с тобой? Или ты хочешь довести Тиакса до смерти? Возможно, Тиакс удивит тебя и приведет тебя вместо этого... Тиакс присоединится к тебе, и мы увидим, да, мы увидим.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 43 even though they appear after this state */
~  Global("BD_Spoken_Tiax","GLOBAL",0)
~ THEN BEGIN 11 // from:
  SAY #34775 /* ~Ты! Иди сюда! Тиакс приказывает тебе!~ */
  IF ~~ THEN REPLY #34776 /* ~Приветствую тебя, Тиакс. Как у тебя сегодня дела?~ */ DO ~SetGlobal("BD_Spoken_Tiax","GLOBAL",1)
~ GOTO 17
  IF ~~ THEN REPLY #34777 /* ~Ох, понятно, раз ТАК, тогда я пойду.~ */ DO ~SetGlobal("BD_Spoken_Tiax","GLOBAL",1)
~ GOTO 38
  IF ~~ THEN REPLY #34778 /* ~Никто не командует мною.~ */ DO ~SetGlobal("BD_Spoken_Tiax","GLOBAL",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #34779 /* ~Тиакс командует всеми! ВСЕМИ! ~ */
  IF ~~ THEN REPLY #34780 /* ~Как скажешь, Господин.~ */ GOTO 13
  IF ~~ THEN REPLY #34781 /* ~Хорошо, командуй мною.~ */ GOTO 13
  IF ~~ THEN REPLY #34782 /* ~Никто не командует мною.~ */ GOTO 28
  IF ~~ THEN REPLY #34783 /* ~Мы закончили.~ */ GOTO 38
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 29.2
  SAY #34784 /* ~Так-то лучше. Чем твой повелитель и хозяин может быть полезен для тебе сегодня, чернь?~ */
  IF ~~ THEN REPLY #34785 /* ~Мне нужна твоя помощь, Тиакс.~ */ GOTO 14
  IF ~~ THEN REPLY #34786 /* ~Знаешь что? Мне уже не хочется просить помощи у тебя.~ */ GOTO 38
  IF ~~ THEN REPLY #34787 /* ~На севере есть та, кто заслуживает смерти. Ее имя Каэлар Аргент. Некоторые зовут ее Сияющей Леди.~ */ GOTO 25
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #34788 /* ~Тебе нужна помощь великого и могучего Тиакса? Ха! Смешно! Ха! Ха! И еще раз ха!~ */
  IF ~~ THEN REPLY #34789 /* ~То есть ты мне не поможешь?~ */ GOTO 36
  IF ~~ THEN REPLY #34790 /* ~Знаешь, что мне в тебе нравится, Тиакс? Чувство юмора. Так ты мне поможешь?~ */ GOTO 16
  IF ~~ THEN REPLY #34791 /* ~Ты совершенно безумен.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #34792 /* ~Ты называешь Тиакса безумным? БЕЗУМНЫМ?~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #34793 /* ~Помочь тебе?~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 17 // from: 11.0
  SAY #34794 /* ~Как дела у Тиакса? Что за вопрос к повелителю всех?~ */
  IF ~~ THEN REPLY #34795 /* ~Мне не хотелось расстраивать повелителя всех своей грубостью.~ */ GOTO 18
  IF ~~ THEN REPLY #34796 /* ~Повелитель всех? Ты?~ */ GOTO 28
  IF ~~ THEN REPLY #34797 /* ~Я ценю свое время, безумец, и не собираюсь больше тратить его на тебя.~ */ GOTO 37
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #34799 /* ~Ты поступаешь мудро. Возможно, когда Тиакс возмет то, что по праву его, он помилует тебя. Теперь можешь идти.~ */
  IF ~~ THEN REPLY #34800 /* ~Перед тем как пойду, я хочу обратиться к тебе с просьбой.~ */ GOTO 19
  IF ~~ THEN REPLY #34801 /* ~Да. Я думаю, что может это и к лучшему.~ */ GOTO 38
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #34803 /* ~Ха-ха! НАКОНЕЦ-ТО <PRO_HESHE> переходит к сути дела. Тебе нужно что-то от Тиакса! Ну, что именно? Что может этот скромный слуга ВСЕМОГУЩЕГО ЦИРИКА сделать для тебя?~ */
  IF ~~ THEN REPLY #34804 /* ~Я хочу попросить тебя присоединиться ко мне в путешествии на север.~ */ GOTO 36
  IF ~~ THEN REPLY #34805 /* ~Ты веришь в то, что ты скромный?~ */ GOTO 20
  IF ~~ THEN REPLY #34806 /* ~Помоги мне убить женщину по имени Каэлар.~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #34807 /* ~НИКТО НЕ СКРОМНЕЕ ЧЕМ ТИАКС! ЦИРИК ЗАЯВИЛ ТАК!~ */
  IF ~~ THEN REPLY #34808 /* ~Как скажешь. Надеюсь ты составишь мне компанию в авантюре на севере.~ */ GOTO 21
  IF ~~ THEN REPLY #34809 /* ~Ловлю тебя на слове. Ради любопытства, что Цирик говорит о Сияющей Леди, Каэлар Аргент?~ */ GOTO 25
  IF ~~ THEN REPLY #34810 /* ~Ага, мы закончили.~ */ GOTO 38
END

IF ~~ THEN BEGIN 21 // from: 20.0 26.0
  SAY #34811 /* ~На север хочешь идти, да? И почему ты хочешь сделать это, а? А? А-а-а?~ */
  IF ~~ THEN REPLY #34812 /* ~Есть женщина по имени Каэлар, которая создает проблемы. С ней нужно разобраться.~ */ GOTO 23
  IF ~~ THEN REPLY #34813 /* ~Ты, наверное, не заметил, сидя тут в своей камере, что в городе прямо сейчас становится многолюдно.~ */ GOTO 22
  IF ~~ THEN REPLY #34814 /* ~Есть женщина, которую мне нужно убить — Сияющая Леди, Каэлар Аргент.~ */ GOTO 25
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #34815 /* ~Разум совсем покинул тебя, <CHARNAME>? Это не камера!~ */
  IF ~~ THEN GOTO 24
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 12
END

IF ~~ THEN BEGIN 23 // from: 19.2 21.0
  SAY #34816 /* ~Каэлар, говоришь? Тиакс много раз слышал это имя. По его площадке разносится эхо с именем Каэлар... Каэлар... КАЭЛАР!~ */
  IF ~~ THEN REPLY #34817 /* ~И что эти голоса говорят?~ */ GOTO 27
  IF ~~ THEN REPLY #34818 /* ~Под словом «площадка», ты на самом деле подразумеваешь «камеру тюрьмы».~ */ GOTO 24
  IF ~~ THEN REPLY #34819 /* ~Помоги мне убить Каэлар. Мы вместе заставим эти голоса замолчать.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 22.0 23.1 26.1
  SAY #34820 /* ~Это площадка! Цирик так сказал!~ */
  IF ~~ THEN REPLY #34821 /* ~Не думаю, что он так сказал...~ */ GOTO 29
  IF ~~ THEN REPLY #34822 /* ~Для одного — площадка, а для другого — тюрьма. Я могу освободить тебя, если ты поможешь мне с Каэлар.~ */ GOTO 36
  IF ~~ THEN REPLY #34823 /* ~Хорошо. Это площадка. Мне всё равно. Ты поможешь мне или нет?~ */ GOTO 36
END

IF ~~ THEN BEGIN 25 // from: 13.2 20.1 21.2
  SAY #34824 /* ~Тиакс знает Светящуюся. Светящийся странное слово, не так ли? Светящийся. Свет-ЯЩИК. Све-е-е-е-етящийся.~ */
  IF ~~ THEN REPLY #34825 /* ~Сосредоточься, Тиакс. Ты поможешь мне разобраться с Каэлар или нет?~ */ GOTO 26
  IF ~~ THEN REPLY #34826 /* ~Знаешь что? Это на самом деле немного странное. «Светящийся». Но это, как минимум, не относится к делу.~ */ GOTO 30
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34827 /* ~Ты для меня бесполезен, сумасшедший.~ */ EXTERN ~BDDYNAHJ~ 16
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34827 /* ~Ты для меня бесполезен, сумасшедший.~ */ GOTO 37
END

IF ~~ THEN BEGIN 26 // from: 23.2 25.0
  SAY #34828 /* ~Что? Ты оставишь Тиакса на его площадке?~ */
  IF ~~ THEN REPLY #34829 /* ~Я хочу, чтобы ты присоединился ко мне, чтобы выступить на север.~ */ GOTO 21
  IF ~~ THEN REPLY #34830 /* ~Ты имеешь в виду свою тюремную камеру?~ */ GOTO 24
  IF ~~ THEN REPLY #34831 /* ~Нет. Поразмыслив, лучше не надо.~ */ GOTO 38
END

IF ~~ THEN BEGIN 27 // from: 23.0
  SAY #34832 /* ~Что голоса говорят? Они говорят, что я Тиакс — повелитель этого и всех других миров!~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 12.2 15.0 17.1
  SAY #34833 /* ~Я Тиакс! ТИАКС — ПОВЕЛИТЕЛЬ ВСЕХ ЖИВУЩИХ! Цирик заявил так!~ */
  IF ~~ THEN REPLY #34834 /* ~Не думаю, что он так сказал.~ */ GOTO 29
  IF ~~ THEN REPLY #34835 /* ~Хорошо, что всем, чем ты можешь повелевать, так это только этой тюремной камерой.~ */ GOTO 29
  IF ~~ THEN REPLY #34836 /* ~Тогда докажи это. Присоединяйся ко мне в убийстве Каэлар.~ */ GOTO 36
END

IF ~~ THEN BEGIN 29 // from: 24.0 28.0 28.1
  SAY #34837 /* ~ЦИРИК ЗАЯВИЛ, ЧТО ТИАКС ПОВЕЛИТЕЛЬ ВСЕХ!~ */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34838 /* ~Я трачу свое время здесь.~ */ EXTERN ~BDDYNAHJ~ 16
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #34838 /* ~Я трачу свое время здесь.~ */ GOTO 38
  IF ~~ THEN REPLY #34839 /* ~Хорошо, хорошо. Ты повелитель всех.~ */ GOTO 13
  IF ~~ THEN REPLY #34840 /* ~Я дитя Баала, поклонник Цирика. У тебя нет власти надо мною.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 25.1 31.1
  SAY #34841 /* ~Они называли меня сумасшедшим. Они ВСЕ называли меня сумасшедшим. Тиакс покажет им. Тиакс покажет им всем...~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 31 // from: 27.0 29.3
  SAY #34842 /* ~Ха! Мой бог сразит твоего бога, глупец! И тогда Он объявит Тиакса повелителем всех!~ */
  IF ~~ THEN REPLY #34843 /* ~Он не был моим богом. Он был моим отцом.~ */ GOTO 32
  IF ~~ THEN REPLY #34844 /* ~Ты безумнее, чем твой бог. Ты понимаешь это, да?~ */ GOTO 30
  IF ~~ THEN REPLY #34845 /* ~Я убью тебя на месте, ты жалкий кусок грязи.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #34846 /* ~Это не имеет значения! Цирик уже убил его. Ха-ха!~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 30.0 32.0
  SAY #34847 /* ~Что тебе нужно от Тиакса, повелителя земли, моря и неба, отпрыск Баала?~ */
  IF ~~ THEN REPLY #34848 /* ~Я хочу, чтобы ты присоединился ко мне в путешествии на север.~ */ GOTO 36
  IF ~~ THEN REPLY #34849 /* ~Я хочу, чтобы он держался от меня как можно дальше.~ */ GOTO 38
  IF ~~ THEN REPLY #34850 /* ~Я хочу, чтобы ты помог мне найти и уничтожить Каэлар, Сияющую Леди.~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #34851 /* ~Тиакса невозможно убить! Не твоей рукой! Его жизнь принадлежит Цирику.~ */
  IF ~~ THEN REPLY #34852 /* ~Жизнь ничего не стоит для Владыки Убийств.~ */ GOTO 35
  IF ~~ THEN REPLY #34853 /* ~Пусть Цирик оставит ее себе. Уходим отсюда.~ */ GOTO 38
  IF ~~ THEN REPLY #34854 /* ~Будь у меня больше времени, ты бы уже молил своего жалкого бога о смерти. Считай себя счастливчиком, безумец.~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 33.2 34.0
  SAY #34855 /* ~Ты ничего не знаешь о Цирике или о его методах. Возможно, Тиакс сделает так, как ты просишь — поможет убить эту Сияющую Леди во имя истинного Владыки Убийств.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 14.0 16.0 19.0 24.1 24.2 28.2 33.0 35.0
  SAY #34856 /* ~Нет! Цирик поделился с Тиаксом видением! Ты обрекаешь себя на гибель, дитя Баала! Тиакс не присоединиться к тебе. Он останется тут на своей площадке, где безопасно. Цирик так заявил!~ */
  IF ~~ THEN REPLY #34857 /* ~Ты уверен?~ */ DO ~SetGlobal("bd_invited_tiax","bd0104",1)
~ GOTO 37
  IF ~~ THEN REPLY #34858 /* ~На твой разум можно было бы повлиять, если бы ты им обладал.~ */ DO ~SetGlobal("bd_invited_tiax","bd0104",1)
~ GOTO 38
  IF ~~ THEN REPLY #34859 /* ~Ты бесполезен, как и твой бог.~ */ DO ~SetGlobal("bd_invited_tiax","bd0104",1)
~ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 17.2 25.3 36.0
  SAY #34860 /* ~Тиакс всё сказал! Прочь!~ */
  IF ~~ THEN DO ~AddJournalEntry(61621,INFO)
~ EXIT
  IF ~  Alignment(Player1,MASK_CHAOTIC)
~ THEN DO ~AddJournalEntry(61622,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 11.1 12.3 13.1 18.1 20.2 26.2 29.1 33.1 34.1 34.2 36.1 36.2
  SAY #34861 /* ~БОЙСЯ ТЕМНОГО СОЛНЦА!~ */
  IF ~~ THEN DO ~AddJournalEntry(61621,INFO)
~ EXIT
  IF ~  Alignment(Player1,MASK_CHAOTIC)
~ THEN DO ~AddJournalEntry(61622,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~AddJournalEntry(61621,INFO)
~ EXTERN ~BDDYNAHJ~ 17
  IF ~  Alignment(Player1,MASK_CHAOTIC)
IsValidForPartyDialogue("Dynaheir")
~ THEN DO ~AddJournalEntry(61622,INFO)
~ EXTERN ~BDDYNAHJ~ 17
END

IF WEIGHT #4 /* Triggers after states #: 43 even though they appear after this state */
~  Global("BD_Spoken_Tiax","GLOBAL",1)
~ THEN BEGIN 39 // from:
  SAY #39841 /* ~Рад встрече. Что Тиакс может сделать для тебя в это прекрасное время суток?~ */
  IF ~~ THEN REPLY #39842 /* ~Ты в порядке?~ */ GOTO 40
  IF ~~ THEN REPLY #39843 /* ~Я хочу, чтобы ты присоединился ко мне в приключении, Тиакс. Цирик обещал славу всем, кто сражается на моей стороне.~ */ GOTO 41
  IF ~~ THEN REPLY #39844 /* ~В этом подземелье нет ничего, что бы ты мог сделать для меня или кого-то другого.~ */ GOTO 45
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #39845 /* ~С Тиаксом всё в порядке? С Тиаксом более чем всё в порядке! Все будут преклоняться перед силой и славой Тиакса, когда Тиакс будет править!~ */
  IF ~~ THEN GOTO 42
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 18
END

IF ~~ THEN BEGIN 41 // from: 39.1
  SAY #39846 /* ~Цирик сказал это тебе? Как ты смеешь перепрыгивать через голову Тиакса! Тиакс сотрет твои кости в порошок, ты разверстая скумбрия!~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 40.0 41.0
  SAY #39847 /* ~УМРИ! УМРИ ВО ИМЯ ТИАКСА!~ */
  IF ~~ THEN DO ~SetGlobal("BD_TIAX_FAIL","LOCALS",1)
ClearAllActions()
StartCutSceneMode()
PlaySound("tiaxx39")
SetSequence(SEQ_ATTACK)
Wait(1)
PlaySound("tiaxx39")
SetSequence(SEQ_ATTACK)
Wait(1)
SetSequence(SEQ_ATTACK)
Wait(2)
EndCutSceneMode()
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_TIAX_FAIL","LOCALS",1)
~ THEN BEGIN 43 // from:
  SAY #39848 /* ~Тебе повезло, что Тиакс решил дождаться своей судьбы в этой камере. Но твоей удаче придет конец, когда он будет править. Трепещи и дрожи от ужаса — этот день приближается!~ */
  IF ~~ THEN DO ~SetGlobal("BD_TIAX_FAIL","LOCALS",2)
~ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0 46.0
  SAY #39849 /* ~А теперь уходи. Тиаксу нужно поспать.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Face(SW)
SmallWait(1)
MoveToPoint([559.761])
Face(SE)
SmallWait(1)
MoveToPoint([615.782])
Face(NW)
SmallWait(1)
MoveToPoint([554.748])
PlaySound("HIT_03A")
ReallyForceSpellRES("bdgassa1",Myself)
~ EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN DO ~DialogueInterrupt(FALSE)
Face(SW)
SmallWait(1)
MoveToPoint([559.761])
Face(SE)
SmallWait(1)
MoveToPoint([615.782])
Face(NW)
SmallWait(1)
MoveToPoint([554.748])
PlaySound("HIT_03A")
ReallyForceSpellRES("bdgassa1",Myself)
~ EXTERN ~BDSAFANJ~ 13
END

IF ~~ THEN BEGIN 45 // from: 39.2
  SAY #39850 /* ~Это по-твоему подземелье? Что за вздор? Это не подземелье — это бьющееся сердце всего Торила. И Тиакс находится в этом сердце, купаясь в крови живущих!~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #39851 /* ~ХА-ХА-ХА-ХА-ХА-ХА-ХА!~ */
  IF ~~ THEN GOTO 44
END
