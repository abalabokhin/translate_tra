// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TTXANJ.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TTXANJ~

IF ~  Global("TutorialLesson","GLOBAL",14)
~ THEN BEGIN 0 // from:
  SAY #30146 /* ~Мой первый урок будет касаться чтения заклинаний.~ [TTXAN02] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30147 /* ~Нажми на мою кнопку чтения заклинаний, выбери заклинание и щелкни левой кнопкой мыши по своей цели. Моя кнопка чтения заклинаний — это значок со звездочками в нижней части игрового экрана. Чтобы получить доступ к моим заклинаниям, тебе следует выбрать меня.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #30149 /* ~Ты также можешь настроить быстрые заклинания, щелкнув правой кнопкой мыши по ячейке быстрых заклинаний. Появится список запомненных заклинаний, которые можно выбрать. Если таковых не окажется, значит, персонаж либо не имеет в памяти заклинаний, либо не может произносить их, пока не достигнет более высокого уровня.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #30151 /* ~Чтобы произнести быстрое заклинание, щелкни левой кнопкой мыши по соответствующей ячейке быстрого заклинания и выбери объект.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #30153 /* ~А теперь попробуй произнести заклинание. Выбери любое из доступных заклинаний и прочти его на Белта.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",15)
SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",15)
~ THEN BEGIN 5 // from:
  SAY #30154 /* ~Заклинание еще не прочитано на Белта. Нажми на мою кнопку чтения заклинаний, выбери заклинание и щелкни левой кнопкой мыши по объекту.~ [TTXAN03] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",16)
~ THEN BEGIN 6 // from:
  SAY #30156 /* ~Прекрасно. А теперь я научу тебя запоминать заклинания.~ [TTXAN04] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #30157 /* ~Все заклинатели (кроме колдунов и шаманов) для запоминания заклинаний должны использовать кнопку отдыха в левой панели, предварительно выбрав необходимые заклинания на страницах книги волшебника или свитка жреца. Выбери в левой части игрового экрана значок книги волшебника или свитка жреца.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #30158 /* ~Выбери заклинания, которые хочешь запомнить, а потом нажми на кнопку отдыха. По окончании отдыха все заклинания будут запомнены.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #30160 /* ~Попробуй прямо сейчас запомнить несколько заклинаний.~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",17)
SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",17)
~ THEN BEGIN 10 // from:
  SAY #30161 /* ~Тебе нужно отдохнуть. Кнопка отдыха доступна в левой панели.~ [TTXAN05] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",18)
~ THEN BEGIN 11 // from:
  SAY #30162 /* ~Отлично! Теперь я научу тебя запоминать заклинания. В моем инвентаре есть свиток с заклинанием «Пламенная стрела».~ [TTXAN06] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #30163 /* ~Щелкни по свитку правой кнопкой мыши, чтобы открылось окно описания предмета. В нижней части этого окна ты увидишь кнопку с надписью «Запись заклинания». Нажми на нее, и маг получит возможность произносить заклинание «Пламенная стрела» (после того, как запомнит его, конечно же).~ */
  IF ~~ THEN GOTO 20
END

IF ~  Global("TutorialLesson","GLOBAL",19)
~ THEN BEGIN 13 // from:
  SAY #30165 /* ~Заклинание еще не записано в книгу. Запомни, просто щелкни по свитку правой кнопкой мыши, а потом нажми на кнопку «Запись заклинания» в нижней части окна описания предмета.~ [TTXAN07] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",20)
~ THEN BEGIN 14 // from:
  SAY #30167 /* ~Отлично. Теперь я научу тебя опознавать предметы. Когда тебе попадется магический предмет, это еще не значит, что ты сразу будешь знать, что он из себя представляет. Чтобы это выяснить, сначала нужно щелкнуть по нему правой кнопкой мыши.~ [TTXAN08] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #30169 /* ~В нижней части окна описания предмета ты увидишь кнопку с надписью «Опознание». Щелкни по ней левой кнопкой мыши. Если тот, у кого находится этот предмет, владеет заклинанием или свитком опознания, предмет будет опознан.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #30171 /* ~Барды и персонажи с высокими показателями мудрости и интеллекта иногда могут автоматически опознать предмет при внимательном изучении.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #30172 /* ~В моем инвентаре есть неопознанный щит. Кроме того, у меня есть заклинание «Опознание». Я дам тебе немного времени на попытку опознать щит.~ */
  IF ~~ THEN DO ~CreateItem("TTSHLD01",0,0,0)
CreateItem("SCRL75",0,0,0)
SetGlobal("TutorialLesson","GLOBAL",21)
SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  PartyHasItem("ttscrl02")
Global("GotScroll","LOCALS",0)
~ THEN BEGIN 18 // from:
  SAY #30173 /* ~Это свиток с заклинанием «Призывание монстров». Попробуй записать его в книгу.~ [TTXAN09] */
  IF ~~ THEN DO ~SetGlobal("GotScroll","LOCALS",1)
~ EXIT
END

IF ~  HPPercentLT(Myself,50)
Global("Hurt","LOCALS",0)
~ THEN BEGIN 19 // from:
  SAY #30180 /* ~Я ранен. Ох. Тебе надо использовать заклинания лечения Бранвен, чтобы исцелить меня.~ */
  IF ~~ THEN DO ~SetGlobal("Hurt","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.0
  SAY #30174 /* ~При попытке выучить новое заклинание есть вероятность потерпеть неудачу. Это означает, что свиток использован, и маг не запомнит заклинание. Со мной такого не случится, но в реальном мире успех или провал будут зависеть только от показателя интеллекта персонажа.~ */
  IF ~~ THEN DO ~CreateItem("TTSCRL01",0,0,0)
SetGlobal("TutorialLesson","GLOBAL",19)
SetGlobalTimer("TutorialWait","GLOBAL",15)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",21)
~ THEN BEGIN 21 // from:
  SAY #30175 /* ~Ты еще не опознал щит. Чтобы сделать это, щелкни по нему правой кнопкой мыши и выбери пункт «Опознание». Если тебе нечем опознать его, открой книгу заклинаний и запомни нужное заклинание.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END
