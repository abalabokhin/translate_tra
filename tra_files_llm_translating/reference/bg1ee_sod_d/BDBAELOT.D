// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBAELOT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBAELOT~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67440 /* ~Разделаем этого огненного дьявола, мой друг!~ */
  IF ~~ THEN DO ~SetGlobal("bd_baeloth_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60614 /* ~Я когда-то предупреждал тебя, <CHARNAME>, но ты не послушал меня. И вот результат: я ухожу. Куда? Не знаю. Туда, где не будет тебя.~ [BD60614] */
  IF ~~ THEN REPLY #60615 /* ~Если таков твой выбор, я уважаю его.~ */ GOTO 2
  IF ~~ THEN REPLY #60616 /* ~Неужели тебя действительно так тяготит помогать другим, Бэлот?~ */ GOTO 3
  IF ~~ THEN REPLY #60617 /* ~Ты очень удачно подгадал со своим уходом. Ещё немного, и я бы убил тебя, ну или, по крайней мере, вырезал бы твой без умолку болтающий змеиный язык.~ */ GOTO 2
  IF ~~ THEN REPLY #60618 /* ~Ты пожалеешь о своём решении, Бэлот. А я нет. Проваливай.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2 1.3
  SAY #60619 /* ~Не пытайся остановить меня. Я твёрдо решил сделать это. Я покину тебя без промедления.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #60620 /* ~Больше, чем я готов вынести. Я твёрдо решил сделать это. Я покину тебя без промедления.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66567 /* ~Ты бросил меня на этой ужасной скотобойне? Я в ужасе от этого поразительного акта равнодушия.~ [BD66567] */
  IF ~~ THEN REPLY #66568 /* ~Подожди здесь, Бейлот.~ */ GOTO 5
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("baeloth")
~ THEN REPLY #66569 /* ~Иди ко входу в склеп. Если понадобишься, я найду тебя там.~ */ GOTO 6
  IF ~~ THEN REPLY #66570 /* ~Тебя не бросили, дроу. Мне нужна твоя сила. Действуй осторожно. Там кругом враги.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66571 /* ~Неожиданное обращение, но я всегда желаю приспособиться. Я буду ждать тебя в этой области.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66572 /* ~Что? Ты хочешь бросить самого лучшего волшебника с... забудь это. Если захочешь меня найти, ты должен добраться туда, откуда мы вошли.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #66573 /* ~Мудрые слова от достойного мужчины. Вперед.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 8 // from:
  SAY #57200 /* ~Ты приказываешь мне бросить тебя, но какой в этом смысл? Что за абсурд?~ [BD57200] */
  IF ~~ THEN REPLY #57201 /* ~Оставайся тут на время. Скоро я вернусь и заберу тебя.~ */ GOTO 9
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("baeloth")
~ THEN REPLY #57202 /* ~Хочу, чтобы ты вернулся в лагерь. Позже я приду за тобой.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 10
  IF ~~ THEN REPLY #57203 /* ~Я тут подумал, оставайся лучше со мной.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #57204 /* ~Значит мне стоять тут и ждать тебя. Серьёзно? Ладно. Тогда беги отсюда. А я останусь здесь, пока до тебя не дойдёт, что твоё нелепое решение может погубить тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #57205 /* ~«Баэлот, сделай это». «Баэлот, иди туда». «Баэлот, делай всё что я скажу»! Ты видимо не в курсе, хотя это очевидно, что я действую только по собственной воле? Я незамедлительно отправляюсь в лагерь, но не потому что ты так сказал, а потому что это моя воля. Нельзя так небрежно отмахиваться от Баэлота Берритила.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #57206 /* ~Ох, ты меня не отпускаешь? Как же ты добр, мой необыкновенно высокомерный спутник.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #65629 /* ~Дай помпезному павлину немного почистить перья, Тэйан.~ */
  IF ~~ THEN EXTERN ~BDPFAUG~ 18
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 13 // from:
  SAY #65638 /* ~Замечательное поражение грозного противника, и заслуженная слава герою Врат Балдура. Более подобающего завершения я и не могу представить.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("BD_Baeloth_Intro","GLOBAL",2)
AreaCheck("bd1000")
~ THEN BEGIN 14 // from:
  SAY #41963 /* ~Подходите, подходите все! Взгляните на лучшего из лучших бойца Побережья Меча! Станьте свидетелями блестящего и эксцентричного боя в Черных Копях единственного и неповторимого Баэлота Распорядителя!~ [BD41963] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #41964 /* ~Соберитесь в галерее, мои поклонники! Настало время испытать два титанических ужаса в наитемнейших копях Баэлота!~ [BD41964] */
  IF ~~ THEN EXTERN ~BDTCRWD1~ 0
END

IF ~~ THEN BEGIN 16 // from:
  SAY #41966 /* ~Судьба улыбнется тем немногим счастливчикам, которые станут свидетелями яростной битвы этих жестоких врагов! Во-первых, я представляю вам дикое чудо западных королевств. Мудрецы говорят, что только глупцы будут сражаться с... росомахами!~ [BD41966] */
  IF ~~ THEN DO ~SetGlobal("BD_Baeloth_Intro","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDCUT200",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #41968 /* ~Но что за хитрое чудо сможет победить дикую росомаху? Есть только один ответ: это выносливый, преисполненный ненавистью, ужасный медовый барсук!~ [BD41968] */
  IF ~~ THEN DO ~SetGlobal("BD_Baeloth_Intro","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDCUT201",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #41970 /* ~Да НАЧНЕТСЯ битва!..~ [BD41970] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
ActionOverride("CUTSPY",DestroySelf())
SetGlobal("BD_Baeloth_Intro","GLOBAL",4)
Face(SE)
ActionOverride("BDTCRWD1",Face(NW))
ActionOverride("BDTCRWD2",Face(S))
PlaySound("AMB_E45A")
ActionOverride("BDBSQUIR",MoveToPoint([2066.526]))
Wait(1)
ActionOverride("BDBRAT",MoveToPoint([1942.518]))
PlaySound("AMB_E45C")
SetGlobal("BD_CUT202","BD1000",1)
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~  Global("BD_Baeloth_Intro","GLOBAL",4)
AreaCheck("bd1000")
~ THEN BEGIN 19 // from:
  SAY #39930 /* ~Терпение, мои глубокоуважаемые покровители! Примитивное выступление, предложенное вами, скоро состоится!~ [BD39930] */
  IF ~~ THEN REPLY #39931 /* ~О, боги, Баэлот! Что ты задумал на этот раз?~ */ GOTO 21
  IF ~~ THEN REPLY #39932 /* ~Это представление столь же отвратительное, сколь и волнующее. И оно уже закончилось.~ */ GOTO 21
  IF ~~ THEN REPLY #39933 /* ~Твоя публика права, дроу. Это примерно так же занимательно, как наблюдать, как растет трава.~ */ GOTO 21
  IF ~~ THEN REPLY #39934 /* ~Начни его как можно скорее, или я покажу этим людям зрелище, которого они хотят.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.3
  SAY #39935 /* ~Вы жаждете большего, тупые существа... э-э, культурная, деликатная и высокопоставленная аудитория? Я согласен. И поэтому представляю вам... гоблина!~ [BD39935] */
  IF ~~ THEN DO ~SetGlobal("BD_Baeloth_Intro","GLOBAL",5)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDCUT203",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.1 19.2
  SAY #39940 /* ~Я тебя знаю?~ [BD39940] */
  IF ~~ THEN REPLY #39941 /* ~Ты не помнишь? Не так давно мы сражались друг против друга.~ */ GOTO 22
  IF ~~ THEN REPLY #39942 /* ~Мы не встречались. Я бы запомнил<PRO_HIMHER>.~ */ GOTO 23
  IF ~~ THEN REPLY #39943 /* ~Должен. По-моему я однажды прикончил<PRO_HIMHER> тебя.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.2
  SAY #39944 /* ~Ах, да. <CHARNAME>. Это... немного унизительно видеть тебя снова. Ладно, что было, то прошло, и народ требуют зрелищ. И поэтому представляю вам... гоблина!~ [BD39944] */
  IF ~~ THEN DO ~SetGlobal("BD_Baeloth_Intro","GLOBAL",5)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDCUT203",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #39945 /* ~Ты мне льстишь.~ [BD39945] */
  IF ~~ THEN EXTERN ~BDTCRWD1~ 2
END

IF ~~ THEN BEGIN 24 // from:
  SAY #39953 /* ~Помолчи, самодовольная прислуга!~ [BD39953] */
  IF ~~ THEN REPLY #39954 /* ~Постой... я так понимаю, эта гоблинша не хочет сражаться?~ */ GOTO 25
  IF ~~ THEN REPLY #39955 /* ~Очевидно, гоблинша не хочет быть здесь. Отпусти ее. Сейчас же.~ */ GOTO 25
  IF ~~ THEN REPLY #65505 /* ~Убей гоблиншу! Очисти грязь с лица Торила!~ */ EXTERN ~BDMKHIIN~ 8
  IF ~~ THEN REPLY #39956 /* ~Гоблин против дроу... такой бой нельзя пропустить. Давай, гоблин! Дерись! Дерись!~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0 24.1
  SAY #39957 /* ~Поразмысли немного, отложив благородство. Тебе когда-нибудь встречался гоблин, который НЕ ЖАЖДАЛ острых ощущений в бою?~ [BD39957] */
  IF ~~ THEN EXTERN ~BDMKHIIN~ 8
END

IF ~~ THEN BEGIN 26 // from:
  SAY #39959 /* ~Заткни свою слюнявую варежку, сопливая куча!~ */
  IF ~~ THEN REPLY #39960 /* ~Она говорит, что не хочет сражаться.~ */ GOTO 27
  IF ~~ THEN REPLY #39961 /* ~Помолчи, дроу. Я поговорю с этим гоблином.~ */ GOTO 27
  IF ~~ THEN REPLY #39962 /* ~Если не будет кровопролития, то я пойду.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 24.3 26.0 26.1 26.2
  SAY #39976 /* ~Знай свое место, противная дрянь. Говорю здесь я, Распорядитель. А ты смотришь и аплодируешь или убираешься отсюда куда подальше.~ [BD39976] */
  IF ~~ THEN REPLY #39977 /* ~Довольно. С этим местом покончено.~ */ GOTO 28
  IF ~~ THEN REPLY #39978 /* ~Я не позволю тебе убить разумное существо ради развлечения толпы.~ */ GOTO 28
  IF ~~ THEN REPLY #39979 /* ~Я оторву тебе голову, булькающее раздражение!~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1 27.2
  SAY #39982 /* ~Я не могу поддаться твоему низкому, я бы даже сказал, криминальному принуждению.~ [BD39982] */
  IF ~~ THEN EXTERN ~BDMKHIIN~ 9
END

IF ~  Global("BD_Baeloth_Intro","GLOBAL",6)
Global("bd_baeloth_join","global",0)
AreaCheck("bd1000")
~ THEN BEGIN 29 // from:
  SAY #39986 /* ~Моя яма с множеством... опустошилась, благодаря жалкой колючей гоблинше! Какая ужасная потеря.~ [BD39986] */
  IF ~~ THEN REPLY #39987 /* ~Она была в плачевном состоянии задолго до гоблинши.~ */ DO ~SetGlobal("bd_baeloth_join","global",1)
~ EXTERN ~BDMKHIIN~ 10
  IF ~~ THEN REPLY #39988 /* ~Не такая уж и ужасная. С самого начала твоя арена выглядела так себе.~ */ DO ~SetGlobal("bd_baeloth_join","global",1)
~ EXTERN ~BDMKHIIN~ 10
  IF ~~ THEN REPLY #39989 /* ~Гоблинша была более милосердна, чем я, окажись на ее месте.~ */ DO ~SetGlobal("bd_baeloth_join","global",1)
~ EXTERN ~BDMKHIIN~ 10
END

IF ~~ THEN BEGIN 30 // from:
  SAY #62071 /* ~Это был медовый барсук.~ [BD62071] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #62072 /* ~Забудь об этой гнусной провокаторше! Что будет со мной, Баэлотом Барритилом, шоуменом из шоуменов, конферансье из конферансье?~ [BD62072] */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #62073 /* ~Не мог бы ты присоединиться ко мне и сражаться против Каэлар Аргент, Сияющей Леди?~ */ EXTERN ~BDDYNAHJ~ 51
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #62073 /* ~Не мог бы ты присоединиться ко мне и сражаться против Каэлар Аргент, Сияющей Леди?~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62074 /* ~К югу отсюда находится лагерь Пламенного Кулака. Иди туда и скажи им, что <CHARNAME> послал тебя. Они привыкли к дуэргарам и дроу. Они не доставят тебе слишком много хлопот.~ */ EXTERN ~BDCORWIJ~ 23
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #62074 /* ~К югу отсюда находится лагерь Пламенного Кулака. Иди туда и скажи им, что <CHARNAME> послал тебя. Они привыкли к дуэргарам и дроу. Они не доставят тебе слишком много хлопот.~ */ GOTO 33
  IF ~~ THEN REPLY #62075 /* ~Жди меня здесь. Если мне понадобится шоумен, я за тобой вернусь.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.1
  SAY #39995 /* ~Твою мудрость невозможно выразить словами, <PRO_RACE>.~ [BD39995] */
  IF ~~ THEN DO ~AddJournalEntry(61703,INFO)
TriggerActivation("Dog Cage",TRUE)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.3
  SAY #40001 /* ~Я пойду в этот лагерь, как ты предлагаешь. Мой ум и мудрость в твоем распоряжении.~ [BD40001] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
TriggerActivation("Dog Cage",TRUE)
AddJournalEntry(61703,INFO)
Face(SW)
SmallWait(5)
SetSequence(SEQ_CAST)
SmallWait(5)
CreateVisualEffectObject("SPDIMNDR","BAELOTH")
Wait(3)
CreateVisualEffect("SPDIMNDR",[540.3230])
Wait(1)
SetGlobal("bd_mkhiin_auto_talk","bd1000",1)
JumpToPoint([540.3230])
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 31.4
  SAY #40003 /* ~Твое желание совпадает с моими намерениями. Я побуду здесь... пока не захочу иного.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
TriggerActivation("Dog Cage",TRUE)
AddJournalEntry(61704,INFO)
MoveToPoint([2190.352])
Face(NE)
SetGlobal("bd_mkhiin_auto_talk","bd1000",1)
DialogueInterrupt(TRUE)
SetInterrupt(TRUE)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 35 // from:
  SAY #66574 /* ~<CHARNAME>. Ты можешь подтвердить, что проклятие Корлаз закончилось?~ [BD66574] */
  IF ~~ THEN REPLY #66575 /* ~Скоро, с твоей помощью. Присоединяйся ко мне.~ */ GOTO 36
  IF ~~ THEN REPLY #66576 /* ~Когда это закончится, я дам тебе знать.~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #66577 /* ~Ты можешь расчитывать на это, дроу.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #66578 /* ~Я с нетерпением жду объявления о её уничтожении.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 38 // from:
  SAY #57194 /* ~Да, в чём дело? Ну так? Хватит уже молчать... скажи что-нибудь.~ [BD57194] */
  IF ~~ THEN REPLY #57195 /* ~Я хочу, чтобы ты составил мне компанию в предстоящей мне авантюре.~ */ GOTO 39
  IF ~~ THEN REPLY #57196 /* ~Не знаю зачем, но я хочу, чтобы ты присоединился к моей группе.~ */ GOTO 39
  IF ~~ THEN REPLY #57197 /* ~С тобой мне не о чем говорить, дроу.~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 38.0 38.1
  SAY #57198 /* ~Почему бы и нет? Погоди, я точно смогу что-нибудь придумать... Давай же, Берритил, где твоя смекалка? Ой. В такой-то момент потерпеть неудачу. Прекрасно. Я с тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.2
  SAY #57199 /* ~Безусловно это не стоит моего времени. Что ж, если тебе больше нечего сказать, я пошёл. Мне уже и так хватило этих бессмысленных слов от тебя.~ */
  IF ~~ THEN EXIT
END
