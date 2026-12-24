// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHALASA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHALASA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 19 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67273 /* ~Давайте покажем этим освободителям, на что способны солдаты Вотердипа!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 19 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66683 /* ~Солдаты Вотердипа, ко мне! Конец Освободительного похода Каэлар близок!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 19 even though they appear after this state */
~  AreaCheck("bd3000")
~ THEN BEGIN 2 // from:
  SAY #47904 /* ~Что за сборище жалких младенцев! Я никогда не видела худшего во всей своей карьере!~ [BD48454] */
  IF ~  Global("BD_TROOP_TRAIN","BD3000",0)
~ THEN REPLY #47905 /* ~Проблемы, дозорная?~ */ GOTO 3
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_PAPER","GLOBAL",1)
~ THEN REPLY #58235 /* ~Это твой лист бумаги?~ */ GOTO 20
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_halasan_story","global",1)
~ THEN REPLY #58236 /* ~Почему вы присоединились к маршу против Освободительного похода?~ */ GOTO 24
  IF ~  Global("BD_TROOP_TRAIN","BD3000",1)
GlobalLT("BD_TROOPS_TRAINED","BD3000",6)
~ THEN REPLY #48097 /* ~Я сделаю всё возможное, чтобы привести их в форму.~ */ GOTO 9
  IF ~  Global("BD_TROOP_TRAIN","BD3000",1)
GlobalGT("BD_TROOPS_TRAINED","BD3000",5)
~ THEN REPLY #48098 /* ~Я закончил тренировать рекрутов.~ */ GOTO 10
  IF ~~ THEN REPLY #58237 /* ~Удачи с ними, дозорная.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47908 /* ~Ты сам видишь. Они из Даггерфорда - и не привыкли к занятиям и дисциплине, которые мы получаем в Вотердипе.~ */
  IF ~~ THEN REPLY #47909 /* ~Ты сможешь привести их в форму?~ */ GOTO 4
  IF ~~ THEN REPLY #47910 /* ~Тебе стоило бы их отправить обратно в Даггерфорд.~ */ GOTO 6
  IF ~~ THEN REPLY #47911 /* ~Отправь их в авангард. Они умрут в первой волне, но, по крайне мере, утомят врага.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #47912 /* ~Я делаю всё возможное, но у меня есть и другие обязанности. Этой партии, возможно, придётся разобраться самостоятельно.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #47913 /* ~Ха! Какое у тебя пронзительное чувство юмора. Ты шутишь, да...?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.1 4.0 5.0
  SAY #47914 /* ~Я бы с радостью отправила бы их обратно в Даггерфорд, но у нас каждый солдат на счету. Даже такие бесполезные, как эти.~ */
  IF ~~ THEN REPLY #47915 /* ~Может быть, я мог бы попробовать их потренировать?~ */ GOTO 8
  IF ~~ THEN REPLY #47916 /* ~Почему бы мне не потренировать их немного? Я точно не сделаю хуже.~ */ GOTO 8
  IF ~~ THEN REPLY #47917 /* ~Позволь мне позаниматься с ними. Я им покажу настояющую дисциплину.~ */ GOTO 8
  IF ~~ THEN REPLY #47918 /* ~Удачи с ними, дозорная. Мне нужно идти.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 2.5 6.3
  SAY #47919 /* ~Я сделаю всё возможное. Ну что, бойцы, продолжайте в том же духе!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1 6.2
  SAY #47920 /* ~Ты герой Врат Балдура. Почему бы и нет? Поговори со мной, когда закончишь обучать их боевой подготовке, и мы посмотрим, что у тебя получилось. Свободен!~ [BD47920] */
  IF ~~ THEN DO ~AddJournalEntry(61854,QUEST)
SetGlobal("BD_TROOP_TRAIN","BD3000",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.3
  SAY #48099 /* ~Тогда займись этим!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.4
  SAY #48100 /* ~Давай посмотрим, что у тебя из этого вышло.~ */
  IF ~~ THEN GOTO 17
  IF ~  GlobalGT("BD_FIGHTERS_SKILL","BD3000",5)
GlobalLT("BD_FIGHTERS_SKILL","BD3000",10)
~ THEN GOTO 14
  IF ~  GlobalGT("BD_FIGHTERS_SKILL","BD3000",9)
~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.2
  SAY #48101 /* ~Невероятно! Я не думала, что можно привести этот сброд в форму, но тебе это удалось.~ [BD48101] */
  IF ~~ THEN REPLY #48102 /* ~На это ушло некоторое время и стоило терпения, но я доволен результатом.~ */ GOTO 12
  IF ~~ THEN REPLY #48103 /* ~Мне удалось, не так ли?~ */ GOTO 12
  IF ~~ THEN REPLY #48104 /* ~Это было нелегко. Я заслуживаю вознаграждение.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #48105 /* ~Эта деревенщина и впрямь может прикрыть мне спину в бою, и всё благодаря тебе. Вот, возьми. Мне это не понадобится, но тебе может пригодиться.~ [BD48105] */
  IF ~~ THEN REPLY #48106 /* ~Благодарю.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 13
  IF ~~ THEN REPLY #48107 /* ~Магические предметы - всегда приятно иметь. Благодарю.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 13
  IF ~~ THEN REPLY #48108 /* ~Этого должно хватить.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #48109 /* ~Если тебе когда-нибудь понадобится что-нибудь от меня или этих солдат, просто спроси.~ */
  IF ~~ THEN DO ~AddJournalEntry(61861,QUEST_DONE)
AddexperienceParty(6000)
SetGlobal("BD_TROOP_TRAIN","BD3000",2)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.1
  SAY #48110 /* ~Они лучше, чем были, с этим не поспоришь. Не потрясающе, но лучше.~ [BD48110] */
  IF ~~ THEN REPLY #48111 /* ~На это ушло некоторое время и терпение, чтобы довести их до этого уровня.~ */ GOTO 15
  IF ~~ THEN REPLY #48112 /* ~Есть пределы тому, что я могу сделать за несколько часов.~ */ GOTO 15
  IF ~~ THEN REPLY #48113 /* ~Это была непростая задача.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #48114 /* ~В любом случае, я очень благодарна тебе. Кто знает, может быть, ты спас пару-тройку их жизней. Вот, возьми этот доспех. Он не подходит никому из рекрутов, но он может сохранить тебе жизнь.~ [BD48114] */
  IF ~~ THEN REPLY #48115 /* ~Я очень признателен.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 16
  IF ~~ THEN REPLY #48116 /* ~Учитывая уровень некомпетентности, с которым мне пришлось иметь дело, твоим солдатам он может пригодится больше, чем мне, плохо подходит или нет - но я всё равно возьму его. Благодарю.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 16
  IF ~~ THEN REPLY #48117 /* ~Если это лучшее, что ты можешь мне предложить, тогда должно сойти.~ */ DO ~GiveItemCreate("bdchan04",LastTalkedToBy,3,0,0)
~ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #48118 /* ~Свободен.~ */
  IF ~~ THEN DO ~AddJournalEntry(61861,QUEST_DONE)
AddexperienceParty(6000)
SetGlobal("BD_TROOP_TRAIN","BD3000",2)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 10.0
  SAY #48119 /* ~Что...? Как это вообще возможно? Я не думала, что они будут даже ХУЖЕ, чем когда я ушла!~ [BD48119] */
  IF ~~ THEN REPLY #48120 /* ~Я сделал с ними всё, что мог.~ */ GOTO 18
  IF ~~ THEN REPLY #48121 /* ~Мне кажется, ты не понимаешь, как нелёгок был мой труд!~ */ GOTO 18
  IF ~~ THEN REPLY #48122 /* ~Никто не смог бы помочь этим некомпетентным.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1 17.2
  SAY #48123 /* ~Ты думаешь, что это шутка? Ты играешь с моей и с жизнью моих солдат?~ [BD48123] */
  IF ~~ THEN DO ~AddJournalEntry(61862,QUEST_DONE)
SetGlobal("BD_PUNCHED_CHARNAME","BD3000",1)
SetGlobal("BD_TROOP_TRAIN","BD3000",2)
StartCutSceneMode()
ActionOverride(LastTalkedToBy,FaceObject("BDHALASA"))
FaceObject(LastTalkedToBy)
SmallWait(10)
SetSequence(SEQ_ATTACK)
SmallWait(10)
ApplyDamage(LastTalkedToBy,1,SLASHING)
Wait(1)
EndCutSceneMode()
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_PUNCHED_CHARNAME","BD3000",1)
~ THEN BEGIN 19 // from:
  SAY #48124 /* ~Сколько зря потраченного времени! Солдаты, продолжайте тренироваться. Я постараюсь исправить тот ущерб, который этот кретин вам нанёс!~ [BD48124] */
  IF ~~ THEN DO ~SetGlobal("BD_PUNCHED_CHARNAME","BD3000",2)
~ EXTERN ~BDCLOVIS~ 10
END

IF ~~ THEN BEGIN 20 // from: 2.1
  SAY #48586 /* ~Позволь мне взглянуть... нет, это не моё. Похоже на то, что это может быть страницей из шифрованной книги стражницы Туэджд. Ты у неё спрашивал<PRO_HIMHER>?~ [BD48586] */
  IF ~~ THEN REPLY #48587 /* ~Кто такая стражница Туэджд?~ */ GOTO 21
  IF ~~ THEN REPLY #48588 /* ~Нет, не спрашивал. Где я могу найти её?~ */ GOTO 22
  IF ~~ THEN REPLY #48589 /* ~Так и сделаю, спасибо тебе.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #48590 /* ~Она - отставной часовой Вотердипа, которая помогает координировать осаду. Обычно ты можешь найти её в палатке командира. А теперь извините меня - служба зовёт.~ */
  IF ~~ THEN REPLY #48591 /* ~Благодарю, сержант.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #58556 /* ~Обычно ты можешь найти её в палатке командира. Она помогает скоординировать действия по осаде. А теперь извини меня - служба зовёт.~ */
  IF ~~ THEN REPLY #48591 /* ~Благодарю, сержант.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 20.2 21.0 22.0
  SAY #48592 /* ~Строимся, войско!~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_PAPER","GLOBAL",2)
~ UNSOLVED_JOURNAL #58637 /* ~Предатель

Я должен поговорить со стражницей Туэджд.

Эта зашифрованная страница может принадлежать стражнице Туэджд, которая несёт службу у командирских палаток.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 2.2
  SAY #51019 /* ~Нужно сражаться. Я солдат. Что ещё нужно?~ [BD51019] */
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
OR(3)
CheckStatGT(Player1,10,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51020 /* ~Стражница Туэджд посоветовала мне узнать больше о своих союзниках. Ты напросилась на это задание или тебя отправили сюда?~ */ GOTO 26
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
CheckStatLT(Player1,11,CHR)
!Class(Player1,PALADIN_ALL)
!Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51020 /* ~Стражница Туэджд посоветовала мне узнать больше о своих союзниках. Ты напросилась на это задание или тебя отправили сюда?~ */ GOTO 25
  IF ~  OR(3)
CheckStatGT(Player1,13,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51021 /* ~Как раз это я и пытаюсь выяснить. Ты хотела быть здесь?~ */ GOTO 26
  IF ~  CheckStatLT(Player1,14,CHR)
!Class(Player1,PALADIN_ALL)
!Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51021 /* ~Как раз это я и пытаюсь выяснить. Ты хотела быть здесь?~ */ GOTO 25
  IF ~  OR(3)
CheckStatGT(Player1,14,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51022 /* ~Больше похоже на то, что ты счастлива участвовать в этой кампании.~ */ GOTO 26
  IF ~  CheckStatLT(Player1,15,CHR)
!Class(Player1,PALADIN_ALL)
!Class(Player1,FIGHTER_ALL)
~ THEN REPLY #51022 /* ~Больше похоже на то, что ты счастлива участвовать в этой кампании.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.1 24.3 24.5
  SAY #51023 /* ~Я обезглавливаю гидр с помощью ножа для масла. У меня нет времени на эту тривиальную чушь. Свободен!~ */
  IF ~~ THEN DO ~SetGlobal("bd_halasan_story","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.2 24.4
  SAY #51024 /* ~Я сама вызвалась на задание. Не вижу, какая в этом разница.~ */
  IF ~~ THEN GOTO 27
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN EXTERN ~BDRASAAJ~ 134
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #51027 /* ~Послушай, это не первая моя кампания. И даже не вторая, или пятая, или десятая. Возможно, я лишь дозорная, но я повидала много битв.~ */
  IF ~~ THEN REPLY #51028 /* ~Зачем ты напросилась в эту?~ */ GOTO 28
  IF ~~ THEN REPLY #51029 /* ~Почему тебя до сих пор не повысили?~ */ GOTO 29
  IF ~~ THEN REPLY #51030 /* ~Что ты ожидаешь от битвы?~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #51031 /* ~Потому что я люблю свой город.~ */
  IF ~~ THEN REPLY #51032 /* ~Если ты была в столь многих битвах, как так вышло, что тебя не повысили?~ */ GOTO 29
  IF ~~ THEN REPLY #51033 /* ~Что ты ожидаешь от битвы?~ */ GOTO 30
  IF ~~ THEN REPLY #58675 /* ~Ты любишь его так сильно, что пожертвуешь своей жизнью ради него?~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 27.1 28.0 30.1
  SAY #51036 /* ~Ты знаешь, что делают командиры? Они перемещают деревянных солдат на картах. Вигиланты? Мы общаемся с войсками. Мы охраняем провизию и следим за моральным духом. Мы поддерживаем в солдатах жизнь.~ [BD51036] */
  IF ~~ THEN REPLY #51037 /* ~И ты была вознаграждена за это.~ */ GOTO 32
  IF ~~ THEN REPLY #51038 /* ~Могу ли я спросить, что ты думаешь о битве?~ */ GOTO 30
  IF ~~ THEN REPLY #51034 /* ~Благородное дело, но обречённое.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 27.2 28.1 29.1
  SAY #51040 /* ~Кровавой. Профессиональные солдаты против наёмников и фанатиков? Это будет нелёгкий бой. Мы потеряем много хороших солдат.~ */
  IF ~~ THEN REPLY #51041 /* ~Благодаря твоим усилиям мы потеряем меньше.~ */ GOTO 32
  IF ~~ THEN REPLY #51042 /* ~Ты выглядишь опытной. Как так вышло, что тебя не повысили?~ */ GOTO 29
  IF ~~ THEN REPLY #58676 /* ~Пока Каэлар теряет больше, это того стоит.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 28.2 29.2
  SAY #51044 /* ~Некоторые учатся сражаться, чтобы выжить. Я делаю то, что делаю, чтобы помочь другим выжить. Но этого недостаточно.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 29.0 30.0 30.2 31.0
  SAY #51045 /* ~Даже если каждый воин коалиции выживет, освободители всё равно умрут. Некоторые из них - большинство из них, может быть, хорошие люди. Дьявол, некоторые из них - друзья.~ */
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #51046 /* ~У тебя есть друг во вражеском лагере?~ */ EXTERN ~BDKHALIJ~ 91
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #51046 /* ~У тебя есть друг во вражеском лагере?~ */ GOTO 33
  IF ~~ THEN REPLY #51047 /* ~Они решились присоединиться к Освободительному походу. Мы ничего не можем с этим поделать.~ */ GOTO 35
  IF ~~ THEN REPLY #51048 /* ~Если они являются частью Освободительного похода, они заслуживают смерти.~ */ GOTO 35
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #51051 /* ~Тристиан был моим самым близким другом, пока я не перебралась в Вотердип. Мы поддерживали связь. Его мать написала мне, когда он присоединился к Освободительному походу. Попросила меня найти его, чтобы отправить его домой. Однако, я не могу. Мой народ на первом месте. Иначе никак.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #51053 /* ~Теперь, если позволишь, мне нужно вернуться к этим рядовым. Свободен.~ */
  IF ~~ THEN DO ~SetGlobal("bd_halasan_story","global",2)
AddJournalEntry(61453,QUEST)
AddJournalEntry(66970,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd326_heard_stories","bd3000",2)
~ THEN DO ~SetGlobal("bd_halasan_story","global",2)
IncrementGlobal("bd_sdd326_heard_stories","bd3000",1)
AddJournalEntry(61453,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 32.2 32.3
  SAY #51054 /* ~Их судьбы были предрешены, когда они связали свои жизни с Сияющей Леди, но мы не должны их ненавидеть. Они сражаются за то, во что верят, так же, как и мы. Теперь прошу прощения, мне нужно вернуться к этим рядовым. Свободен.~ */
  IF ~~ THEN DO ~SetGlobal("bd_halasan_story","global",3)
AddJournalEntry(61452,QUEST)
AddJournalEntry(66970,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd326_heard_stories","bd3000",2)
~ THEN DO ~SetGlobal("bd_halasan_story","global",3)
IncrementGlobal("bd_sdd326_heard_stories","bd3000",1)
AddJournalEntry(61452,QUEST)
~ EXIT
END
