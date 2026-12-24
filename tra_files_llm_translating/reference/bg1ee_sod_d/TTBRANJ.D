// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TTBRANJ.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TTBRANJ~

IF ~  Global("TutorialLesson","GLOBAL",23)
~ THEN BEGIN 0 // from:
  SAY #30067 /* ~Жреческие заклинания произносятся точно так же, как и заклинания волшебников. Я освежу твою память на случай, если вдруг ты уже не помнишь.~ [TTBRAN02] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30068 /* ~Нажми на мою кнопку чтения заклинаний, выбери заклинание и щелкни левой кнопкой мыши по своей цели. Моя кнопка чтения заклинаний — это значок со звездочками в нижней части игрового экрана. Чтобы получить доступ к моим заклинаниям, тебе следует выбрать меня.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #30070 /* ~А теперь попробуй прочитать заклинание на Белта. Скорее всего, он слегка ранен предыдущим заклинанием, так что тебе нужно использовать одно из моих исцеляющих заклинаний. Давай, прочти исцеляющее заклинание на Белта или кого-нибудь еще, это неважно. (Если необходимо, ты можешь отдохнуть, чтобы восстановить исцеляющие заклинания).~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
SetGlobal("TutorialLesson","GLOBAL",24)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",24)
~ THEN BEGIN 3 // from:
  SAY #30071 /* ~Заклинание все еще не прочитано. Нажми на мою кнопку чтения заклинаний, выбери исцеляющее заклинание и щелкни левой кнопкой мыши по объекту. Если нужных заклинаний нет в памяти, отдохни, чтобы их запомнить.~ [TTBRAN03] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",25)
~ THEN BEGIN 4 // from:
  SAY #30073 /* ~Хорошо! А теперь я коротко расскажу, как запоминать жреческие заклинания.~ [TTBRAN04] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #30074 /* ~Все заклинатели (кроме колдунов и шаманов) для запоминания заклинаний должны использовать кнопку отдыха в левой панели, предварительно выбрав необходимые заклинания на страницах книги волшебника или свитка жреца. Выбери в левой части игрового экрана значок книги волшебника или свитка жреца.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #30076 /* ~Выбери заклинания, которые хочешь запомнить, а потом нажми на кнопку отдыха. По окончании отдыха все заклинания будут запомнены.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #30078 /* ~Попробуй прямо сейчас запомнить несколько заклинаний.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",20)
SetGlobal("TutorialLesson","GLOBAL",26)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",26)
~ THEN BEGIN 8 // from:
  SAY #30079 /* ~Тебе нужно отдохнуть. Кнопка отдыха доступна в левой панели.~ [TTBRAN05] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",27)
~ THEN BEGIN 9 // from:
  SAY #30080 /* ~Отлично. Выбранные заклинания будут снова запоминаться во время каждого отдыха, а использованные будут восстанавливаться. А теперь перейдем к другой способности. Важнейшей для класса священников — способности «Изгнание нежити».~ [TTBRAN06] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #30081 /* ~Паладины также обладают способностью «Изгнание нежити». После нажатия на этот значок многие из живых мертвецов обратятся в бегство или даже будут уничтожены. Священнослужители злого мировоззрения, наоборот, с помощью этой способности могут подчинять таких созданий, превращая их из врагов в союзников.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #30082 /* ~В этом режиме персонаж может передвигаться как угодно. Но любые другие действия, такие как атака или чтение заклинаний, отключат эту способность.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #30083 /* ~Сейчас я вызову скелета. Попытайся уничтожить его при помощи моей способности «Изгнание нежити».~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
SetGlobal("TutorialLesson","GLOBAL",28)
CreateCreatureObjectEffect("ttskel","SPRAISED","ttxan")
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  Global("TutorialLesson","GLOBAL",28)
!Dead("ttskel")
~ THEN BEGIN 13 // from:
  SAY #30084 /* ~Скелет до сих пор не уничтожен. Что не так? Кнопка способности «Изгнание нежити» — это значок с изображением черепа в нижней части игрового экрана.~ [TTBRAN07] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",15)
ClickLButtonObject(Myself,INSTANT)
~ EXIT
END

IF ~  PartyHasItem("ttwand")
Global("GotWand","LOCALS",0)
~ THEN BEGIN 14 // from:
  SAY #30085 /* ~Это жезл. Тебе надо отдать его Ксану для опознания, чтобы выяснить, что это за жезл. Жезлы можно помещать в ячейки быстрого доступа, если твой класс позволяет их использовать.~ [TTBRAN08] */
  IF ~~ THEN DO ~SetGlobal("GotWand","LOCALS",1)
~ EXIT
END

IF ~  HPPercentLT(Myself,50)
Global("Hurt","LOCALS",0)
AreaCheck("TU0018")
~ THEN BEGIN 15 // from:
  SAY #30086 /* ~Я серьезно ранена. Тебе необходимо использовать мои заклинания лечения, чтобы исцелить меня.~ [TTBRAN09] */
  IF ~~ THEN DO ~SetGlobal("Hurt","LOCALS",1)
~ EXIT
END
