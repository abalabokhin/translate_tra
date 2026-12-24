// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBAELOJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBAELOJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #40014 /* ~Мрачная малютка не может пойти со своим бывшим и злым хозяином. Замечательно, аж противно до тошноты.~ [BD40014] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40015 /* ~Я знаю, что у тебя нет причин доверять Баэлоту, М'Кхиин, но ты можешь доверять мне. Неужели я не могу убедить тебя оставить прошлое позади?~ */ EXTERN ~BDMKHIIN~ 28
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #40015 /* ~Я знаю, что у тебя нет причин доверять Баэлоту, М'Кхиин, но ты можешь доверять мне. Неужели я не могу убедить тебя оставить прошлое позади?~ */ EXTERN ~BDMKHIIN~ 30
  IF ~~ THEN REPLY #40016 /* ~Заткнись, Баэлот. Эта гоблинша стоит десятерых таких, как ты. Прочь.~ */ GOTO 1
  IF ~~ THEN REPLY #40017 /* ~Тебе придется привыкнуть к ее компании.~ */ GOTO 1
  IF ~~ THEN REPLY #40018 /* ~Тогда уходи, гоблинша. Мне не нужен конфликт.~ */ EXTERN ~BDMKHIIN~ 26
END

IF ~~ THEN BEGIN 1 // from: 0.2 0.3
  SAY #40025 /* ~Ты будешь сожалеть об этом.~ [BD40025] */
  IF ~~ THEN REPLY #40026 /* ~Не думаю. А теперь оставь меня.~ */ GOTO 3
  IF ~~ THEN REPLY #62074 /* ~К югу отсюда находится лагерь Пламенного Кулака. Иди туда и скажи им, что <CHARNAME> послал тебя. Они привыкли к дуэргарам и дроу. Они не доставят тебе слишком много хлопот.~ */ GOTO 2
  IF ~~ THEN REPLY #62075 /* ~Жди меня здесь. Если мне понадобится шоумен, я за тобой вернусь.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #40033 /* ~Я какое-то время побуду в этом лагере, пока что он он меня забавляет.~ [BD40033] */
  IF ~~ THEN REPLY #62091 /* ~М'Кхиин. Теперь ты присоединишься ко мне?~ */ DO ~SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
SetGlobal("bd_npc_camp","locals",1)
LeaveParty()
~ EXTERN ~BDMKHIIN~ 23
  IF ~~ THEN REPLY #62092 /* ~Лучше тебе уже идти, гоблин.~ */ DO ~SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
SetGlobal("bd_npc_camp","locals",1)
LeaveParty()
~ EXTERN ~BDMKHIIN~ 25
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.2
  SAY #40029 /* ~Фух! Баэлоту Барритилу будет лучше без твоего сборища скотов.~ [BD40029] */
  IF ~~ THEN REPLY #40030 /* ~М'Кхиин, теперь ты присоединишься ко мне?~ */ DO ~SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
LeaveParty()
~ EXTERN ~BDMKHIIN~ 23
  IF ~~ THEN REPLY #40031 /* ~Пора избавляться от всякого мусора. Лучше тоже отправляйся своей дорогой, гоблинша.~ */ DO ~SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
LeaveParty()
~ EXTERN ~BDMKHIIN~ 25
END

IF ~~ THEN BEGIN 4 // from:
  SAY #35630 /* ~Группа освободителей пытается помешать нам пересечь мост. Интересная головоломка.~ [BD35630] */
  IF ~~ THEN EXTERN ~BDIVANN~ 0
END

IF ~~ THEN BEGIN 5 // from:
  SAY #64773 /* ~Пламенный кулак не желает вникать в факты. Эта Ложная Светящаяся Дамочка светится от защитных заклинаний, окружающих её.~ [BD64773] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 34
END

IF ~~ THEN BEGIN 6 // from:
  SAY #35928 /* ~Визгливая мымра — вот она кто. При этом укрытая саваном самовлюбленности и ханжества.~ [BD35928] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 19
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43619 /* ~Это будет для меня маленьким наслаждением.~ [BD43619] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",3)
SetGlobal("BD2100GL","GLOBAL",3)
SetGlobal("bd_sdd200_baeloth","bd2100",1)
StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutgl3",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #56062 /* ~Если кто-то и может спеть такую песню, чтобы размягчить камень, так это я!~ [BD56062] */
  IF ~~ THEN EXTERN ~BDMENHI1~ 2
END

IF ~~ THEN BEGIN 9 // from:
  SAY #56063 /* ~Я разрушу свою рациональность для ритуала, чтобы заставить этот скрытный камень смягчиться!~ [BD56063] */
  IF ~~ THEN EXTERN ~BDMENHI2~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #56064 /* ~Хотя я не бард, я дарую свой чарующий вокал этому бестолковому валуну!~ [BD56064] */
  IF ~~ THEN EXTERN ~BDMENHI3~ 2
END

IF ~~ THEN BEGIN 11 // from:
  SAY #56065 /* ~Мой мелодичный шёпот растопит этот таинственный менгир!~ [BD56065] */
  IF ~~ THEN EXTERN ~BDMENHI4~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #56069 /* ~Наверняка мои шепелявые слова раскачают эту каменную плиту!~ [BD56069] */
  IF ~~ THEN EXTERN ~BDMENHI5~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56244 /* ~Я услажу этот немой камень отменным сольным концертом!~ [BD56244] */
  IF ~~ THEN EXTERN ~BDMENHI6~ 2
END

IF ~~ THEN BEGIN 14 // from:
  SAY #36600 /* ~Т-с-с-с. Будет забавнее, если мы оставим эту маленькую леди непросвещенной.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #36600 /* ~Т-с-с-с. Будет забавнее, если мы оставим эту маленькую леди непросвещенной.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #43452 /* ~Магия камня распространится, поразив сначала слабых, а затем и сильных. Мы должны найти изначальное заклинание, чтобы прервать его распространение.~ [BD43452] */
  IF ~~ THEN EXTERN ~BDBF2~ 3
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 74
END

IF ~~ THEN BEGIN 17 // from:
  SAY #46666 /* ~Безусловно, хотя признание своих индивидуальных способностей также является замечательным атрибутом.~ [BD46666] */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 18
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 12
END

IF ~~ THEN BEGIN 18 // from:
  SAY #46668 /* ~О, заткни свой рот, злобный негодяй.~ [BD46668] */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 17
END

IF ~~ THEN BEGIN 19 // from:
  SAY #60753 /* ~Совершенно верно!~ */
  IF ~~ THEN EXTERN ~BDPRITCH~ 24
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",2)
~ THEN BEGIN 20 // from:
  SAY #47217 /* ~Лучше следи за шумной мелкой тварью. Ломать преграды явно по ее части.~ [BD47217] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",3)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #47306 /* ~Злобный монстр сам себя проявил. Вот видешь, через сколько мне пришлось пройти?~ [BD47306] */
  IF ~~ THEN DO ~ActionOverride("MKHIIN",MoveToPoint([1089.1796]))
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #52451 /* ~Этот противный подлец предостаточно порочен на мой вкус.~ [BD52451] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 61
END

IF ~~ THEN BEGIN 23 // from:
  SAY #50817 /* ~Несмотря на свои уменьшенные размеры, собака ведёт себя бесстрашно. Смею сказать, что она бы показал себя в моей страшной яме.~ */
  IF ~~ THEN EXTERN ~BDDOGW01~ 5
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 14
END

IF ~~ THEN BEGIN 24 // from:
  SAY #37642 /* ~Какое расточительство. Мы могли бы нажиться с помощью этих червей за крошечную плату, чтобы увидеть, каков ты. Зачем за просто так это отдавать?~ [BD37642] */
  IF ~~ THEN EXTERN ~BDWILCH~ 5
END

IF ~~ THEN BEGIN 25 // from:
  SAY #41795 /* ~Если бы не я, то всех бы давно повырезали уже не один десяток раз. И не сотню раз!~ [BD41795] */
  IF ~~ THEN REPLY #41796 /* ~Это правда. Баэлот — ценный союзник и его помощь неоценима.~ */ EXTERN ~BDSHAPUR~ 20
  IF ~~ THEN REPLY #41797 /* ~Прости Баэлота, он любит преувеличивать. Однако, не отрицаю, что иногда от него есть польза. Пожалуй, мы пойдем. ~ */ EXTERN ~BDSHAPUR~ 21
  IF ~~ THEN REPLY #41798 /* ~Довольно. Это было в прошлом, когда мы шли разными путями.~ */ EXTERN ~BDSHAPUR~ 20
END

IF ~~ THEN BEGIN 26 // from:
  SAY #41839 /* ~Мое пребывание на поверхности не было гладким, это правда. Я расскажу несколько историй, которые могли бы послужить примером...~ [BD41839] */
  IF ~~ THEN EXTERN ~BDKAELET~ 4
END

IF ~~ THEN BEGIN 27 // from:
  SAY #41841 /* ~Ты знаешь, как меня зовут? Мое бесславие проникло даже в Андердарк! Конечно, меня это не удивляет.~ [BD41841] */
  IF ~~ THEN EXTERN ~BDUMAR~ 5
END

IF ~~ THEN BEGIN 28 // from:
  SAY #41844 /* ~Дура-что там? В твоем оскорбительном наименовании отсутствует соответствующий трепет, который следует ассоциировать с таким знаменитым чародеем, как я — Распорядитель, Баэлот Барритил.~ [BD41844] */
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDUMAR~ 6
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 73
END

IF ~~ THEN BEGIN 29 // from:
  SAY #41848 /* ~«Зарабатывает на жизнь»? Мои превосходные представления прекраснее платины!~ [BD41848] */
  IF ~~ THEN EXTERN ~BDKAELET~ 5
END

IF ~~ THEN BEGIN 30 // from:
  SAY #66069 /* ~Дроу дроу рознь. Нельзя стричь всех обитателей Андердарка под одну гребёнку, как нежелательных.~ [BD66069] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 30
END

IF ~~ THEN BEGIN 31 // from:
  SAY #49150 /* ~Осторожно, я вижу марку Шевараша на амулете этой красотки. Она служит стражу эльфийских поселений, убийце дроу.~ [BD49150] */
  IF ~~ THEN EXTERN ~BDSINDRE~ 3
END

IF ~~ THEN BEGIN 32 // from:
  SAY #50164 /* ~Не воспринимай всерьёз эту ужасную полоумную. Из-за её бездумной гипотезы нам могут выпустить кишки.~ [BD50164] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 91
END

IF ~~ THEN BEGIN 33 // from:
  SAY #40544 /* ~Ах, какая прекрасная аллитерация!~ [BD40544] */
  IF ~~ THEN EXTERN ~BDFLOSS~ 7
END

IF ~~ THEN BEGIN 34 // from:
  SAY #60427 /* ~Хм, мне нравится стиль Мордауса...~ [BD60427] */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #38218 /* ~Да уж. Освободить отряд неуправляемых троллей. Великолепная идея. Если захочешь меня найти, я буду уже далеко отсюда.~ */
  IF ~~ THEN EXTERN ~BDTHRUDD~ 1
END

IF ~~ THEN BEGIN 36 // from:
  SAY #38288 /* ~Мне казалось я видел превосходную стрельбу, но это было гораздо зрелищнее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #38746 /* ~Ох, круги ада. И так сойдет, пламя всё скроет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #38951 /* ~«Лакея»? По-моему <PRO_GIRLBOY> дешево и неправильно истолковывает мою мысль: «Я не подчинюсь тебе».~ [BD38951] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 66
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 67
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 68
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 69
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 39 // from:
  SAY #39004 /* ~Договор является окончательным. Обычаи принуждают меня сотрудничать.~ [BD39004] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 40 // from:
  SAY #39052 /* ~Что ты творишь, <CHARNAME>? Отказываешься от плодотворной дружбы, возлагая надежды на шаткую удачу, чтобы избавить меня от этого отвратительного дьявола?~ [BD39052] */
  IF ~  !Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39053 /* ~Прости меня, Баэлот. Я действовал<PRO_HIMHER> на скорую руку, не обдумав.~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 41
  IF ~  Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39053 /* ~Прости меня, Баэлот. Я действовал<PRO_HIMHER> на скорую руку, не обдумав.~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 44
  IF ~  !Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39054 /* ~Успокойся, Баэлот. Всё обернулось к лучшему, не так ли?~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 42
  IF ~  Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39054 /* ~Успокойся, Баэлот. Всё обернулось к лучшему, не так ли?~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 44
  IF ~  !Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39055 /* ~Удача не имеет ничего общего с этим. Я верю в себя... тебе неплохо было бы делать тоже самое. Ты всё еще со мной, не так ли?~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 43
  IF ~  Global("bd_thrix_mark_baeloth","global",1)
~ THEN REPLY #39055 /* ~Удача не имеет ничего общего с этим. Я верю в себя... тебе неплохо было бы делать тоже самое. Ты всё еще со мной, не так ли?~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",3)
~ GOTO 44
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #39056 /* ~Попомни мои слова: из-за спешки делают ошибки. Из-за ошибок страдают. В следующий раз, думай, прежде чем будешь действовать.~ [BD39056] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from: 40.2
  SAY #39057 /* ~У нас есть разногласия, но признаю, что чувствую себя гораздо менее комфортно, сотрудничая с таким высокомерным персонажем, как ты.~ [BD39057] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 40.4
  SAY #39058 /* ~Да, хотя я чувствую себя гораздо менее комфортно, сотрудничая с таким высокомерным персонажем, как ты.~ [BD39058] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 40.1 40.3 40.5
  SAY #69992 /* ~Когда подлый демон придёт, чтобы забрать мою душу, я буду ждать от тебя серьёзной поддержки, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #39338 /* ~Нашей авернальной победе будет грош цена, если мы не освободим этот мерзкий склеп.~ [BD39338] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 46 // from:
  SAY #39402 /* ~Этот жестокий и кровавый поступок несомненно очернит твою биографию.~ [BD39402] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from:
  SAY #56471 /* ~Как трогательно. Само благоразумие могло положить в карман преличную сумму, отдав вредителя обратно её же народу.~ [BD56471] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 142
END

IF ~  Global("bd_baeloth_reputation_warning","GLOBAL",1)
~ THEN BEGIN 48 // from:
  SAY #60606 /* ~Умный понимает с полуслова, <CHARNAME>. Твоя мерзкая привычка защищать обездоленных и угнетённых не решает проблему этого дроу. Похоже, твоя слабоумная целеустремлённость к героизму исчерпала себя.~ [BD60606] */
  IF ~~ THEN REPLY #60607 /* ~Мне жаль слышать это, Бэлот. Но ты должен знать, что для меня превыше всего - поддержание общественного порядка, а собственная выгода уже на втором месте.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 49
  IF ~~ THEN REPLY #60608 /* ~Если тебе так станет легче, представь, что всё, что мы делаем - это игра. Людям нужны герои. Я просто даю им то, чего они хотят.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 49
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #60609 /* ~Твоё спокойствие - это моя задача.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 50
  IF ~  !CheckStatGT(Player1,11,CHR)
~ THEN REPLY #60609 /* ~Твоё спокойствие - это моя задача.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 51
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #60610 /* ~Если тебе что-то не нравится в моём поведении, ты всегда можешь уйти, дроу.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 50
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #60610 /* ~Если тебе что-то не нравится в моём поведении, ты всегда можешь уйти, дроу.~ */ DO ~SetGlobal("bd_baeloth_reputation_warning","GLOBAL",2)
~ GOTO 51
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.1
  SAY #60611 /* ~Речь, в которой изысканно завуалирован, к сожалению, справедливый подход. Ты очень умело подстроил свою точку зрения, чтобы удержать Затейника.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.2 48.4
  SAY #60612 /* ~Я прекрасно знаю об этом. И если ты не изменишь свои альтруистические стремления, как я советовал, то вскоре ты увидишь, как я ухожу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 48.3 48.5
  SAY #60613 /* ~Это беззаботное пренебрежение и раньше беспокоило меня, но теперь оно стало настолько явным, что даже Затейник не в силах вынести его. Поэтом, прощай.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END
