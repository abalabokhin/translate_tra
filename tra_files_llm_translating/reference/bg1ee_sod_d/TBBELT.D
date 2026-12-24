// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TBBELT.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TBBELT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #29981 /* ~Приветствую и добро пожаловать в расширенное издание Врат Балдура.~ [TTBELT01] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #29982 /* ~Понимаю, тебе не терпится начать. Мужчине твоей профессии не будет комфортно от пребывания взаперти в таком замке.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #29983 /* ~Но прежде, чем ты уйдешь, я обязан убедиться, готов ли ты к тому, что ждет тебя в мире расширенного издания Врат Балдура.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #29984 /* ~В расширенном издании Врат Балдура используется 2-я редакция правил AD&D. Сначала это может показаться сложным для восприятия, но я познакомлю тебя с основными правилами и интерфейсом игры.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #29986 /* ~Начнем с функции паузы. Приостановить игру можно в любой момент, нажав на значок с часами в левом нижнем углу игрового экрана.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #29987 /* ~Снять игру с паузы можно точно таким же образом.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29988 /* ~Пауза очень полезна во время боя, поскольку дает возможность грамотно спланировать дальнейшие действия. В режиме паузы удобнее всего отдавать команды.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #31487 /* ~После отключения паузы персонажи начнут выполнять полученные указания. Если не использовать режим паузы, игра может показаться слишком сложной.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #29991 /* ~Почему бы не поэкспериментировать с паузой прямо сейчас, нажимая на часы перед тем, как задать персонажу направление движения? Когда закончишь, нажми на меня, чтобы продолжить наш разговор.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",1)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #29992 /* ~Следующая тема будет о том, как отличить врагов от тех, с кем можно поговорить. У врагов внизу будут красные круги, а у предполагаемых собеседников — голубые.~ [TTBELT05] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 10 // from: 62.0
  SAY #29994 /* ~Взаимодействия с окружающими по умолчанию заключаются в разговоре, если объект нейтрален, и в атаке, если объект враждебен. Чтобы поговорить с нейтральным персонажем (обозначается голубым кругом), нужно нажать на него.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #29996 /* ~Чтобы атаковать враждебного персонажа, нужно просто нажать на него. Чтобы атаковать нейтрального персонажа, нужно выбрать значок с оружием в нижней части игрового экрана и нажать на объект.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #29998 /* ~А сейчас давай попробуем. Нажми на моего слугу, чтобы начать разговор. Слуга Джоспил! Иди сюда немедленно.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",2)
CreateCreature("TTSER1",[471.453],E)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",3)
~ THEN BEGIN 13 // from:
  SAY #29999 /* ~Теперь я хочу рассказать про экран снаряжения.~ [TTBELT06] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #30001 /* ~Ты можешь просмотреть экран снаряжения, нажав на значок с изображением рюкзака в левой части игрового экрана.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #30003 /* ~Пробегись взглядом по экрану снаряжения. Чтобы выйти из него, просто нажми кнопку возврата к игре в левом верхнем углу.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",4)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",4)
~ THEN BEGIN 16 // from:
  SAY #30005 /* ~Чтобы надеть предмет, нужно перетащить его в одну из соответствующих ячеек вокруг фигуры персонажа на экране снаряжения.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #30007 /* ~Закончив экипировку, надо выбрать оружие, которое будет использоваться, нажав на ячейку быстрого оружия в нижней части игрового экрана. Вокруг активного оружия появится зеленый прямоугольник, оранжевый прямоугольник означает переход в режим боя.~ */
  IF ~~ THEN GOTO 18
  IF ~  False()
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #30008 /* ~А сейчас возьми в руки оружие, которое я дам тебе.~ */
  IF ~~ THEN DO ~SetGlobal("GiveTTWeapon","TU0015",1)
SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",5)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",5)
~ THEN BEGIN 19 // from:
  SAY #30010 /* ~Твое оружие еще не готово к использованию. Запомни, просто нажми на значок с изображением рюкзака в левой части игрового экрана и ты увидишь свое оружие в нижней части экрана снаряжения.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #30012 /* ~Нажми на оружие, чтобы захватить его. Затем нажми на фигуру персонажа, и предмет будет помещен в соответствующую ячейку. Ты также можешь нажать и перетащить оружие в конкретную ячейку.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",6)
~ THEN BEGIN 21 // from:
  SAY #30014 /* ~Отлично! Теперь настало время нам подняться по лестнице. Если нажмешь на лестницу, ты увидишь, что появится значок со ступеньками.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #30016 /* ~Когда появляется такой значок, это означает, что можно выполнить какое-то другое действие, кроме движения.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #30018 /* ~Если нажать на ступеньки, персонаж поднимется по лестнице и перейдет на следующий этаж.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",7)
TriggerActivation("TRAN0016a",TRUE)
TriggerActivation("TRAN0016b",TRUE)
TriggerActivation("INFO0016a",FALSE)
TriggerActivation("INFO0016b",FALSE)
DialogueInterrupt(FALSE)
MoveToObjectNoInterrupt("Tran0016b")
SetGlobalTimer("TutorialWait","GLOBAL",3)
DialogueInterrupt(TRUE)
EndCutSceneMode()
MoveBetweenAreas("TU0016",[876.394],S)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  False()
~ THEN BEGIN 24 // from:
  SAY #30019 /* ~Что ты там медлишь? Поднимайся по лестнице.~ [TTBELT10] */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",7)
~ THEN BEGIN 25 // from:
  SAY #30020 /* ~А теперь перейдем к следующей части обучения, к дневнику. Проверь свой дневник.~ [TTBELT11] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #30022 /* ~Чтобы не упустить какую-либо важную информацию, многие подробности будут автоматически заноситься в дневник. Для просмотра дневника нужно нажать на значок с изображением пера в левой части игрового экрана.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #30023 /* ~Записи разнесены по главам, информация о каждом событии будет содержаться в той главе, в которой оно произошло. Кроме того, они делятся на пометки о заданиях и сообщения о ходе основного сюжета.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #30024 /* ~Записи о ходе основного сюжета остаются в дневнике навсегда и служат напоминанием обо всех важных событиях, произошедших в жизни главного героя.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #30025 /* ~Записи о заданиях добавляются в дневник, когда задание начинается, и удаляются по его завершении. После этого появляется запись в разделе выполненных заданий.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #30026 /* ~Если заглянешь в свой дневник сейчас, увидишь, что там появилась запись, напоминающая о необходимости закончить боевую подготовку. Когда она будет завершена, запись исчезнет.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",8)
~ UNSOLVED_JOURNAL #30177 /* ~Напоминание от Белта
Это напоминание от Белта о необходимости закончить боевую подготовку.~ */ EXIT
END

IF WEIGHT #11 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",8)
~ THEN BEGIN 31 // from:
  SAY #30027 /* ~Очень хорошо. А теперь первый урок боя. Бревин, мой инструктор боевых искусств, сейчас поднимется по лестнице. Тебе нужно ударить его, а потом заглянуть в свой дневник.~ [TTBELT12] */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",9)
CreateCreature("TTSER2",[613.181],SE)
~ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",10)
~ THEN BEGIN 32 // from:
  SAY #30028 /* ~Отлично! А теперь открой дневник и взгляни на его обновления. Только проверь и задания, и общие записи, ведь там содержится разная информация.~ [TTBELT13] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",11)
AddJournalEntry(30177,QUEST_DONE)
~ JOURNAL #30178 /* ~Обучение
Дневник служит для регистрации всех событий, происходящих в ходе игры. Записи дневника подразделяются на четыре категории:

Задания: эти записи относятся к полученным, но еще не выполненным заданиям.

Выполненные задания: эти записи относятся к уже выполненным заданиям.

Дневник: сюда заносятся записи о развитии сюжетной линии игры.

Свои заметки: эти записи можно делать самостоятельно.~ */ EXIT
END

IF WEIGHT #13 /* Triggers after states #: 61 60 37 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",11)
~ THEN BEGIN 33 // from:
  SAY #30030 /* ~Теперь давай проверим экран карты. Чтобы открыть его, просто нажми на значок карты, второй сверху в левой части игрового экрана. Будет показана область, в которой ты сейчас находишься.~ [TTBELT14] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #30032 /* ~Оказавшись на экране карты, в правом верхнем углу ты увидишь значок карты мира. Нажав на него, тебе откроется карта мира, на которой отображены все области, известные тебе на данный момент.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #30034 /* ~Также на экране карты ты можешь переместить обзор со своего текущего местоположения. Это гораздо удобнее, чем пролистывать всю карту, чтобы перейти к удаленной точке местности.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #30035 /* ~Дам тебе немного времени, чтобы всё это попробовать.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",12)
~ EXIT
END

IF WEIGHT #0 ~  Global("TutorialLesson","GLOBAL",12)
~ THEN BEGIN 37 // from:
  SAY #30037 /* ~Еще один экран, который будет тебе интересен — экран с данными персонажа. На него можно попасть, нажав на значок с изображением головы в левой части игрового экрана.~ [TTBELT02] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #30038 /* ~Экран с этими данными содержит всё, что нужно знать о персонаже. Здесь также находятся кнопки экспорта и дополнительной информации.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #30039 /* ~Кнопка экспорта сохраняет файл персонажа для использования в новой игре. Это НЕ способ сохранения игры, а возможность перенести полюбившегося персонажа из одной игры в другую.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #30040 /* ~На экране информации отображается статистика боев и предыстория персонажа.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",THREE_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",13)
~ EXIT
END

IF WEIGHT #14 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",13)
~ THEN BEGIN 41 // from:
  SAY #30041 /* ~Последний значок, о котором стоит упомянуть сейчас, это значок настроек. Его можно увидеть в левой части игрового экрана. На экране настроек ты получишь возможность сохранять и загружать игру, а также изменять настройки графики, звука и игрового процесса.~ [TTBELT15] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #30042 /* ~Во время приключений к тебе могут присоединиться другие персонажи. На самом деле, пройти расширенное издание Врат Балдура без компаньонов — крайне сложно.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #30043 /* ~А теперь я представлю тебя Ксану, эльфийскому магу. Он присоединится к тебе и покажет, как запоминать и произносить заклинания.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",14)
Activate("ttxan")
~ EXIT
END

IF WEIGHT #15 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",22)
~ THEN BEGIN 44 // from:
  SAY #30044 /* ~Теперь, когда ты всё знаешь об использовании заклинаний волшебников, я представлю тебя жрице. Ее зовут Бранвен, и она научит тебя использовать способности священников.~ [TTBELT16] */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",23)
Activate("ttbran")
~ EXIT
END

IF WEIGHT #16 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",28)
Dead("ttskel")
~ THEN BEGIN 45 // from:
  SAY #30045 /* ~Превосходно, скелет уничтожен. А теперь я представлю тебя неожиданной гостье. Это подруга твоего детства, Имоен!~ [TTBELT17] */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #30046 /* ~Мы будем ждать тебя на следующем этаже, так что поднимайся скорее.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",29)
TriggerActivation("TRAN0017a",TRUE)
TriggerActivation("TRAN0017b",TRUE)
TriggerActivation("INFO0017a",FALSE)
TriggerActivation("INFO0017b",FALSE)
MoveToObjectNoInterrupt("Tran0017b")
SetGlobalTimer("TutorialWait","GLOBAL",3)
DialogueInterrupt(TRUE)
EndCutSceneMode()
MoveBetweenAreas("TU0017",[550.360],S)
~ EXIT
END

IF WEIGHT #17 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",37)
~ THEN BEGIN 47 // from:
  SAY #30047 /* ~Ты прекрасно справляешься. А теперь я представлю тебя еще двоим персонажам, Минску и Джахейре.~ [TTBELT18] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #30048 /* ~Они обучат тебя еще кое-чему, а потом придет время для последнего испытания.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",38)
Activate("ttjaheir")
Activate("ttminsc")
~ EXIT
END

IF WEIGHT #18 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",39)
~ THEN BEGIN 49 // from:
  SAY #30049 /* ~До сих пор у тебя были неплохие результаты, но кое-что еще впереди. При выборе нескольких персонажей, ты увидишь, что в нижней части игрового экрана появляется список построений группы.~ [TTBELT19] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #30050 /* ~Просто выбери одно из этих построений, и тогда при передвижении группой персонажи всегда будут держать это построение.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #30052 /* ~Чтобы получить доступ к большему количеству типов построений, нужно нажать на одну из кнопок построений.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #30053 /* ~Дам тебе немного времени поэкспериментировать с типами построений. Затем мы перейдем к заключительному испытанию.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",40)
~ EXIT
END

IF WEIGHT #19 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",40)
~ THEN BEGIN 53 // from:
  SAY #30054 /* ~Что ж, ладно. Хватит уроков, пришло время испытания.~ [TTBELT20] */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",42)
ClearAllActions()
SetGlobalTimer("TutorialWait","GLOBAL",ONE_MINUTE)
StartCutSceneMode()
StartCutSceneEx("ttcut01",FALSE)
~ EXIT
END

IF WEIGHT #20 /* Triggers after states #: 61 60 even though they appear after this state */
~  Global("TutorialLesson","GLOBAL",42)
~ THEN BEGIN 54 // from:
  SAY #30055 /* ~Теперь я разрешаю тебе спуститься в подвал. Именно там будет проходить твое заключительное испытание.~ [TTBELT21] */
  IF ~~ THEN DO ~TriggerActivation("TRAN0016a",FALSE)
TriggerActivation("TRAN0016b",FALSE)
TriggerActivation("INFO0016a",TRUE)
TriggerActivation("INFO0016b",TRUE)
~ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #30056 /* ~В подвале находится драгоценный ЗВЕЗДЧАТЫЙ САПФИР. Тебе надо достать его из сокровищницы.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #30057 /* ~Сокровищница заперта и защищена от взлома, поэтому сперва тебе придется найти ключ. Чтобы добиться успеха, тебе понадобятся все твои навыки.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #30058 /* ~Когда ты спустишься по лестнице, игра АВТОМАТИЧЕСКИ СОХРАНИТСЯ. Это будет происходить каждый раз при переходе из одной важной игровой локации в другую. Таким образом, ты сможешь перезапускать игру с момента своего последнего перехода между локациями.~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #30059 /* ~Ну вот, дверь в подвал открыта. Запомни, если погибнешь в подвале, ты сможешь перезапустить игру, используя ячейку автосохранения.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",43)
TakePartyItemAll("MONHP1")
~ UNSOLVED_JOURNAL #31698 /* ~Обучение
Достать звездчатый сапфир для Белта. Получив драгоценный камень, нужно подняться наверх, чтобы поговорить с Белтом и завершить обучение. В поисках звездчатого сапфира персонажам придется использовать много различных способностей. Не стоит забывать про использование кнопки подсказки в правом нижнем углу игрового экрана для подсвечивания объектов, с которыми можно взаимодействовать. Чтобы начать всё сначала, с момента спуска в подвал, нужно загрузить автосохранение.~ */ EXIT
END

IF WEIGHT #21 /* Triggers after states #: 61 60 even though they appear after this state */
~  PartyHasItem("TTTREAS")
~ THEN BEGIN 59 // from:
  SAY #30060 /* ~Превосходно. Твое обучение завершено. Теперь ты можешь начать свои приключения и вернешься в главное меню игры. Желаю тебе успехов в расширенном издании Врат Балдура!~ [TTBELT22] */
  IF ~~ THEN DO ~EraseJournalEntry(30179)
SetGlobal("TutorialLesson","GLOBAL",44)
~ EXIT
END

IF WEIGHT #1 ~  Global("Attacked","LOCALS",1)
~ THEN BEGIN 60 // from:
  SAY #30061 /* ~Не занимайся ерундой. Я твой наставник, даже не пытайся нападать на меня.~ [TTBELT03] */
  IF ~~ THEN DO ~SetGlobal("Attacked","LOCALS",0)
ClearAllActions()
~ EXIT
END

IF WEIGHT #2 ~  Global("TutorialLesson","GLOBAL",2)
~ THEN BEGIN 61 // from:
  SAY #30062 /* ~Поговори с моим слугой, а не со мной.~ [TTBELT04] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from: 9.0
  SAY #30063 /* ~Некоторые опции в настройках позволяют убрать эти круги, чтобы их присутствие не отвлекало от игрового процесса. Однако во время паузы круги будут отображаться всегда.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 63 // from: 17.1
  SAY #30064 /* ~А сейчас возьми в руки кинжал, который я дам тебе.~ */
  IF ~~ THEN DO ~GiveItemCreate("Dagg01",Player1,0,0,0)
SetGlobalTimer("TutorialWait","GLOBAL",FOUR_MINUTES)
SetGlobal("TutorialLesson","GLOBAL",5)
~ EXIT
END

IF WEIGHT #22 ~  Global("TutorialLesson","GLOBAL",43)
!PartyHasItem("TTTREAS")
~ THEN BEGIN 64 // from:
  SAY #30065 /* ~У тебя еще нет драгоценного камня из сокровищницы подвала. Возвращайся, когда он у тебя будет.~ */
  IF ~~ THEN EXIT
END
