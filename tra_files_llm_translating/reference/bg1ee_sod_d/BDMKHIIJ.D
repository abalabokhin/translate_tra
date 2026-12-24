// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMKHIIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMKHIIJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #35654 /* ~Мы должны пойти другим путем. Назад. Нам следует вернуться.~ [BD35654] */
  IF ~~ THEN EXTERN ~BDIVANN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #35713 /* ~Не верь ей. Она словно паук. Сторонись ее паутины.~ [BD35713] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 7
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 58
END

IF ~~ THEN BEGIN 2 // from:
  SAY #35931 /* ~Нет, не вянут. Это глупо. Ты что, не знаешь, как вянут цветы?~ [BD35931] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 19
END

IF ~~ THEN BEGIN 3 // from:
  SAY #67015 /* ~Доспехи были бы кстати. Я устала от тычков. Устала от кровотечений.~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 94
END

IF ~~ THEN BEGIN 4 // from:
  SAY #56082 /* ~Не знаю. Я попробую. Дух! Открой свои затуманенные глаза. Оставь прошлое позади. Узри правду настоящего.~ [BD56082] */
  IF ~~ THEN EXTERN ~BDCARLIN~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #56230 /* ~Суёшься к мёртвым, <PRO_RACE>? Не плохой способ стать одним из них.~ [BD56230] */
  IF ~~ THEN EXTERN ~BDCROMMU~ 20
END

IF ~~ THEN BEGIN 6 // from:
  SAY #43708 /* ~Я М'Кхиин. Я тут.~ [BD43708] */
  IF ~~ THEN EXTERN ~BDJEGG~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43832 /* ~Доспехи было бы неплохо. Устал от того, что меня тычат. Сыт<PRO_HIMHER> по горло от кровотечений.~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 50
END

IF ~~ THEN BEGIN 8 // from:
  SAY #43837 /* ~Забудь о гоблине. Как и все остальные.~ [BD43837] */
  IF ~~ THEN EXTERN ~BDJEGG~ 51
END

IF ~~ THEN BEGIN 9 // from:
  SAY #43883 /* ~Такое ощущение, что я в западне в куче мечей. Мне это не нравится.~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 57
END

IF ~~ THEN BEGIN 10 // from:
  SAY #43885 /* ~Я тоже так думаю.~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 42
END

IF ~~ THEN BEGIN 11 // from:
  SAY #46607 /* ~Страх - это хорошо. Он делает тебя осторожным. Сохраняет тебе жизнь.~ [BD46607] */
  IF ~~ THEN EXTERN ~BDELANDR~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #46667 /* ~Ты очень любишь себя, дроу. Почему?~ [BD46667] */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 18
END

IF ~~ THEN BEGIN 13 // from:
  SAY #46714 /* ~Один - это уже больше, чем я хотел бы видеть.~ [BD46714] */
  IF ~~ THEN EXTERN ~BDTHARAN~ 1
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT2","BD0114",0)
!Range("BDBEETRH",30)
~ THEN BEGIN 14 // from:
  SAY #47203 /* ~Не нравится это место. Все стоны. Тьфу.~ [BD47203] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT2","BD0114",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 92
END

IF ~~ THEN BEGIN 15 // from:
  SAY #47205 /* ~Ты не слышишь мертвых? Счастливый.~ [BD47205] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT2","BD0114",1)
~ EXIT
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",2)
~ THEN BEGIN 16 // from:
  SAY #47216 /* ~Жуки заботятся только о еде. Возьмите яйца паука. Они оттащат большого подальше от ямы.~ [BD47216] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",3)
~ EXIT
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 20
END

IF ~  Global("CHAPTER","GLOBAL",8)
Global("BD_SDD221","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #47305 /* ~Чую гоблина. Мертвого. Лучший вид гоблинов.~ [BD47305] */
  IF ~~ THEN DO ~MoveToPoint([1089.1796])
~ EXIT
  IF ~  IsValidForPartyDialogue("Baeloth")
~ THEN EXTERN ~BDBAELOJ~ 21
END

IF ~  Global("BD_SDD221","GLOBAL",2)
~ THEN BEGIN 18 // from:
  SAY #47307 /* ~Интересно, что же с ними случилось.~ [BD47307] */
  IF ~~ THEN REPLY #47308 /* ~Можешь разобраться? Быть может, они поделятся с нами чем-то стоящим.~ */ GOTO 19
  IF ~~ THEN REPLY #47309 /* ~В самом деле? Не скажу что меня это особо волнует.~ */ GOTO 20
  IF ~~ THEN REPLY #47310 /* ~Куда больше меня волнует, чтобы ЭТО, что бы то ни было, не навредило нам.~ */ GOTO 21
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47311 /* ~Их убили. Что еще нам нужно знать? Осмотри тела, быть может, у них было при себе что-нибудь полезное.~ */ EXTERN ~BDRASAAJ~ 18
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47311 /* ~Их убили. Что еще нам нужно знать? Осмотри тела, быть может, у них было при себе что-нибудь полезное.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 18.0 20.2
  SAY #47312 /* ~Вызвать их духов? Ага, точно.~ [BD47312] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221","GLOBAL",3)
StartCutSceneMode()
StartCutSceneEx("bdcut221",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #47313 /* ~И не волновало бы. Ты не гоблин. Это не твои подобные, которые тут лежат на земле.~ [BD47313] */
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47314 /* ~Есть ли у них что-то, что могло бы нам приодиться?~ */ EXTERN ~BDRASAAJ~ 18
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47314 /* ~Есть ли у них что-то, что могло бы нам приодиться?~ */ GOTO 21
  IF ~~ THEN REPLY #47315 /* ~Могла бы ты станцевать, чтобы их духи повылезали?~ */ GOTO 19
  IF ~~ THEN REPLY #47316 /* ~Слава богам.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 18.2 18.4 20.1 20.3
  SAY #47320 /* ~От этой брони толку не будет. А вот топор выглядит сносно. Назад. Я вызову ее призраков. Узнаю, что же произошло.~ [BD47320] */
  IF ~~ THEN REPLY #47321 /* ~Это хорошая идея?~ */ GOTO 22
  IF ~~ THEN REPLY #47322 /* ~Что делать, когда появятся призраки?~ */ GOTO 22
  IF ~~ THEN REPLY #47323 /* ~Они мертвы. Оставь это. Есть куда более насущные дела.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1
  SAY #47324 /* ~Зависит от того, с каким настроем призраки откликнутся на зов. Обычно они не любят, когда их тревожат. Отойди в сторону.~ [BD47324] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221","GLOBAL",3)
StartCutSceneMode()
StartCutSceneEx("bdcut221",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #47325 /* ~Я могу ничего не делать. Это, как правило, самая лёгкая вещь.~ [BD47325] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #47339 /* ~Вы все мертвы. Что произошло с вами?~ [BD47339] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 1
END

IF ~~ THEN BEGIN 25 // from:
  SAY #47345 /* ~И М'Кхиин, дочь М'харр.~ [BD47345] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 0
END

IF ~~ THEN BEGIN 26 // from:
  SAY #47352 /* ~В любом случае они ничего нам не скажут полезного.~ [BD47352] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 3
END

IF ~~ THEN BEGIN 27 // from:
  SAY #47360 /* ~Они ненавидят меня, потому что я покинула своё племя.~ [BD47360] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 2
END

IF ~~ THEN BEGIN 28 // from:
  SAY #47367 /* ~Я думаю, что многие вещи делают «Отрыжку» безумным. Расскажи нам, что с тобой случилось. СЕЙЧАС ЖЕ.~ [BD47367] */
  IF ~~ THEN EXTERN ~BDDMAKGR~ 2
END

IF ~~ THEN BEGIN 29 // from:
  SAY #47369 /* ~Ты бы сделал тоже самое.~ [BD47369] */
  IF ~~ THEN REPLY #47370 /* ~Ты удивительная персона, М'Кхиин. Я рад, что ты со мной.~ */ GOTO 30
  IF ~~ THEN REPLY #47371 /* ~Не уверен, что это так. Я не знаю, хватило бы у меня мужества.~ */ GOTO 32
  IF ~~ THEN REPLY #47372 /* ~На самом деле, я бы убил их первым. Но ты права, я бы ушёл. Я думал, что дроу взял тебя, но нет... ты сильнее, чем это, не так ли?~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #47373 /* ~Серьёзно? Ну... хорошо. Теперь, вы четверо. Что случилось с вами? Что вас убило?~ [BD47373] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 3
END

IF ~~ THEN BEGIN 31 // from: 29.2
  SAY #47374 /* ~Все считают, что гоблины слабые. Обычно они правы.~ [BD47374] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 4
END

IF ~~ THEN BEGIN 32 // from: 29.1
  SAY #47375 /* ~Мужество...? Я... не хочу говорить об этом. Вы четверо. Что случилось с вами?~ [BD47375] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 3
END

IF ~~ THEN BEGIN 33 // from:
  SAY #47386 /* ~Правду. Сейчас же.~ [BD47386] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 6
END

IF ~~ THEN BEGIN 34 // from:
  SAY #47395 /* ~Мы закончили, призраки. Возвращайтесь туда, откуда пришли.~ [BD47395] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 8
END

IF ~~ THEN BEGIN 35 // from:
  SAY #47396 /* ~Нет! Он сильнее, чем я - не могу удержать его!~ [BD47396] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 7
END

IF ~~ THEN BEGIN 36 // from:
  SAY #47407 /* ~Говори быстро. Дай нам повод не уничтожать тебя.~ [BD47407] */
  IF ~~ THEN DO ~SetGlobal("SDD221_LOOT","GLOBAL",1)
ContainerEnable("Sdd221_loot",TRUE)
~ UNSOLVED_JOURNAL #56506 /* ~М'Кхиин Грубдоублер

Мне стоит поискать спрятанное сокровище к западу от моста Прибрежного Пути.

Мы наткнулись на тела четырёх наёмников-гоблинов, которые были недавно зверски убиты. М'Кхиин захотела знать, что с ними случилось, поэтому она вызвала их духов обратно на этот план. Они сообщили нам местонахождение тайника с добром к западу от моста Прибрежного Пути. Мне стоит попытаться найти это спрятанное сокровище.~ */ EXTERN ~BDDMAKGR~ 7
END

IF ~  Global("BD_SDD221","GLOBAL",5)
~ THEN BEGIN 37 // from:
  SAY #47448 /* ~Пятнадцать лет я жила с такими гоблинами. Нужно было уйти раньше.~ [BD47448] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221","GLOBAL",6)
~ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 69
END

IF ~~ THEN BEGIN 38 // from:
  SAY #47450 /* ~Мы потратили достаточно времени на них.~ [BD47450] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("BD_SDD221","GLOBAL",5)
StartCutSceneEx("BDCUT223",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 39 // from:
  SAY #47451 /* ~Пошли, уходим отсюда.~ [BD47451] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("BD_SDD221","GLOBAL",5)
StartCutSceneEx("BDCUT223",FALSE)
~ EXIT
END

IF ~  AreaCheck("BD1000")
GlobalGT("BD_SDD221","GLOBAL",4)
Global("BD_SDD221_FOUND","BD1000",1)
GlobalLT("BD_SDD221_LOOT","GLOBAL",2)
~ THEN BEGIN 40 // from:
  SAY #52399 /* ~Лизоблюд Дурного Глаза не солгал.~ [BD52413] */
  IF ~~ THEN REPLY #52400 /* ~Здесь есть что-нибудь, что ты можешь использовать?~ */ GOTO 43
  IF ~~ THEN REPLY #52401 /* ~Было бы неплохо, если бы он упомянул о ловушках.~ */ GOTO 42
  IF ~~ THEN REPLY #52402 /* ~Он был слишком напуган, чтобы лгать.~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.2
  SAY #52403 /* ~Скорее большинство гоблинов перестанут дышать, чем они перестанут лгать.~ [BD52403] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_LOOT","GLOBAL",2)
EraseJournalEntry(56506)
AddJournalEntry(56507,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 40.1
  SAY #52404 /* ~Возможно, он не знал о них. Теперь не имеет значения.~ [BD52404] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_LOOT","GLOBAL",2)
EraseJournalEntry(56506)
AddJournalEntry(56507,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 40.0
  SAY #52405 /* ~Сейчас взглянем.~ [BD52405] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_LOOT","GLOBAL",2)
EraseJournalEntry(56506)
AddJournalEntry(56507,INFO)
~ EXIT
END

IF ~  AreaCheck("BD1000")
Global("BD_SDD221_LOOT","GLOBAL",0)
Global("bd_mkhiin_trigger_once","BD1000",1)
~ THEN BEGIN 44 // from:
  SAY #52406 /* ~Ловушки — работа гоблина. Я знаю.~ [BD52406] */
  IF ~~ THEN REPLY #52407 /* ~Таким образом, ловушками они только привлекают внимание к тому, что пытаются скрыть.~ */ GOTO 45
  IF ~~ THEN REPLY #52408 /* ~Они демонстрируют определённую животную хитрость.~ */ GOTO 46
  IF ~~ THEN REPLY #52409 /* ~Что бы они ни прятали, лучше бы это стоило того.~ */ GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #52410 /* ~Большинство гоблинов не настолько умны.~ [BD52410] */
  IF ~~ THEN DO ~SetGlobal("bd_mkhiin_trigger_once","BD1000",2)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #52411 /* ~Слишком много хитрости для обычных гоблинов.~ [BD52411] */
  IF ~~ THEN DO ~SetGlobal("bd_mkhiin_trigger_once","BD1000",2)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.2
  SAY #52412 /* ~Скоро узнаем.~ [BD52412] */
  IF ~~ THEN DO ~SetGlobal("bd_mkhiin_trigger_once","BD1000",2)
~ EXIT
END

IF ~  Global("BD_SDD221_SPIDER","GLOBAL",1)
AreaCheck("bd0114")
~ THEN BEGIN 48 // from:
  SAY #52413 /* ~Пауки съели только половину этого гоблина. Жилистое мясо, у нас.~ */
  IF ~~ THEN REPLY #52414 /* ~Ловлю тебя на слове. Есть ли что-нибудь на теле, что ты можешь использовать?~ */ DO ~SetGlobal("BD_SDD221_SPIDER","GLOBAL",2)
~ GOTO 49
  IF ~~ THEN REPLY #52415 /* ~На мой взгляд, наполовину съедена — это уже на половину больше, чем нужно.~ */ DO ~SetGlobal("BD_SDD221_SPIDER","GLOBAL",2)
~ GOTO 51
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #52416 /* ~Жилистое мясо всё равно может быть вкусным.~ */ DO ~SetGlobal("BD_SDD221_SPIDER","GLOBAL",2)
~ EXTERN ~BDVOGHIJ~ 7
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #52416 /* ~Жилистое мясо всё равно может быть вкусным.~ */ DO ~SetGlobal("BD_SDD221_SPIDER","GLOBAL",2)
~ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #52417 /* ~Всегда есть что-то, что можно использовать. Просто не всегда хочется использовать, то что можно.~ [BD52417] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 70
END

IF ~~ THEN BEGIN 50 // from: 48.3
  SAY #52419 /* ~Любое мясо вкусно, если одолел голод.~ [BD52419] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 70
END

IF ~~ THEN BEGIN 51 // from: 48.1
  SAY #52420 /* ~Зависит от того, кто ест и кого ест. И насколько голоден тот, кто ест.~ [BD52420] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 70
END

IF ~  Global("BD_SDD221_KRUNTUR","GLOBAL",1)
~ THEN BEGIN 52 // from:
  SAY #52422 /* ~Что это?~ [BD52422] */
  IF ~  CheckStatGT(Player1,11,INT)
~ THEN REPLY #52423 /* ~Остатки сообщества дворфов, которое когда-то здесь обитало.~ */ GOTO 54
  IF ~  !Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #52424 /* ~Военные трофеи, испорченные временем. Многие гоблины погибли и поэтому эти вещи лежат в сырой и унылой пещере. Подойдет тебе что-нибудь из этого?~ */ GOTO 55
  IF ~  OR(3)
Class(LastTalkedToBy,MAGE_ALL)
Class(LastTalkedToBy,DRUID_ALL)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #52425 /* ~Это мантии шамана, не так ли? И жезл? И там, та броня была сделана для гоблина... Постой. В ней что-то есть... неестественная сила, излучаемая металлом.~ */ GOTO 57
  IF ~~ THEN REPLY #52426 /* ~Большая куча хлама.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.3
  SAY #52427 /* ~Не всё из этого. Эти мантии гоблина-шамана. Этот жезл тоже. Или тот доспех там. Я не смогу исполнять танец призыва в нём, но если он крепок, как кажется, то может сохранить меня в живых.~ */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 0
END

IF ~~ THEN BEGIN 54 // from: 52.0
  SAY #52428 /* ~Не дворфов... но здесь есть вещи, которые я могу использовать. Эти мантии гоблина-шамана... этот жезл тоже. Или этот доспех. Я не смогу исполнять танец призыва в нём, но если он крепок, как кажется, то может сохранить мне жизнь.~ */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 0
END

IF ~~ THEN BEGIN 55 // from: 52.1
  SAY #52433 /* ~Не очень, но может этого будет достаточно. Это мантии гоблина-шамана. Этот жезл тоже. Или этот доспех. Я не смогу исполнять танец призыва в нём, но если он крепок, как кажется, то может сохранить мне жизнь.~ [BD52433] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 0
END

IF ~~ THEN BEGIN 56 // from:
  SAY #52436 /* ~Такое бывает. Говори, призрак. Кто ты?~ [BD52436] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 2
END

IF ~~ THEN BEGIN 57 // from: 52.2
  SAY #52437 /* ~Теперь я тоже вижу его. Как будто он пытался скрыться от меня... Я знаю, что ты там, призрак. Говори. Кто ты?~ [BD52437] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 2
END

IF ~~ THEN BEGIN 58 // from: 65.0 65.1
  SAY #52446 /* ~Какой мир мой, живых или призраков? Не могу жить в обоих, уже нет, нужно выбрать... шаман или воин, мантии или доспехи. Не знаю, не знаю...~ [BD52446] */
  IF ~~ THEN REPLY #52447 /* ~Воинов-гоблинов умирает больше, чем представителей других рас, которые приходят мне на ум. Доспехи редко их спасают. Ваши дары более духовные, чем физические. Я советую взять мантии и жезл.~ */ GOTO 59
  IF ~~ THEN REPLY #52448 /* ~Ты на многое способна, М'Кхиин, но нерешительность не для тебя. Сделай свой выбор.~ */ DO ~SetGlobal("BD_SDD221_KRUNTUR","GLOBAL",2)
AddexperienceParty(6000)
AddJournalEntry(56520,QUEST_DONE)
SetGlobal("bd_SDD221e","global",1)
ApplySpellRES("BDNOARM","MKHIIN")
~ GOTO 69
  IF ~~ THEN REPLY #52449 /* ~Скоро у нас будет вечность в мире духов. Возьми доспехи, М'Кхиин. Стань воином.~ */ GOTO 60
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #52450 /* ~Ты прав<PRO_HIMHER>, <CHARNAME>. Я сделаю, как ты говоришь.~ [BD52450] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_KRUNTUR","GLOBAL",2)
AddexperienceParty(6000)
AddJournalEntry(56520,QUEST_DONE)
SetGlobal("bd_SDD221e","global",1)
ApplySpellRES("BDNOARM","MKHIIN")
~ EXIT
END

IF ~~ THEN BEGIN 60 // from: 58.2
  SAY #52450 /* ~Ты прав<PRO_HIMHER>, <CHARNAME>. Я сделаю, как ты говоришь.~ [BD52450] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_KRUNTUR","GLOBAL",2)
AddexperienceParty(6000)
AddJournalEntry(56522,QUEST_DONE)
SetGlobal("bd_SDD221e","global",2)
ApplySpellRES("BDNOROBE","MKHIIN")
~ EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #52452 /* ~Всему, чему он мог научить меня, я знаю давным-давно от своего отца. Крунтур, как ты сюда попал?~ [BD52452] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 4
END

IF ~~ THEN BEGIN 62 // from:
  SAY #52454 /* ~Забудь их. Говори со мной. Как получилось, что ты здесь, Крунтур дак'Декантер?~ [BD52454] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 4
END

IF ~~ THEN BEGIN 63 // from:
  SAY #52460 /* ~Он призрак. Просто шёпот. Нечего бояться.~ [BD52460] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 5
END

IF ~~ THEN BEGIN 64 // from:
  SAY #52462 /* ~И в конце концов, это ничего не значит. Ты можешь навредить чему-нибудь, кроме моих ушей? Скажите мне.~ [BD52462] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 7
END

IF ~~ THEN BEGIN 65 // from:
  SAY #52468 /* ~Это значит «нет».~ [BD52468] */
  IF ~~ THEN REPLY #52469 /* ~Решение за тобой, М'Кхиин. Эти доспехи превосходят твои, но цена велика... Ты обменяешь танцы на компанию Крунтура.~ */ GOTO 58
  IF ~~ THEN REPLY #52470 /* ~Доспехи довольно хороши во всех отношениях, кроме очевидного. Сомневаюсь, что смогу их носить, но я не буду мешать тебе защищать себя.~ */ GOTO 58
  IF ~~ THEN REPLY #52471 /* ~Эта броня превосходит всё, что ты носила раньше. Ты должна использовать её. Рёв Крунтура — это небольшая плата за такую вещь.~ */ GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.2
  SAY #52472 /* ~Танцы и песни мало что значат вне племени. Это мир кулаков и стали.~ [BD52472] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221_KRUNTUR","GLOBAL",2)
AddexperienceParty(6000)
AddJournalEntry(56522,QUEST_DONE)
SetGlobal("bd_SDD221e","global",2)
ApplySpellRES("BDNOROBE","MKHIIN")
~ EXTERN ~BDKRUNTU~ 8
END

IF ~~ THEN BEGIN 67 // from:
  SAY #52474 /* ~Тихо, ты рыдающий к'таарн! Молчи или я брошу этот доспех в ту трещину, и никто никогда больше не услышит твой жалкий голос.~ [BD52474] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 9
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN EXTERN ~BDDORNJ~ 10
END

IF ~~ THEN BEGIN 68 // from:
  SAY #52478 /* ~Продолжай болтать, декантер. Посмотрим, где ты окажешься.~ [BD52478] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 10
END

IF ~~ THEN BEGIN 69 // from: 58.1
  SAY #52480 /* ~Голоса мёртвых поют мне. Я знала многих таких, как Крунтур, в своей жизни. Хватит, если я могу выбирать.~ [BD52480] */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 11
END

IF ~~ THEN BEGIN 70 // from:
  SAY #50809 /* ~Тридцать два из моего племени умерли, пытаясь достать цыплёнка из колодца. Один спустился и утонул. Другой спустился, чтобы вытащить первого. Он утонул. Следующй залез - утонул. Ещё один упал, сломал себе шею, и утонул. И ещё один, и ещё, и так далее. Им стоило бы остановиться после того, как цыплёнок утонул. Ты всегда можешь говорить гоблину, но не стоит говорить ему лишнее.~ [BD50809] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 61
END

IF ~~ THEN BEGIN 71 // from:
  SAY #47602 /* ~С гоблинами. Уже проходили. Народ Каэлар такой же, как и все остальные.~ [BD47602] */
  IF ~~ THEN EXTERN ~BDVALIS~ 7
END

IF ~~ THEN BEGIN 72 // from:
  SAY #47604 /* ~Хвала Каэлар. Боги улыбаются ей.~ [BD47604] */
  IF ~~ THEN EXTERN ~BDVALIS~ 9
END

IF ~~ THEN BEGIN 73 // from:
  SAY #47870 /* ~Мне кажется, что ты ему нравишься.~ [BD47870] */
  IF ~~ THEN SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 79
END

IF ~~ THEN BEGIN 74 // from:
  SAY #40995 /* ~Голоса... В облаке есть голоса...~ [BD40995] */
  IF ~  CheckStatGT("MKHIIN",10,CON)
~ THEN REPLY #40996 /* ~Какие голоса? Что они говорят?~ */ GOTO 75
  IF ~  !CheckStatGT("MKHIIN",10,CON)
~ THEN REPLY #40996 /* ~Какие голоса? Что они говорят?~ */ GOTO 76
  IF ~  CheckStatGT("MKHIIN",10,CON)
~ THEN REPLY #40997 /* ~Ты уверена, что это облако? Ты ела что-нибудь необычное в последнее время? Отстрани голоса и сосредоточься на настоящем.~ */ GOTO 75
  IF ~  !CheckStatGT("MKHIIN",10,CON)
~ THEN REPLY #40997 /* ~Ты уверена, что это облако? Ты ела что-нибудь необычное в последнее время? Отстрани голоса и сосредоточься на настоящем.~ */ GOTO 76
  IF ~~ THEN REPLY #40998 /* ~Выбирайся из облака сейчас же.~ */ GOTO 76
END

IF ~~ THEN BEGIN 75 // from: 74.0 74.2
  SAY #40999 /* ~Они думают, что я одна из них, так как могу слышать их голоса. Они... там... на теле к северу.~ [BD40999] */
  IF ~~ THEN REPLY #41000 /* ~Мы проверим. Спасибо, М'Кхиин. ~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
  IF ~~ THEN REPLY #41001 /* ~Надеюсь, это не какая-то их личная уловка. Нужно взглянуть.~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
  IF ~~ THEN REPLY #41002 /* ~Если это ловушка, то отвечать будешь ты. ~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 76 // from: 74.1 74.3 74.4
  SAY #41003 /* ~Они кричат... Боль, боль! Я не могу... А-а-а-а-а!~ [BD41003] */
  IF ~~ THEN DO ~ForceSpell("MKHIIN",HULK_CONFUSION)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #56423 /* ~Мы идём по мертвецам его племени. Это его не радует.~ [BD56423] */
  IF ~~ THEN EXTERN ~BDMYCELD~ 4
END

IF ~~ THEN BEGIN 78 // from:
  SAY #56426 /* ~Это его не волнует. Он хочет крови.~ [BD56426] */
  IF ~~ THEN EXTERN ~BDMYCELD~ 11
END

IF ~~ THEN BEGIN 79 // from:
  SAY #56427 /* ~Он не удивлён, что мешки с костями его не понимают. Мы не... здоровы? Он знает, что мы не хотели причинить вреда, но говорит, что нам всё равно придётся платить. Наши тела будут кормить его племя, давая жизнь живым, чтобы восполнить то, чего мы лишили мёртвых.~ [BD56427] */
  IF ~~ THEN EXTERN ~BDMYCELD~ 11
END

IF ~  Global("BD_SDD317_WYRMS","BD5100",0)
~ THEN BEGIN 80 // from:
  SAY #41578 /* ~Здесь что-то не так. Столько гнева в воздухе. Трудно дышать.~ [BD41578] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD317_WYRMS","BD5100",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 85
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 85
END

IF ~~ THEN BEGIN 81 // from:
  SAY #45816 /* ~Возможно. Дух, ты меня слышишь? Поговори со мной сейчас, если сможешь.~ [BD45816] */
  IF ~~ THEN EXTERN ~BDSOTUK~ 2
END

IF ~~ THEN BEGIN 82 // from:
  SAY #45872 /* ~Возможно... Призрак! Открой глаза. Видишь меня. Говори со мной.~ [BD45872] */
  IF ~~ THEN EXTERN ~BDETTIN~ 3
END

IF ~~ THEN BEGIN 83 // from:
  SAY #41847 /* ~Они слышали о тебе. Как чудесно!~ [BD41847] */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 29
END

IF ~~ THEN BEGIN 84 // from:
  SAY #40365 /* ~Ничего, чтобы спасти его. Могу лишь избавить от страданий.~ [BD40365] */
  IF ~~ THEN EXTERN ~BDPCRUS~ 6
END

IF ~~ THEN BEGIN 85 // from:
  SAY #41555 /* ~С виду они похожи на грибы, но могут двигаться, думать и убивать тех, кто попытается их обобрать.~ [BD41555] */
  IF ~~ THEN EXTERN ~BDFERRUS~ 30
END

IF ~~ THEN BEGIN 86 // from:
  SAY #49175 /* ~Почему?~ [BD49175] */
  IF ~~ THEN EXTERN ~BDSINDRE~ 14
END

IF ~~ THEN BEGIN 87 // from:
  SAY #58815 /* ~Или убей нас. Тогда кому-то ещё придется с этим столкнуться, так что это хорошо.~ [BD58815] */
  IF ~~ THEN EXTERN ~BDSINDRE~ 14
END

IF ~~ THEN BEGIN 88 // from:
  SAY #50143 /* ~Кто поставил тебя здесь, дракон? Кто велел тебе следить за дверями?~ [BD50143] */
  IF ~~ THEN EXTERN ~BDHALATA~ 1
END

IF ~~ THEN BEGIN 89 // from:
  SAY #50145 /* ~Я знаю призраков. Этот не хочет убивать нас. Я уверена в этом.~ [BD50145] */
  IF ~~ THEN EXTERN ~BDHALATA~ 4
END

IF ~~ THEN BEGIN 90 // from:
  SAY #50163 /* ~Сомневаюсь. Не узнаем, если не попробуем.~ [BD50163] */
  IF ~~ THEN EXTERN ~BDHALATA~ 9
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 32
END

IF ~~ THEN BEGIN 91 // from:
  SAY #50165 /* ~Я встречала призраков и похуже этого, змеевидный. Хочешь познакомлю?~ [BD50165] */
  IF ~~ THEN EXTERN ~BDHALATA~ 7
END

IF ~~ THEN BEGIN 92 // from:
  SAY #50188 /* ~Не ври призраку дракона.~ [BD50188] */
  IF ~~ THEN EXTERN ~BDHALATA~ 21
END

IF ~~ THEN BEGIN 93 // from:
  SAY #50306 /* ~Приложить усилия, получить награду. Звучит разумно.~ [BD50306] */
  IF ~~ THEN EXTERN ~BDHALAT~ 17
END

IF ~~ THEN BEGIN 94 // from:
  SAY #37460 /* ~Я сделаю всё, что смогу.~ [BD37460] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 4
END

IF ~~ THEN BEGIN 95 // from:
  SAY #37482 /* ~Их не интересует твое сердце. Оно никого не волнует.~ [BD37482] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 19
END

IF ~~ THEN BEGIN 96 // from:
  SAY #70447 /* ~<CHARNAME> заботится о своих собственных проблемах.~ */
  IF ~~ THEN EXTERN ~BDNEDERL~ 19
END

IF ~~ THEN BEGIN 97 // from:
  SAY #37497 /* ~Я сделаю всё, что смогу.~ [BD37497] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 16
END

IF ~~ THEN BEGIN 98 // from:
  SAY #37499 /* ~Мне не нужны неприятности.~ [BD37499] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 22
END

IF ~~ THEN BEGIN 99 // from:
  SAY #37532 /* ~Бывало и хуже.~ [BD37532] */
  IF ~~ THEN EXTERN ~BDDELANC~ 8
END

IF ~~ THEN BEGIN 100 // from:
  SAY #43979 /* ~Как бы то ни было, держу пари, что она жаловалась по этому поводу.~ [BD43979] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 34
END

IF ~~ THEN BEGIN 101 // from:
  SAY #61095 /* ~Глупец. Твои знакомые не приносят ничего хорошего.~ [BD61095] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 46
END

IF ~~ THEN BEGIN 102 // from:
  SAY #37827 /* ~Глупый поступок. Ужасно глупый.~ [BD37827] */
  IF ~~ THEN EXTERN ~BDBELBEN~ 5
END

IF ~~ THEN BEGIN 103 // from:
  SAY #38211 /* ~Снова клетки. Уже тошнит от решеток. Их слишком много.~ [BD38211] */
  IF ~~ THEN EXTERN ~BDTOLIKS~ 0
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 79
END

IF ~~ THEN BEGIN 104 // from:
  SAY #38217 /* ~Выпусти их, <CHARNAME>.~ [BD38217] */
  IF ~~ THEN EXTERN ~BDTHRUDD~ 1
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN EXTERN ~BDBAELOJ~ 35
END

IF ~~ THEN BEGIN 105 // from:
  SAY #38747 /* ~По крайней мере не холодно.~ [BD38747] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from:
  SAY #39819 /* ~Когда придет время, Маглубиет заберет меня, а не ты. Но время еще не пришло.~ [BD39819] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 42
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 43
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 44
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 45
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 107 // from:
  SAY #39005 /* ~Нет! Я не допущу, чтоб меня снова забрали... я лучше умру!~ [BD39005] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 108 // from:
  SAY #39059 /* ~Теперь я догадываюсь, что ты думаешь обо мне, <CHARNAME>. Мне было спокойнее, не зная этого.~ [BD39059] */
  IF ~  !Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39060 /* ~Мне очень жаль, М'Кхиин. Сгоряча я поступил<PRO_HIMHER> неправильно по отношению к тебе. Я никогда не прощу себе этого.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 109
  IF ~  Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39060 /* ~Мне очень жаль, М'Кхиин. Сгоряча я поступил<PRO_HIMHER> неправильно по отношению к тебе. Я никогда не прощу себе этого.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 112
  IF ~  !Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39061 /* ~Знай, что я никогда не позволю этому мерзкому дьяволу забрать тебя.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 110
  IF ~  Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39061 /* ~Знай, что я никогда не позволю этому мерзкому дьяволу забрать тебя.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 112
  IF ~  !Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39062 /* ~Гоблинша, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 111
  IF ~  Global("bd_thrix_mark_mkhiin","global",1)
~ THEN REPLY #39062 /* ~Гоблинша, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",3)
~ GOTO 112
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #39063 /* ~Я тоже.~ [BD39063] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from: 108.2
  SAY #39064 /* ~Я даже не догадывалась. Совсем не догадывалась. Поверила только твоим словам.~ [BD39064] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from: 108.4
  SAY #39065 /* ~Ты ничем не отличаешься от прочих. Я была глупа, считая иначе.~ [BD39065] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from: 108.1 108.3 108.5
  SAY #69993 /* ~Я переживу это. Как обычно. Помоги мне, если будешь рядом, но я не буду на это рассчитывать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from:
  SAY #39236 /* ~Это как искупаться не намокнув. Оранжевая леди, вот кто она.~ [BD39236] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 80
END

IF ~~ THEN BEGIN 114 // from:
  SAY #39284 /* ~Не сама. Не из этого места.~ [BD39284] */
  IF ~~ THEN EXTERN ~BDAUN~ 26
END

IF ~~ THEN BEGIN 115 // from:
  SAY #39339 /* ~Проход закрыт — это хорошо. Однако, мы еще в ловушке — а это совсем нехорошо.~ [BD39339] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #65814 /* ~Что он имеет в виду?~ [BD65814] */
  IF ~~ THEN DO ~SoundActivate("SS_Soldier",TRUE)
ActionOverride("bdbence",EscapeArea())
~ EXIT
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 48
END

IF ~~ THEN BEGIN 117 // from:
  SAY #39399 /* ~Ты сделал<PRO_HIMHER> для меня многое, <CHARNAME>. Я... Я бы хотел помочь тебе. Но похоже мне пора убираться отсюда.~ [BD39399] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from:
  SAY #61461 /* ~Заманчиво. Возможно, нам удастся что-то из этого сделать, что могло бы помочь. Наверное.~ [BD61461] */
  IF ~~ THEN EXTERN ~BDXERRA~ 2
END

IF ~~ THEN BEGIN 119 // from:
  SAY #48201 /* ~Слишком много боли, очень беспокойный. Готовься к битве.~ [BD48201] */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
ActionOverride("bdyestim",Polymorph(FIGHTER_MALE_HUMAN))
ChangeSpecifics("bdyestim",THIEF)
ActionOverride("bdyestim",Enemy())
ActionOverride("bdyestim",Attack([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 120 // from:
  SAY #61467 /* ~Она постоянно путается под ногами. Глупая. Уберите её от больных.~ [BD61467] */
  IF ~~ THEN EXTERN ~BDZIDRAN~ 2
END

IF ~~ THEN BEGIN 121 // from:
  SAY #61474 /* ~Кора терновника может помочь. Возможно, он растёт в лечу, а возможно и нет.~ [BD61474] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61438,QUEST)
~ EXTERN ~BDDOSIA~ 16
END

IF ~~ THEN BEGIN 122 // from:
  SAY #40123 /* ~Кто-то застрял под этими лозами.~ [BD40123] */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 1
END

IF ~~ THEN BEGIN 123 // from:
  SAY #40954 /* ~Не думай слишком долго.~ [BD40954] */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 16
END

IF ~~ THEN BEGIN 124 // from:
  SAY #40688 /* ~Может быть их убили. Береги себя.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
END

IF ~~ THEN BEGIN 125 // from:
  SAY #40702 /* ~Кровавая точно. Не знаю насчет славной.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 211
END

IF ~~ THEN BEGIN 126 // from:
  SAY #54786 /* ~Кулак Маглубиета! Я не хочу слушать эту чушь.~ [BD54786] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 176
END

IF ~~ THEN BEGIN 127 // from:
  SAY #51725 /* ~Я не пойду с вами, поедатели червяков. Убирайтесь отсюда.~ [BD51725] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",1)
~ EXTERN ~BDBATTUK~ 14
END

IF ~~ THEN BEGIN 128 // from:
  SAY #56431 /* ~Чтобы изменить мнение гоблина, потребуется нечто большее, чем слова.~ [BD56431] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdsdd252",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 129 // from:
  SAY #51740 /* ~Пошли прочь, лизуны грязи! Бегите, пока ещё можете!~ [BD51740] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 7
END

IF ~~ THEN BEGIN 130 // from:
  SAY #51753 /* ~Я решаю, с кем я хочу быть.~ [BD51753] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",1)
~ EXTERN ~BDRAGGEM~ 9
END

IF ~~ THEN BEGIN 131 // from:
  SAY #51756 /* ~Не идёт. Не буду делать этого.~ [BD51756] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 9
END

IF ~~ THEN BEGIN 132 // from:
  SAY #56444 /* ~Они правы. Иди своей дорогой, и позволь мне идти своей.~ [BD56444] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 13
END

IF ~~ THEN BEGIN 133 // from:
  SAY #56445 /* ~А почему бы и нет?~ [BD56445] */
  IF ~~ THEN REPLY #56446 /* ~Прости меня, М'Кхиин. Я не хотел проявить неуважение. Ты хочешь пойти с ними? Они тебе подобные.~ */ GOTO 135
  IF ~~ THEN REPLY #56447 /* ~Прости, М'Кхиин. Я просто не привык видеть гоблинов, которые заранее обдумывают такие вещи... конечно, исключая присутствующих. Им повезёт, если ты их возглавишь.~ */ EXTERN ~BDRAGGEM~ 12
  IF ~~ THEN REPLY #56448 /* ~Избавь меня от своего сарказма, гоблин. Знай своё место.~ */ EXTERN ~BDBATTUK~ 20
END

IF ~~ THEN BEGIN 134 // from:
  SAY #56450 /* ~Не хочу на его место. Встаю на своё собственное.~ [BD56450] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 13
END

IF ~~ THEN BEGIN 135 // from: 133.0
  SAY #56451 /* ~Достаточно было своих подобных. Ищу в данный момент других видов.~ [BD56451] */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 13
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 146
END

IF ~~ THEN BEGIN 136 // from:
  SAY #56464 /* ~Я буду помнить.~ [BD56464] */
  IF ~~ THEN DO ~AddJournalEntry(61894,INFO)
SetGlobal("BD_SDD251","GLOBAL",3)
SetGlobal("BDSDD251_TALK","GLOBAL",2)
~ EXIT
END

IF ~  Global("BDSDD251_TALK","GLOBAL",1)
~ THEN BEGIN 137 // from:
  SAY #51757 /* ~Я... благодарю тебя, <CHARNAME>. Не каждый <PRO_RACE> готов пролить кровь за гоблина.~ [BD51757] */
  IF ~~ THEN REPLY #51759 /* ~Мы не делимся на расы, М'Кхиин - или не должны, по крайне мере. Это то, что действительно имеет значение.~ */ GOTO 138
  IF ~~ THEN REPLY #51760 /* ~Ты бы сделала тоже самое на моём месте.~ */ GOTO 139
  IF ~~ THEN REPLY #51761 /* ~Тебе не нужно, что кто-нибудь за тебя постоял, гоблин. С того момента, как они пересекли тебе путь, смерть этих глупцов была неизбежной.~ */ GOTO 140
END

IF ~~ THEN BEGIN 138 // from: 137.0
  SAY #51762 /* ~Ты заступился за меня. Я этого не забуду.~ [BD51762] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",3)
AddexperienceParty(12000)
~ EXIT
END

IF ~~ THEN BEGIN 139 // from: 137.1
  SAY #51763 /* ~Может быть. Не знаю, верю ли я в это. Скорее всего, сейчас, во всяком случае. Ты заступился за меня. Я этого не забуду.~ [BD51763] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",3)
AddexperienceParty(12000)
~ EXIT
END

IF ~~ THEN BEGIN 140 // from: 137.2
  SAY #51764 /* ~Я бы хотела в это верить. Ты заступился за меня. Многие бы не стали. Я этого не забуду.~ [BD51764] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",3)
AddexperienceParty(12000)
~ EXIT
END

IF ~  Global("BDSDD251_TALK","GLOBAL",2)
~ THEN BEGIN 141 // from:
  SAY #56466 /* ~Что это было? Ты дал этим змеям золото... Всё, что они заслужили, так это боль!~ [BD56466] */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #56467 /* ~Ты бы предпочла, чтобы я отдал им тебя?~ */ EXTERN ~BDDORNJ~ 147
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #56467 /* ~Ты бы предпочла, чтобы я отдал им тебя?~ */ GOTO 142
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #56468 /* ~Это лучше, чем бой.~ */ EXTERN ~BDDORNJ~ 147
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #56468 /* ~Это лучше, чем бой.~ */ GOTO 144
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56469 /* ~Я сделал то, что считал правильным.~ */ EXTERN ~BDBAELOJ~ 47
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56469 /* ~Я сделал то, что считал правильным.~ */ GOTO 143
END

IF ~~ THEN BEGIN 142 // from: 141.1
  SAY #56473 /* ~Они не могли взять меня. Не позволила бы им. Никогда.~ [BD56473] */
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #56474 /* ~Ты бы хотела видеть своих подобных убитыми вместо того, чтобы договориться с ними?~ */ EXTERN ~BDEDWINJ~ 102
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #56474 /* ~Ты бы хотела видеть своих подобных убитыми вместо того, чтобы договориться с ними?~ */ GOTO 143
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #56475 /* ~Я бы тоже. Если бы мне пришлось сражаться за тебя, я бы, конечно, так и сделал.~ */ EXTERN ~BDRASAAJ~ 127
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #56475 /* ~Я бы тоже. Если бы мне пришлось сражаться за тебя, я бы, конечно, так и сделал.~ */ GOTO 144
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #56476 /* ~Если у тебя есть проблемы с тем, как я поступил с твоими собратьями... или с чем-то ещё... смирись с этим. Уходи, если нужно. Но если ты останешься со мной, не осуждай меня больше.~ */ EXTERN ~BDJAHEIJ~ 85
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #56476 /* ~Если у тебя есть проблемы с тем, как я поступил с твоими собратьями... или с чем-то ещё... смирись с этим. Уходи, если нужно. Но если ты останешься со мной, не осуждай меня больше.~ */ GOTO 145
END

IF ~~ THEN BEGIN 143 // from: 141.5 142.1 144.0
  SAY #56479 /* ~Ты договариваешься, когда тебе это нужно. Мы нет. В следующий раз используй свою голову.~ [BD56479] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",3)
AddexperienceParty(12000)
~ EXIT
END

IF ~~ THEN BEGIN 144 // from: 141.3 142.3
  SAY #56484 /* ~Эти проныры не смогли бы нас одолеть. Если бы мы сражались с ними, они были бы мертвы, и теперь у нас было бы их золото, а не у них наше.~ [BD56484] */
  IF ~~ THEN GOTO 143
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 131
END

IF ~~ THEN BEGIN 145 // from: 142.5
  SAY #56486 /* ~Ты обладаешь великой силой, <PRO_RACE>. Я чувствую это. Но лопата ничего не стоит в руках того, кто не будет копать. Запомни это.~ [BD56486] */
  IF ~~ THEN DO ~SetGlobal("BDSDD251_TALK","GLOBAL",3)
AddexperienceParty(12000)
~ EXIT
END

IF ~~ THEN BEGIN 146 // from:
  SAY #50211 /* ~Они лущили тела. Отправляли духов во тьму, оставляя пустые оболочки позади.~ [BD50211] */
  IF ~~ THEN EXTERN ~BDDM01~ 3
END

IF ~~ THEN BEGIN 147 // from:
  SAY #58245 /* ~Я только что сказал это. Ты делаешь это сейчас.~ [BD58245] */
  IF ~~ THEN EXTERN ~BDHESTER~ 10
END

IF ~~ THEN BEGIN 148 // from:
  SAY #48017 /* ~От боли больно, но она делает тебя сильнее. Бойся смерти, и у тебя никогда не будет жизни.~ [BD48017] */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_hester_skill","global",2)
~ EXTERN ~BDHESTER~ 9
END

IF ~~ THEN BEGIN 149 // from:
  SAY #48084 /* ~Не пытайся сражаться как великан. Удары вверх, тебя изматают.~ [BD48084] */
  IF ~~ THEN EXTERN ~BDCLOVIS~ 4
END

IF ~~ THEN BEGIN 150 // from:
  SAY #48086 /* ~Научись сражаться сегодня. Позже меньше забудешь.~ [BD48086] */
  IF ~~ THEN EXTERN ~BDCLOVIS~ 5
END

IF ~~ THEN BEGIN 151 // from:
  SAY #59504 /* ~Пусть будет так.~ [BD59504] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 224
END

IF ~~ THEN BEGIN 152 // from:
  SAY #59507 /* ~Ты будешь? Зачем?~ [BD59507] */
  IF ~~ THEN EXTERN ~BDKJARVA~ 9
END

IF ~~ THEN BEGIN 153 // from:
  SAY #63556 /* ~Я понял, что ты имеешь в виду.~ [BD63556] */
  IF ~~ THEN EXTERN ~BDDARAN~ 3
END

IF ~~ THEN BEGIN 154 // from:
  SAY #69126 /* ~Трусы. Они нападают на дракона, только потому что он маленький и слабый.~ [BD69126] */
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~BDJAHEIJ~ 107
  IF ~  !IsValidForPartyDialogue("Jaheira")
~ THEN EXIT
END
