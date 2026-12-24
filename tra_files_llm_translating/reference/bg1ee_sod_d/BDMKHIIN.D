// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMKHIIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMKHIIN~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67439 /* ~Давай завалим его и уберёмся отсюда.~ [BD67439] */
  IF ~~ THEN DO ~SetGlobal("bd_mkhiin_kicked_mdd1330","global",1)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 1 // from:
  SAY #57214 /* ~Хочешь, чтобы я ушла?~ [BD57214] */
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("mkhiin")
~ THEN REPLY #57215 /* ~Для тебя это будет не просто, М'Кхиин, но тебе нужно вернуться в лагерь. Если что, я найду тебя там, хорошо?~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #57216 /* ~Я хочу, чтобы ты временно осталась тут. Я вернусь за тобой.~ */ GOTO 2
  IF ~~ THEN REPLY #57217 /* ~Я бы никогда тебя не бросил, М'Кхиин. Думаю, за свою жизнь ты и так натерпелась многого.~ */ GOTO 3
  IF ~~ THEN REPLY #57218 /* ~Нет. Пока что ты для меня полезна.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #57219 /* ~Я сделаю это. Хотя, мне не нравится это.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #57220 /* ~Хорошо... Спасибо.~ */
  IF ~~ THEN DO ~SetGlobal("bd_mkhiin_join","global",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.3
  SAY #57221 /* ~Ты довольно сообразительный, <PRO_RACE>.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 5 // from:
  SAY #65634 /* ~С Каэлар покончено. Теперь пройдёт не так много времени, и слишком важные личности займутся мной.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("BD_Baeloth_Intro","GLOBAL",5)
AreaCheck("bd1000")
~ THEN BEGIN 6 // from:
  SAY #40004 /* ~Меня зовут М'Кхиин, я из клана Грубдоублер.~ [BD40004] */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_Baeloth_Intro","GLOBAL",5)
AreaCheck("bd1000")
~ THEN BEGIN 7 // from:
  SAY #39952 /* ~Маглубиет заберет тебя, темнокожий! Выпусти меня!~ [BD39952] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 24
END

IF ~~ THEN BEGIN 8 // from:
  SAY #39958 /* ~Освободи меня, змея!~ [BD39958] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 26
END

IF ~~ THEN BEGIN 9 // from:
  SAY #39983 /* ~Тогда я заставлю тебя это сделать, сереброволосый!~ [BD39983] */
  IF ~~ THEN DO ~SetGlobal("BD_Baeloth_Intro","GLOBAL",6)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDCUT204",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #62057 /* ~У нас был договор, дроу. Ты его нарушил. Я должна была позволить призракам схватить тебя.~ [BD62057] */
  IF ~~ THEN REPLY #62059 /* ~Договор?~ */ GOTO 12
  IF ~~ THEN REPLY #62060 /* ~Те, кто говорят так быстро, как он, редко говорят то, что стоит слушать... и ещё реже то, чему стоит верить.~ */ GOTO 12
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #62061 /* ~Только дурак заключит сделку с дроу.~ */ EXTERN ~BDVICONJ~ 146
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #62061 /* ~Только дурак заключит сделку с дроу.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.3
  SAY #62065 /* ~Только дурак будет мне перечить.~ [BD62065] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.1 11.0
  SAY #62066 /* ~Этот жирный червь обещал мне убежище и еду. А сам посадил меня в клетку, и отправил убивать или умирать на потеху розовокожей мрази!~ [BD62066] */
  IF ~~ THEN REPLY #62067 /* ~Это правда, дроу?~ */ EXTERN ~BDBAELOT~ 31
  IF ~~ THEN REPLY #62068 /* ~Что сделано, то сделано. Скажи мне своё имя, гоблин.~ */ EXTERN ~BDBAELOT~ 31
  IF ~~ THEN REPLY #62069 /* ~Он посылал тебя на драку с белками и крысами. Ты не была в опасности.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #62070 /* ~Я не буду сидеть в клетке, ни для него, ни для кого-то другого. Я не буду сражаться ни за кого, кроме самой себя, даже если я сражаюсь только с белками.~ [BD62070] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 30
END

IF ~  GlobalGT("BD_Baeloth_Intro","GLOBAL",5)
Global("bd_mkhiin_join","global",0)
AreaCheck("bd1000")
~ THEN BEGIN 14 // from:
  SAY #40004 /* ~Меня зовут М'Кхиин, я из клана Грубдоублер.~ [BD40004] */
  IF ~~ THEN REPLY #40005 /* ~Я — <CHARNAME>. Мне жаль, что этот дроу злоупотребил гостеприимством. Если это так можно назвать.~ */ DO ~SetGlobal("bd_auto_trigger","locals",1)
~ GOTO 19
  IF ~  !Class(Player1,SHAMAN)
~ THEN REPLY #62078 /* ~Что это был за танец? Похоже, ты вызвала призраков, чтобы побить Баэлота.~ */ DO ~SetGlobal("bd_auto_trigger","locals",1)
~ GOTO 20
  IF ~  Class(Player1,SHAMAN)
~ THEN REPLY #65544 /* ~Я шаман, как и ты. Твоё мастерство вызова духов впечатляет, особенно одного из наших.~ */ DO ~SetGlobal("bd_auto_trigger","locals",1)
~ GOTO 15
  IF ~~ THEN REPLY #40006 /* ~Твое имя для меня ничего не значит, гоблинша. Уходи, ты свободна.~ */ DO ~SetGlobal("bd_auto_trigger","locals",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #65545 /* ~Один из наших. Даже ты, тот, кто знает танец вызова духов и идёт по этому пути, даже ты смотришь на меня - и не видишь ничего, кроме гоблина.~ [BD65545] */
  IF ~~ THEN REPLY #65546 /* ~Прости меня. Я не хотел тебя обидеть.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65547 /* ~Я вижу гоблина исключительного интеллекта и немалых знаний. Я мог бы многому у тебя научиться. Присоединишься ко мне?~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65547 /* ~Я вижу гоблина исключительного интеллекта и немалых знаний. Я мог бы многому у тебя научиться. Присоединишься ко мне?~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65547 /* ~Я вижу гоблина исключительного интеллекта и немалых знаний. Я мог бы многому у тебя научиться. Присоединишься ко мне?~ */ GOTO 24
  IF ~  !IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65547 /* ~Я вижу гоблина исключительного интеллекта и немалых знаний. Я мог бы многому у тебя научиться. Присоединишься ко мне?~ */ GOTO 17
  IF ~~ THEN REPLY #65548 /* ~Это для тебя сюрприз?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.5
  SAY #65549 /* ~Я привыкла к этому.~ [BD65549] */
  IF ~  IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ GOTO 24
  IF ~  !IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ GOTO 22
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN REPLY #40009 /* ~Мой лагерь находится к югу отсюда. Спроси капрала Бенс Дункана и объясни ситуацию. Скажи ему, что мне, возможно, в будущем понадобятся твои услуги. Надеюсь, что это обеспечит тебе безопасность.~ */ EXTERN ~BDCORWIJ~ 326
  IF ~  !IsValidForPartyDialogue("Corwin")
~ THEN REPLY #40009 /* ~Мой лагерь находится к югу отсюда. Спроси капрала Бенс Дункана и объясни ситуацию. Скажи ему, что мне, возможно, в будущем понадобятся твои услуги. Надеюсь, что это обеспечит тебе безопасность.~ */ GOTO 21
  IF ~~ THEN REPLY #65550 /* ~Что ж. Хотя я буду скучать по такой очаровательной и эрудированной компании, которую ты предлагаешь, мне некогда наслаждаться этим. Прощай.~ */ GOTO 27
END

IF ~~ THEN BEGIN 17 // from: 15.4
  SAY #65551 /* ~Присоединиться для чего?~ [BD65551] */
  IF ~  IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65552 /* ~Я иду на север в Замок Драконьего Копья, чтобы сразиться с Сияющей Леди, Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65552 /* ~Я иду на север в Замок Драконьего Копья, чтобы сразиться с Сияющей Леди, Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65552 /* ~Я иду на север в Замок Драконьего Копья, чтобы сразиться с Сияющей Леди, Каэлар Аргент.~ */ GOTO 24
  IF ~  !IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65552 /* ~Я иду на север в Замок Драконьего Копья, чтобы сразиться с Сияющей Леди, Каэлар Аргент.~ */ GOTO 22
  IF ~  IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65553 /* ~Для чего-то большего, чем сражения с грызунами в ямах.~ */ EXTERN ~BDMINSCJ~ 138
  IF ~  IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65553 /* ~Для чего-то большего, чем сражения с грызунами в ямах.~ */ EXTERN ~BDMINSCJ~ 138
  IF ~  !IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65553 /* ~Для чего-то большего, чем сражения с грызунами в ямах.~ */ GOTO 24
  IF ~  !IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65553 /* ~Для чего-то большего, чем сражения с грызунами в ямах.~ */ GOTO 23
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65554 /* ~По моему, так тут тебе не место.~ */ GOTO 18
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #65554 /* ~По моему, так тут тебе не место.~ */ GOTO 24
END

IF ~~ THEN BEGIN 18 // from: 17.8
  SAY #65556 /* ~Начинаю задавать вопросы - всегда попадаю в неприятности. Не остановлюсь. Пыталась. Не работает. Хотя, я пойду с тобой. Не безопасно быть одной в такие дни.~ [BD65556] */
  IF ~~ THEN DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
JoinParty()
AddexperienceParty(3000)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 14.0
  SAY #40007 /* ~Бывало и хуже. Теперь всё кончено.~ [BD40007] */
  IF ~  !IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ GOTO 22
  IF ~  IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ GOTO 24
  IF ~  IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40008 /* ~Ты не похожа других гоблинов, которые мне встречались, М'Кхиин. Может, ты согласишься присоединиться ко мне? Я держу путь на север, чтобы сразиться с Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !Class(Player1,SHAMAN)
~ THEN REPLY #62084 /* ~Что это был за танец? Ты действительно вызвала тех призраков, которые побили Баэлота?~ */ GOTO 20
  IF ~  Class(Player1,SHAMAN)
~ THEN REPLY #47288 /* ~Когда вы танцевали, вы вызывали духов, чтобы сражаться за вас. Я делаю что-то подобное с моей магией. Вы тоже шаман?~ */ GOTO 20
  IF ~  Global("bd_mkhiin_camp","bd1000",0)
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62079 /* ~Мой лагерь находится к югу отсюда. Найди капрала Бенса Дункана и объясни ситуацию. Скажите ему, что мне могут понадобиться твои услуги в будущем. Надеюсь, это обеспечит твою безопасность.~ */ GOTO 21
  IF ~  Global("bd_mkhiin_camp","bd1000",0)
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62079 /* ~Мой лагерь находится к югу отсюда. Найди капрала Бенса Дункана и объясни ситуацию. Скажите ему, что мне могут понадобиться твои услуги в будущем. Надеюсь, это обеспечит твою безопасность.~ */ EXTERN ~BDCORWIJ~ 326
  IF ~~ THEN REPLY #40010 /* ~Отдохни немного здесь, чтобы восстановить свои силы. Я, возможно, вернусь, чтобы поговорить с тобой еще раз. А пока что, всего хорошего.~ */ GOTO 27
END

IF ~~ THEN BEGIN 20 // from: 14.1 19.4 19.5
  SAY #62085 /* ~Я шаман. Духи слышат меня. Они делают то, что я прошу, если я прошу правильно.~ [BD62085] */
  IF ~  !IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62086 /* ~Полезный талант. Не могла бы ты присоединиться ко мне? Я иду на север, чтобы встретиться с Сияющей Леди, Каэлар Аргент.~ */ GOTO 23
  IF ~  IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62086 /* ~Полезный талант. Не могла бы ты присоединиться ко мне? Я иду на север, чтобы встретиться с Сияющей Леди, Каэлар Аргент.~ */ GOTO 24
  IF ~  IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62086 /* ~Полезный талант. Не могла бы ты присоединиться ко мне? Я иду на север, чтобы встретиться с Сияющей Леди, Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  !IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62086 /* ~Полезный талант. Не могла бы ты присоединиться ко мне? Я иду на север, чтобы встретиться с Сияющей Леди, Каэлар Аргент.~ */ EXTERN ~BDCORWIJ~ 324
  IF ~  Global("bd_mkhiin_camp","bd1000",0)
!IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62079 /* ~Мой лагерь находится к югу отсюда. Найди капрала Бенса Дункана и объясни ситуацию. Скажите ему, что мне могут понадобиться твои услуги в будущем. Надеюсь, это обеспечит твою безопасность.~ */ GOTO 21
  IF ~  Global("bd_mkhiin_camp","bd1000",0)
IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62079 /* ~Мой лагерь находится к югу отсюда. Найди капрала Бенса Дункана и объясни ситуацию. Скажите ему, что мне могут понадобиться твои услуги в будущем. Надеюсь, это обеспечит твою безопасность.~ */ EXTERN ~BDCORWIJ~ 326
  IF ~~ THEN REPLY #40010 /* ~Отдохни немного здесь, чтобы восстановить свои силы. Я, возможно, вернусь, чтобы поговорить с тобой еще раз. А пока что, всего хорошего.~ */ GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 16.5 19.6 20.4
  SAY #62090 /* ~Это опасный мир для одинокого гоблина. Я буду ждать тебя в этом лагере, если никто не будет пытаться меня убить.~ [BD62090] */
  IF ~~ THEN DO ~AddJournalEntry(69339,INFO)
SetGlobal("bd_mkhiin_join","global",1)
SetGlobal("bd_mkhiin_camp","bd1000",1)
ChangeAIScript("bdparty",DEFAULT)
SetGlobal("bd_npc_camp","locals",1)
AddexperienceParty(3000)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 16.3 17.3 19.0
  SAY #40011 /* ~Каэлар. Духи говорят, что когда-то ее душа была чиста. Потом она... переломилась и стала другой. Да. Я пойду с тобой.~ [BD40011] */
  IF ~~ THEN DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
AddexperienceParty(3000)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 17.7 20.0
  SAY #40012 /* ~Да. Я пойду с тобой.~ [BD40012] */
  IF ~~ THEN DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
AddexperienceParty(3000)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 15.3 16.2 17.2 17.6 17.9 19.1 20.1
  SAY #40013 /* ~Не могу, пока этот язвительный дроу рядом.~ [BD40013] */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 0
END

IF ~~ THEN BEGIN 25 // from: 14.3
  SAY #40032 /* ~С радостью.~ [BD40032] */
  IF ~~ THEN DO ~AddJournalEntry(69340,INFO)
AddexperienceParty(3000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #40037 /* ~Тебе повезло, <PRO_RACE>. Я гоблинша, неважно, что я хочу. За мной следуют проблемы.~ [BD40037] */
  IF ~~ THEN DO ~AddJournalEntry(61706,INFO)
AddexperienceParty(3000)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 16.6 19.8 20.6 30.1
  SAY #40039 /* ~Да. Конечно.~ [BD40039] */
  IF ~~ THEN DO ~AddJournalEntry(61706,INFO)
AddexperienceParty(3000)
~ EXIT
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 43
END

IF ~~ THEN BEGIN 28 // from:
  SAY #40044 /* ~Меня любят еще меньше, чем тебя. Я с тобой. Но дроу — единоличник. Присматривай за ним.~ [BD40044] */
  IF ~~ THEN REPLY #40045 /* ~Думаю, ты права. Прочь, дроу.~ */ DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
JoinParty()
~ EXTERN ~BDBAELOJ~ 1
  IF ~~ THEN REPLY #40046 /* ~Думаю, что он сказал бы о тебе то же самое. Дроу, гоблины, никого из вас тут не любят. Но мне нужна любая помощь, а вы оба можете ее предоставить.~ */ GOTO 29
  IF ~~ THEN REPLY #40047 /* ~Я доверяю его желанию остаться в живых. В моей компании это означает непоколебимую преданность.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.1 28.2
  SAY #62093 /* ~Можно мы пойдем? Я больше не хочу здесь находиться.~ [BD62093] */
  IF ~~ THEN DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
AddexperienceParty(3000)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #40053 /* ~Я хочу оставить ЕГО позади. Не могу доверять ему. Я не могу отвечать за себя, когда ОН рядом.~ */
  IF ~~ THEN REPLY #40054 /* ~Я понимаю. Извини, Баэлот. Боюсь, что здесь мы расстанемся.~ */ DO ~AddJournalEntry(61705,INFO)
SetGlobal("bd_mkhiin_join","global",1)
JoinParty()
~ EXTERN ~BDBAELOJ~ 1
  IF ~~ THEN REPLY #40055 /* ~Я не хочу потерять столь ценного дроу. Поэтому я просто скажу — прощай.~ */ GOTO 27
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 31 // from:
  SAY #57207 /* ~Что?~ [BD57207] */
  IF ~~ THEN REPLY #57208 /* ~Я спросить хотел, не хочешь ли ты присоединится ко мне, М'Кхиин. Мне ещё не приходилось сталкиваться с такими как ты гоблинами, ты не похожа на остальных. Я бы хотел узнать тебя получше... если ты не против.~ */ GOTO 32
  IF ~~ THEN REPLY #57209 /* ~Сомневаюсь что без моей помощи у тебя есть шансы выжить, М'Кхиин. Поэтому лучше тебе быть рядом со мной, хорошо?~ */ GOTO 33
  IF ~~ THEN REPLY #57210 /* ~Ничего.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #57211 /* ~Наверное, с тобой безопаснее, чем одной. Я иду с тобой, так что можешь положиться на меня.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.1
  SAY #57212 /* ~До этого и без тебя справлялась самостоятельно. Но я принимаю твою помощь.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #57213 /* ~Хорошо.~ */
  IF ~~ THEN EXIT
END
