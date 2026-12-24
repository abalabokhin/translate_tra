// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBENCE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBENCE~

IF ~~ THEN BEGIN 0 // from:
  SAY #69761 /* ~Освободители осадили Бриджфорт. Обвиняемый возглавил атаку, оттеснив силы Каэлар.~ [BD69761] */
  IF ~~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
~ GOTO 2
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #69762 /* ~Освободители осадили Бриджфорт. Обвиняемый опустил разводной мост форта, подарив войскам Каэлар легкую победу.~ [BD69762] */
  IF ~~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
~ GOTO 2
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #69763 /* ~После этого он упал во время прохода по Боарескирскому Мосту. Символ Баала, Бога Убийств светился сквозь камни вокруг него.~ [BD69763] */
  IF ~~ THEN EXTERN ~BDCOMM90~ 0
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #70368 /* ~После чего, он упал во время пересечения Боарескирского Моста. Знак Баала, Владыки Убийств, появился на камнях вокруг него.~ [BD70368] */
  IF ~~ THEN EXTERN ~BDCOMM90~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70422 /* ~Он упал в обморок во время пересечения Боарескирского моста. Знак Баала, Властелина Смерти, проявил себя в камнях вокруг него.~ [BD70422] */
  IF ~~ THEN EXTERN ~BDCOMM90~ 0
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70423 /* ~Она упала в обморок во время пересечения Боарескирского моста. Знак Баала, Властелина Смерти, проявил себя в камнях вокруг неё.~ [BD70423] */
  IF ~~ THEN EXTERN ~BDCOMM90~ 0
END

IF ~  Global("bd_plot","global",590)
~ THEN BEGIN 6 // from:
  SAY #39373 /* ~Что ты натворил<PRO_HIMHER>, <CHARNAME>? ЧТО?~ [BD39373] */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #39374 /* ~Это было чудовище... оно напало на меня!~ */ DO ~SetGlobal("bd_plot","global",591)
~ GOTO 7
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #39374 /* ~Это было чудовище... оно напало на меня!~ */ DO ~SetGlobal("bd_plot","global",591)
~ GOTO 8
  IF ~~ THEN REPLY #39375 /* ~Я... я не знаю.~ */ DO ~SetGlobal("bd_plot","global",591)
~ GOTO 9
  IF ~~ THEN REPLY #39376 /* ~Это очевидно, лучше спроси: зачем я это сделал<PRO_HIMHER>.~ */ DO ~SetGlobal("bd_plot","global",591)
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #39377 /* ~Тут только одно чудовище... то, которое стоит на мосту Боарескир с безбашенной головой. То, которое всё в крови Ски Сильвершилд.~ [BD39377] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #41068 /* ~Здесь только один монстр — тот, что стоял на Мосту Боарескира, пока на камне вокруг него догорал череп. Тот, что был в крови Ски Сильвершилд.~ [BD41068] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 6.2 6.3
  SAY #39378 /* ~Ты убил<PRO_HIMHER> дочь Великого Герцога Врат Балдура. Да помогут тебе боги... ибо никто другой не в силах этого сделать.~ [BD39378] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut60b",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.0 8.0
  SAY #39379 /* ~Да помогут тебе боги, ибо никто другой не сможет этого сделать.~ [BD39379] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut60b",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #35905 /* ~Проклятье! И ты это допустил?~ [BD35905] */
  IF ~~ THEN REPLY #35906 /* ~Давай обсудим твое неодобрение в следующий раз. Мы должны выдвигаться к Мосту Боарескира.~ */ EXTERN ~BDCORWIN~ 17
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #35907 /* ~ДОПУСТИЛ это? О, простите, сэр, будь у меня дар прорицания, мы бы избежали этой ситуации. Но, увы, мне, как и всем простым смертным, приходится сталкиваться с проблемами в тот момент, когда они происходят, не раньше!~ */ EXTERN ~BDDYNAHJ~ 63
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #35907 /* ~ДОПУСТИЛ это? О, простите, сэр, будь у меня дар прорицания, мы бы избежали этой ситуации. Но, увы, мне, как и всем простым смертным, приходится сталкиваться с проблемами в тот момент, когда они происходят, не раньше!~ */ EXTERN ~BDCORWIN~ 19
  IF ~~ THEN REPLY #35909 /* ~Придержи язык, капрал, а не то потеряешь его... вместе со своей головой.~ */ EXTERN ~BDCORWIN~ 15
END

IF ~~ THEN BEGIN 12 // from:
  SAY #35911 /* ~Ты в этом уверена, капитан? Мы позволили этому, так называемому «спасителю», поступать, как ему вздумается. И вот результат — мы лишились переправы через Извилистую Реку.~ [BD35911] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 16
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56399 /* ~Ты уверена в этом, капитан? Мы позволили этому «герою» действовать на своё усмотрение, и в результате, как тебе известно, мы лишились возможности переправы через Извилистую Реку.~ [BD56399] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 16
END

IF ~~ THEN BEGIN 14 // from:
  SAY #35934 /* ~Да, капитан.~ [BD35934] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 20
END

IF ~  AreaCheck("bd1000")
!GlobalLT("bd_plot","global",170)
~ THEN BEGIN 15 // from:
  SAY #35936 /* ~Мы слышали взрыв. Что произошло?~ [BD35936] */
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #36701 /* ~Освободители обрушили мост.~ */ DO ~SetGlobal("bd_plot","global",175)
~ EXTERN ~BDCORWIJ~ 45
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #36701 /* ~Освободители обрушили мост.~ */ DO ~SetGlobal("bd_plot","global",175)
~ GOTO 16
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #43902 /* ~Что-то взорвалось, вот что произошло. Нам нужно пересечь Извилистую Реку по Мосту Боарескира.~ */ DO ~SetGlobal("bd_plot","global",175)
~ EXTERN ~BDCORWIJ~ 45
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #43902 /* ~Что-то взорвалось, вот что произошло. Нам нужно пересечь Извилистую Реку по Мосту Боарескира.~ */ DO ~SetGlobal("bd_plot","global",175)
~ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #35938 /* ~Что?~ [BD35938] */
  IF ~~ THEN REPLY #35939 /* ~Мы должны добраться до Бриджфорта. Если Каэлар разрушит еще и Мост Боарескира, мы вряд ли доберемся до Драконьего Копья.~ */ GOTO 18
  IF ~~ THEN REPLY #35940 /* ~Ты что, оглох, капрал?~ */ GOTO 17
  IF ~~ THEN REPLY #35941 /* ~Собираем лагерь. Мы отправляемся в Бриджфорт немедленно.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #35944 /* ~Если нам не пройти здесь, мы воспользуемся Мостом Боарескира.~ [BD35944] */
  IF ~~ THEN GOTO 18
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 41
END

IF ~~ THEN BEGIN 18 // from: 15.3 16.0 16.2 17.0
  SAY #36703 /* ~Нам потребуется немного времени, чтобы разбить лагерь и разведать пути для пехоты. Как подготовишься, встретимся в Бриджфорте. Я сделаю нужные пометки в твоей карте, если ты не знаешь куда идти.~ [BD36703] */
  IF ~~ THEN DO ~AddJournalEntry(66861,QUEST_DONE)
AddJournalEntry(66862,QUEST)
ActionOverride("bdbence",EscapeAreaObject("ff_camp"))
~ EXIT
END

IF ~  GlobalLT("BD_plot","global",201)
AreaCheck("bd7100")
~ THEN BEGIN 19 // from:
  SAY #42301 /* ~Говорят, что последователи Каэлар захватили Мост Боарескира и окружили Бриджфорт. Мы не пересечем Извилистую Реку, пока не разберемся с ними.~ [BD42301] */
  IF ~~ THEN DO ~SetGlobal("BD_plot","global",201)
SetGlobal("bd_sddskie","BD7100",1)
SetGlobal("bd_no_assist","locals",1)
SetGlobal("bd_no_combat","locals",1)
SetGlobal("bd_retreat","locals",1)
SaveLocation("LOCALS","bd_default_loc",[246.3478])
~ GOTO 20
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~SetGlobal("BD_plot","global",201)
SetGlobal("bd_sddskie","BD7100",1)
SetGlobal("bd_no_assist","locals",1)
SetGlobal("bd_no_combat","locals",1)
SetGlobal("bd_retreat","locals",1)
SaveLocation("LOCALS","bd_default_loc",[246.3478])
~ EXTERN ~BDCORWIJ~ 47
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #42303 /* ~С троллями мы справимся. Меня беспокоит крестовой поход. Нам нужно связаться с теми, кто находится в Бриджфорте... если таковые остались.~ [BD42303] */
  IF ~  Detect("corwin")
!InParty("corwin")
!Dead("corwin")
~ THEN REPLY #42304 /* ~Я разведаю северное направление. Возможно, найду способ добраться до защитников форта.~ */ EXTERN ~BDCORWIN~ 21
  IF ~  OR(3)
!Detect("corwin")
InParty("corwin")
Dead("corwin")
~ THEN REPLY #42304 /* ~Я разведаю северное направление. Возможно, найду способ добраться до защитников форта.~ */ GOTO 21
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #42305 /* ~Нужно получше рассмотреть лагерь освободителей и оценить обстановку.~ */ EXTERN ~BDCORWIJ~ 48
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #42305 /* ~Нужно получше рассмотреть лагерь освободителей и оценить обстановку.~ */ GOTO 21
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #42306 /* ~Мы должны наступать, а не разбивать лагерь.~ */ EXTERN ~BDCORWIJ~ 49
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #42306 /* ~Мы должны наступать, а не разбивать лагерь.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.1 20.3
  SAY #42308 /* ~Будь осторожнее. Одна из наших разведчиц наткнулась на пещеру троллей на северо-западе... Она едва вернулась живой.~ [BD42308] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #66661 /* ~Было бы неплохо захватить с собой некоторое количество огненных стрел у Белегарма, прежде чем уходить слишком далеко от лагеря.~ */
  IF ~~ THEN DO ~AddJournalEntry(59708,QUEST)
DialogueInterrupt(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.5
  SAY #42312 /* ~Вратам Балдура и так хватает мучеников. Я не собираюсь увеличить их количество, отправляя в бой измученных солдат.~ [BD42312] */
  IF ~~ THEN DO ~AddJournalEntry(59708,QUEST)
DialogueInterrupt(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #36745 /* ~Они не должны сражаться в одиночестве. Слушайте все! Хватайте оружие и выдвигаемся! БИТВА ЗА БРИДЖФОРТ НАЧАЛАСЬ!~ */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
EscapeArea()
~ EXIT
END

IF ~  Global("bd_plot","global",293)
~ THEN BEGIN 25 // from:
  SAY #42391 /* ~Отдаю должное тем, кто это заслужил. Ты сегодня был<PRO_HIMHER> на высоте, <CHARNAME>. Эта кровавая бойня могла быть еще более кровавой, если бы не ты.~ [BD42391] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",294)
~ EXTERN ~BDSKIE~ 33
END

IF ~~ THEN BEGIN 26 // from:
  SAY #65100 /* ~Я была бы признательна, если бы ты не поощрял неповиновение в наших рядах.~ [BD65100] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 27 // from:
  SAY #65101 /* ~Спасибо, капитан.~ [BD65101] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 28 // from:
  SAY #65102 /* ~Спасибо за это, <CHARNAME>. Возможно, теперь мне будет немного спокойнее.~ [BD65102] */
  IF ~~ THEN EXTERN ~BDSKIE~ 36
END

IF ~~ THEN BEGIN 29 // from:
  SAY #65104 /* ~...Нет. Я ничего не сказал, новобранец.~ [BD65104] */
  IF ~~ THEN GOTO 30
  IF ~  !Global("bd_bridgefort_saved","GLOBAL",1)
~ THEN GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 26.0 27.0 29.0
  SAY #65105 /* ~Мы хорошо поработали здесь, <CHARNAME>. Надеюсь, удача не оставит нас, когда мы достигнем Драконьего Копья.~ [BD65105] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 29.1
  SAY #65106 /* ~Я не доволен тем, как всё сложилось в Бриджфорте, <CHARNAME>. Но что сделано, то сделано. Нам нужно продолжить путь к Драконьему Копью.~ [BD65106] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 30.0 31.0
  SAY #65107 /* ~Веди через мост. Остальные из нас последуют за тобой.~ [BD65107] */
  IF ~~ THEN DO ~AddJournalEntry(65108,QUEST)
CreateCreature("bdffmerc",[1380.1925],NW)
OpenDoor("Bridge_Barrels")
ActionOverride("bdskie",EscapeAreaObject("Crusade_camp_exit"))
EscapeAreaObject("Crusade_camp_exit")
~ EXIT
END

IF ~  Global("bd_plot","global",310)
Global("bd_skie_plot","global",0)
IsValidForPartyDialogue("CORWIN")
AreaCheck("bd3000")
~ THEN BEGIN 33 // from:
  SAY #37575 /* ~Капитан Корвин! Слава богам!~ [BD37575] */
  IF ~~ THEN DO ~SetGlobal("bd_skie_plot","global",1)
~ EXTERN ~BDCORWIJ~ 145
END

IF ~~ THEN BEGIN 34 // from:
  SAY #37577 /* ~Ски Сильвершилд. Она ушла из лагеря.~ [BD37577] */
  IF ~~ THEN REPLY #37578 /* ~Ты знаешь, куда она пошла?~ */ GOTO 35
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37579 /* ~Ну, конечно ушла. Почему бы ей не уйти? Лагерь — единственное безопасное и надежное место в округе. Зачем она это сделала? Боги!~ */ EXTERN ~BDGLINTJ~ 90
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37579 /* ~Ну, конечно ушла. Почему бы ей не уйти? Лагерь — единственное безопасное и надежное место в округе. Зачем она это сделала? Боги!~ */ GOTO 35
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #37580 /* ~Небольшая потеря.~ */ EXTERN ~BDVOGHIJ~ 26
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #37580 /* ~Небольшая потеря.~ */ EXTERN ~BDCORWIJ~ 146
END

IF ~~ THEN BEGIN 35 // from: 34.0 34.2
  SAY #37582 /* ~В последний раз ее видели в направлении к замку Драконье Копье. Одну.~ [BD37582] */
  IF ~~ THEN REPLY #37583 /* ~Оставь это мне. Я найду и верну ее, прежде чем она попадет в лапы Каэлар.~ */ GOTO 37
  IF ~~ THEN REPLY #37584 /* ~И стража просто дала ей пройти?~ */ EXTERN ~BDCORWIJ~ 147
  IF ~~ THEN REPLY #37585 /* ~Она шагает прямо в пасть освободительного похода. И пусть. Теперь их очередь слушать ее бесконечную болтовню.~ */ EXTERN ~BDCORWIJ~ 148
END

IF ~~ THEN BEGIN 36 // from:
  SAY #37593 /* ~Это то, что мне сообщила стража. Верни ее невредимой, <CHARNAME>... Если освободители захватят дочь Энтара Сильвершилда, он оторвет нам всем головы.~ [BD37593] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.0
  SAY #37594 /* ~Верни ее невредимой, <CHARNAME>... Если освободители захватят дочь Энтара Сильвершилда, он оторвет нам всем головы.~ [BD37594] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #37602 /* ~Так стража сообщила. Верни ее обратно невредимой, <CHARNAME>. Пожалуйста.~ [BD37602] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~  Global("bd_plot","global",310)
Global("bd_skie_plot","global",0)
!IsValidForPartyDialogue("CORWIN")
AreaCheck("bd3000")
~ THEN BEGIN 39 // from:
  SAY #37610 /* ~<CHARNAME>, рад видеть тебя. Понимаю, у нас были разногласия, но мне нужна твоя помощь. Ски Сильвершилд ушла из лагеря.~ [BD37610] */
  IF ~~ THEN REPLY #37611 /* ~Ты знаешь, куда она пошла?~ */ DO ~SetGlobal("bd_skie_plot","global",1)
~ GOTO 41
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37612 /* ~Ну, конечно ушла. Почему бы ей не уйти? Лагерь — единственное безопасное и надежное место в округе. Зачем она это сделала? Боги!~ */ DO ~SetGlobal("bd_skie_plot","global",1)
~ EXTERN ~BDGLINTJ~ 91
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37612 /* ~Ну, конечно ушла. Почему бы ей не уйти? Лагерь — единственное безопасное и надежное место в округе. Зачем она это сделала? Боги!~ */ DO ~SetGlobal("bd_skie_plot","global",1)
~ GOTO 41
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #37613 /* ~Небольшая потеря.~ */ DO ~SetGlobal("bd_skie_plot","global",1)
~ EXTERN ~BDRASAAJ~ 38
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #37613 /* ~Небольшая потеря.~ */ DO ~SetGlobal("bd_skie_plot","global",1)
~ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.4
  SAY #37614 /* ~Может ты желаешь лично сообщить об этом герцогу Сильвершилду? Я вот совсем не хочу.~ [BD37614] */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 39.0 39.2 40.0
  SAY #37615 /* ~Стража периметра сообщила, что она ушла по направлению к замку Драконье Копье.~ [BD37615] */
  IF ~~ THEN REPLY #37616 /* ~Оставь это мне. Я найду и верну ее, прежде чем она попадет в лапы Каэлар.~ */ GOTO 43
  IF ~~ THEN REPLY #37617 /* ~И они дали ей просто пройти?~ */ GOTO 42
  IF ~~ THEN REPLY #37618 /* ~Она шагает прямо в пасть освободительного похода. И пусть. Теперь их очередь слушать ее бесконечную болтовню.~ */ GOTO 44
END

IF ~~ THEN BEGIN 42 // from: 41.1 44.0
  SAY #37622 /* ~По их данным, она одна из Кулака.~ [BD37622] */
  IF ~~ THEN REPLY #37623 /* ~Я верну ее. Она направилась в сторону Драконьего Копья, говоришь?~ */ GOTO 45
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #37624 /* ~Она знает о моем присутствии здесь. Если эта информация попадет в руки освободителей... Хорошо. Я верну эту безмозглую корову.~ */ EXTERN ~BDKHALIJ~ 35
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #37624 /* ~Она знает о моем присутствии здесь. Если эта информация попадет в руки освободителей... Хорошо. Я верну эту безмозглую корову.~ */ GOTO 46
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #37625 /* ~Верни ее невредимой, <CHARNAME>... Если освободители захватят Ски, ее отец оторвет нам всем головы.~ [BD37625] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 41.2
  SAY #37628 /* ~Они скорее всего убьют ее на месте.~ [BD37628] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 45 // from: 42.0
  SAY #37629 /* ~Так сообщила стража. Верни не невредимой, <CHARNAME> и постарайся не привлекать к себе внимания. Если слухи разлетятся об этом.... ну, я бы предпочел, чтобы лучше не разлетелись. А теперь иди уже.~ [BD37629] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 42.2
  SAY #37630 /* ~Постарайся не привлекать внимания. Если слухи разлетятся об этом.... ну, я бы предпочел, чтобы лучше не разлетелись. А теперь иди уже.~ [BD37630] */
  IF ~~ THEN DO ~AddJournalEntry(59783,QUEST)
EscapeAreaObject("crusaderbase")
~ EXIT
END

IF ~  Global("bd_plot","global",312)
AreaCheck("bd3000")
~ THEN BEGIN 47 // from:
  SAY #44130 /* ~<CHARNAME>. Какого черта ты здесь делаешь?~ [BD44130] */
  IF ~~ THEN REPLY #44131 /* ~Где вы хотите, чтобы я был, капрал Дункан?~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 48
  IF ~~ THEN REPLY #44132 /* ~Я не собирюсь тут задерживаться. Мне нужно пополнить некоторые запасы, прежде чем я отправлюсь на поиски пещер, которые, предположительно, находятся под Драконьем Копьём.~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 51
  IF ~~ THEN REPLY #44133 /* ~Кто, чёрт возьми, ты такой, чтобы обращаться ко мне таким образом?~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 52
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #44134 /* ~Я бы хотел, чтобы ты находился там, куда тебя отправили, чтобы находится, когда тебя отправили, - под Драконье Копье.~ [BD44134] */
  IF ~~ THEN REPLY #44135 /* ~Мне нужны кое-какие припасы, прежде чем отправиться в путешествие.~ */ GOTO 51
  IF ~~ THEN REPLY #44136 /* ~Точно, в пещерах... Забыл об этом. Я займусь ими прямо сейчас.~ */ GOTO 51
  IF ~~ THEN REPLY #44137 /* ~Я не подчиняюсь Де Ленси и остальным. Я не прыгаю и не бегаю по каждому их зову.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.2 52.2
  SAY #44138 /* ~Ты здесь, потому что герцоги думали, что от тебя будет помощь. Если тебя не интересует, ты можешь вернуться обратно во Врата.~ [BD44138] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #44139 /* ~*Герой*, как же...~ [BD44139] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 47.1 48.0 48.1 52.0
  SAY #44140 /* ~Что ж, поторопись. Чем скорее эта осада закончится, тем быстрее я вернусь во Врата Балдура и к своей семье. А это произойдёт не совсем скоро.~ [BD44140] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 47.2
  SAY #44141 /* ~Почему ты не в пещерах под Драконьем Копьем? Ты знаешь, куда командиры тебе сказали идти?~ [BD44141] */
  IF ~~ THEN REPLY #44142 /* ~Мне нужны кое-какие припасы, прежде чем отправиться в путешествие.~ */ GOTO 51
  IF ~~ THEN REPLY #44143 /* ~Куда они ПОПРОСИЛИ меня пойти, вы имеете в виду? Я планирую вскоре отправиться.~ */ GOTO 53
  IF ~~ THEN REPLY #44144 /* ~Я не подчиняюсь Недерлоку и остальным. Я не прыгаю и не бегаю по каждому их зову.~ */ GOTO 49
END

IF ~~ THEN BEGIN 53 // from: 52.1
  SAY #44145 /* ~Уж постарайся. Чем скорее эта осада закончится, тем быстрее я увижу снова свою семью. А это произойдёт не совсем скоро.~ [BD44145] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #70544 /* ~Ты не можешь указывать нам, как мы должны действовать, <CHARNAME>. Это мирные переговоры, ведущиеся по законам военного времени, и я советую тебе не усложнять ситуацию.~ */
  IF ~~ THEN EXTERN ~BDCAELAR~ 39
END

IF ~  Global("bd_plot","global",395)
AreaCheck("bd3000")
~ THEN BEGIN 55 // from:
  SAY #60308 /* ~Освободители атакуют! Пожар в северной части лагеря!~ [BD60308] */
  IF ~~ THEN REPLY #60309 /* ~И в чём нужна моя помощь?~ */ GOTO 56
  IF ~~ THEN REPLY #60310 /* ~Я принимаю предложения о моих дальнейших действиях, если такие есть.~ */ GOTO 56
  IF ~~ THEN REPLY #60311 /* ~Наконец-то. В Драконье Копьё! Дадим бой Сияющей Леди и покончим с этим.~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0 55.1 55.2
  SAY #60313 /* ~Иди на юг к костру. Там собирается командование. Андрус скажет тебе, что делать дальше.~ [BD60313] */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #60314 /* ~<CHARNAME>. Я знаю, мы не всегда ладили, но все же... удачи.~ [BD60314] */
  IF ~~ THEN REPLY #60315 /* ~И тебе, капрал Дункан.~ */ GOTO 59
  IF ~~ THEN REPLY #60316 /* ~Спасибо, но всё же обойдёмся без объятий.~ */ GOTO 58
  IF ~~ THEN REPLY #60317 /* ~Только глупцы и слабаки надеются на удачу. А я не считаю себя ни тем, ни другим.~ */ GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 57.1
  SAY #60318 /* ~И почему я вообще об этом беспокоюсь...? Ступай, найти Андрус, и если боги будут благосклонны, встретимся после этого.~ [BD60318] */
  IF ~~ THEN DO ~AddJournalEntry(66744,QUEST)
CreateCreature("bdwtr52",[1555.40],S)
ActionOverride("bdwtr52",SetGlobal("bd_prebattle","locals",2))
DisplayStringHead("bdwtr52",67368)
ActionOverride("bdwtr52",EscapeAreaObject("Crusaderbase"))
EscapeAreaObject("ncp_exit")
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 57.0 57.2
  SAY #60319 /* ~Найди Андрус как можно скорее. И будь осторожней.~ [BD60319] */
  IF ~~ THEN DO ~AddJournalEntry(66744,QUEST)
CreateCreature("bdwtr52",[1555.40],S)
ActionOverride("bdwtr52",SetGlobal("bd_prebattle","locals",2))
DisplayStringHead("bdwtr52",67368)
ActionOverride("bdwtr52",EscapeAreaObject("Crusaderbase"))
EscapeAreaObject("ncp_exit")
~ EXIT
END

IF ~  AreaCheck("bd4000")
Global("bd_plot","global",440)
~ THEN BEGIN 60 // from:
  SAY #44193 /* ~Отличная работа, герой. Я начинаю понимать, почему Великие Герцоги хотели, чтобы ты был тут.~ [BD44193] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #66599 /* ~Множество солдат отдали свои жизни, чтобы остановить тебя, Каэлар. Их самоотверженность - единственное, что имеет значение.~ [BD66599] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 51
END

IF ~~ THEN BEGIN 62 // from:
  SAY #38478 /* ~Да помогут нам боги, они открыли портал к Девяти Кругам Ада! Слушайте все: НЕМЕДЛЕННО уходим отсюда — нужно как можно скорее запереть дверь в подвал!~ [BD38478] */
  IF ~~ THEN EXTERN ~BDFFSOL1~ 0
END

IF ~~ THEN BEGIN 63 // from:
  SAY #38480 /* ~Оставьте их. У нас нет времени... нам нужно немедленно оцепить подвал! Дьяволы могут хлынуть из портала в любую минуту!~ [BD38480] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut45b",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #39367 /* ~И это всё что у тебя есть для меня? Ты можешь сделать что-нибудь получше! Да здравствует спасите<PRO_SONDAUGHTER> Врат Балдура!~ [BD39367] */
  IF ~~ THEN DO ~PlaySound("AMBDWWON")
~ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #65812 /* ~Признаюсь, у меня были сомнения насчёт тебя, <CHARNAME>, но ты проявил себя более чем достойным союзником. Для меня большая честь сражаться рядом с тобой.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #65813 /* ~Теперь, если ты меня извинишь, мне нужно проверить Ски. После победы над Каэлар, вероятно, будет какой-то праздник, и она может... чрезмерно развеселиться, если ты понимаешь, о чём я.~ */
  IF ~~ THEN DO ~SoundActivate("SS_Soldier",TRUE)
EscapeArea()
~ EXIT
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 116
END

IF ~  Global("bd_plot","global",591)
!ReputationLT(Player1,10)
~ THEN BEGIN 67 // from:
  SAY #44320 /* ~Ты знаешь, что мне нужно сделать, <CHARNAME>.~ [BD44320] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",592)
~ GOTO 68
END

IF ~  Global("bd_plot","global",591)
ReputationLT(Player1,10)
~ THEN BEGIN 68 // from: 67.0
  SAY #44321 /* ~Именем Совета Четверых, ты арестован<PRO_HIMHER> за убийство Ски Сильвершилд. Тебя доставят во Врата Балдура, где будут судить за преступление.~ [BD44321] */
  IF ~~ THEN REPLY #44322 /* ~У нас с тобой были свои разногласия, капрал Дункан, но ты же не можешь верить, что я совершил это - или можешь?~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 70
  IF ~~ THEN REPLY #44323 /* ~Всё не так, как кажется. Я не знаю, что происходит, но я этого не делал. Я не мог этого сделать.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 71
  IF ~~ THEN REPLY #44324 /* ~Я убил сотни - тысячи! - от имени герцога. Раньше у них с этим никогда не было проблем.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.2
  SAY #44325 /* ~Ты никогда раньше не убивал одного из их детей!~ [BD44325] */
  IF ~~ THEN REPLY #44326 /* ~Я не убивал Ски - Я НЕ СМОГ бы...~ */ GOTO 71
  IF ~~ THEN REPLY #44327 /* ~И не начал бы убивать сейчас! Остановись на мгновение и подумай, Дункан - какая у меня могла быть причина для совершения такого преступления?~ */ GOTO 70
  IF ~~ THEN REPLY #44328 /* ~И так подверждается лицемерие Совета.~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 68.0 69.1
  SAY #61429 /* ~И ты хочешь, чтобы я поверил в это, <CHARNAME>? Невинная девочка лежит мёртвой у твоих ног, а твои руки в крови. Я сделаю то, что должен.~ [BD61429] */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59855,INFO)
AddJournalEntry(59856,QUEST_DONE)
StartCutSceneEx("bdcut61",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 203
END

IF ~~ THEN BEGIN 71 // from: 68.1 69.0
  SAY #44329 /* ~Хотел бы я поверить в это.~ [BD44329] */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59855,INFO)
AddJournalEntry(59856,QUEST_DONE)
StartCutSceneEx("bdcut61",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 203
END

IF ~~ THEN BEGIN 72 // from: 69.2
  SAY #44331 /* ~Великие Герцоги делают всё возможное, чтобы улучшить жизнь своего народа, но они всё же люди. Нет никакого лицемерия в желании возмездия за смерть своего ребёнка.~ [BD44331] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #44332 /* ~Пойдём, <CHARNAME>.~ [BD44332] */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59855,INFO)
AddJournalEntry(59856,QUEST_DONE)
StartCutSceneEx("bdcut61",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 203
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
GlobalLT("bd_plot","global",605)
~ THEN BEGIN 74 // from:
  SAY #39476 /* ~Вот и всё, «спасите<PRO_SONDAUGHTER>». Твое путешествие закончилось или, во всяком случае, уже близко к этому. Конечно, будет ещё судебный процесс, но Сильвершилд не успокоится, пока ты не издашь свой последний вздох.~ [BD39476] */
  IF ~~ THEN REPLY #39477 /* ~Не верь, что это сделал<PRO_HIMHER> я, Дункан. Я НЕ убивал<PRO_HIMHER> Ски.~ */ DO ~SetGlobal("bd_plot","global",605)
~ GOTO 75
  IF ~~ THEN REPLY #39478 /* ~Ты думаешь это конец? Ну, возможно, ты прав. Было бы облегчением, если это так.~ */ DO ~SetGlobal("bd_plot","global",605)
~ GOTO 82
  IF ~~ THEN REPLY #39479 /* ~Тогда ему еще придется подождать.~ */ DO ~SetGlobal("bd_plot","global",605)
~ GOTO 78
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #39480 /* ~Скажешь это судье, <CHARNAME>. Я был там. Я ВИДЕЛ тебя в ее крови.~ [BD39480] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 77.0
  SAY #39484 /* ~Священники пытаются оживить Ски с того момента, как мы нашли ее тело, но душа уже покинула ее, пораженная какой-то скверной магией. Вонь Баала до сих пор смердит повсюду. ТВОЯ вонь.~ [BD39484] */
  IF ~  OR(2)
Alignment(Player1,MASK_LCNEUTRAL)
Alignment(Player1,MASK_GOOD)
~ THEN REPLY #39485 /* ~Я сожалею о ее потере больше, чем ты можешь себе представить.~ */ GOTO 79
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN REPLY #39485 /* ~Я сожалею о ее потере больше, чем ты можешь себе представить.~ */ GOTO 83
  IF ~  OR(2)
Alignment(Player1,MASK_LCNEUTRAL)
Alignment(Player1,MASK_GOOD)
~ THEN REPLY #39486 /* ~Ты оказываешь мне медвежью услугу, Дункан. После всех моих жертв ради этого города, как ты можешь верить, что я совершил<PRO_HIMHER> такое злодеяние?~ */ GOTO 79
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN REPLY #39486 /* ~Ты оказываешь мне медвежью услугу, Дункан. После всех моих жертв ради этого города, как ты можешь верить, что я совершил<PRO_HIMHER> такое злодеяние?~ */ GOTO 81
  IF ~~ THEN REPLY #39487 /* ~Верь во что хочешь, псина. Твое мнение ничего не значит.~ */ GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 75.0 82.0
  SAY #65495 /* ~Я не любил Ски Сильвершилд, и я не настолько глуп, чтобы думать, что она любила меня. Но она мне нравилась. Она заслуживала лучшего, чем то, что она получила от тебя.~ [BD65495] */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 78 // from: 74.2 76.4
  SAY #65496 /* ~Такая бравада, возможно, хорошо служила герою Врат Балдура, <CHARNAME>. Но мы оба знаем, что ты не герой. Это теперь тебе ничего не даст.~ [BD65496] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 79 // from: 76.0 76.2
  SAY #65497 /* ~Ты обманул меня, <CHARNAME>. Я признаю это сейчас, хотя мне это больно. Как и многим здесь, во Вратах Балдура, мне казалось, что ты действительно был героем - в мыслях, словах и делах.~ [BD65497] */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #65498 /* ~Мне надо было это понять. В этом мире не бывает героев. Ты преподал мне ценный урок, который я не скоро забуду.~ [BD65498] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 81 // from: 76.3
  SAY #65499 /* ~Тебе следует винить только себя, злодей. Я внимательно следил за тобой те недели, когда мы путешествовали вместе. Я видел, что тобой правит тьма и сеет семена страха и отчаяния в окружающих тебя людях. Теперь ты пожнёшь урожай своего беззакония.~ [BD65499] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 82 // from: 74.1
  SAY #65500 /* ~Ты не получишь от меня помощи, <CHARNAME>. Не после того, что ты сделал.~ [BD65500] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 83 // from: 76.1
  SAY #65501 /* ~После того, что ты сделал, ты ждёшь, что я в это поверю? Ты, должно быть, считаешь меня дураком.~ [BD65501] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 78.0 80.0 81.0 83.0
  SAY #39488 /* ~Я много думал, что тебе сказать, но все те слова, которые вертелись у меня на языке, все возвышенные речи, которые я репетировал каждую секунду с тех пор, как мы покинули Драконье Копьё — их нет. Осталось только это: мне будет приятно смотреть, как ты умираешь. И не одному мне.~ [BD39488] */
  IF ~~ THEN DO ~AddJournalEntry(59857,INFO)
ActionOverride("bdfistcc",EscapeAreaMove("bd0104",830,660,SE))
ActionOverride("bdfistce",EscapeAreaMove("bd0104",735,745,SE))
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("bd6000")
Global("bd_no_corwin","bd6000",0)
GlobalLT("bd_plot","global",650)
~ THEN BEGIN 85 // from:
  SAY #65151 /* ~Неверный ход, <CHARNAME>.~ [BD65151] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",650)
~ EXTERN ~BDSCHAE2~ 39
END

IF ~~ THEN BEGIN 86 // from:
  SAY #65156 /* ~Невиновен, ха! Мы были ТАМ, <CHARNAME>. Тебе нас не обмануть.~ [BD65156] */
  IF ~~ THEN EXTERN ~BDSCHAE2~ 46
END

IF ~~ THEN BEGIN 87 // from:
  SAY #65157 /* ~Ты заслужил свою судьбу. Мы были глупцами, чтобы привели с собой дитя Баала. Ски Сильвершилд заплатила за это своей жизнью. И ты за это поплатишься.~ [BD65157] */
  IF ~~ THEN EXTERN ~BDSCHAE2~ 46
END

IF ~~ THEN BEGIN 88 // from:
  SAY #65164 /* ~Капитан, что ты делаешь...?~ [BD65164] */
  IF ~~ THEN EXTERN ~BDSCHAE2~ 57
END

IF ~~ THEN BEGIN 89 // from:
  SAY #65166 /* ~Нет! Держите их... не пропускайте их в конец туннеля!~ [BD65166] */
  IF ~~ THEN DO ~ChangeSpecifics("bdschae2",ALLIES)
ChangeEnemyAlly("bdschae2",GOODBUTBLUE)
~ EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #65167 /* ~Ты слышал капитана. Взять их!~ [BD65167] */
  IF ~~ THEN DO ~ActionOverride("bdschae2",Enemy())
ChangeSpecifics("bdschae2",CRUSADERS)
~ EXIT
END

IF ~~ THEN BEGIN 91 // from:
  SAY #39675 /* ~Нет... нет! Этого не достаточно. Она должна умереть! Умри во имя Ски Сильвершилд! Убить ее!~ [BD39675] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd1725_ot","bd6000",1)
~ EXTERN ~BDSCHAE2~ 61
END

IF ~~ THEN BEGIN 92 // from:
  SAY #37554 /* ~Нет-нет! Этого не достаточно. Он должен умереть! Умри во имя Ски Сильвершилд! Убейте его!~ [BD37554] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd1725_ot","bd6000",1)
~ EXTERN ~BDSCHAE2~ 61
END

IF ~  AreaCheck("bd6000")
Global("bd_no_corwin","bd6000",1)
GlobalLT("bd_plot","global",650)
~ THEN BEGIN 93 // from:
  SAY #39681 /* ~Всё кончено, <CHARNAME>. Отойди от края водопада. За ним ты не найдешь ничего кроме смерти.~ [BD39681] */
  IF ~~ THEN REPLY #39682 /* ~Ты должен отпустить меня, Дункан. Теперь, я знаю, кто убил Ски. Мне нужно найти его.~ */ DO ~SetGlobal("bd_plot","global",650)
~ GOTO 98
  IF ~~ THEN REPLY #39683 /* ~Ски Сильвершилд мертва, ничего уже не поделать. Тебе не терпится присоединиться к ней?~ */ DO ~SetGlobal("bd_plot","global",650)
~ GOTO 98
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #39684 /* ~Это хуже, чем то, что ждет меня здесь?~ */ DO ~SetGlobal("bd_plot","global",650)
~ GOTO 94
  IF ~  !Gender(Player1,FEMALE)
~ THEN REPLY #39684 /* ~Это хуже, чем то, что ждет меня здесь?~ */ DO ~SetGlobal("bd_plot","global",650)
~ GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 93.2
  SAY #39685 /* ~Нет. Но здесь ты умрешь от МОЕЙ руки. Уничтожить ее! Во имя Великого Герцога Сильвершилда и Пламенного Кулака!~ [BD39685] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 93.3
  SAY #70460 /* ~Нет. Но с другой стороны, ты умрешь в МОИХ руках. Прирежь его! Именем Великого Герцога Сильвершилда и Пламенного кулака!~ [BD70460] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 98.0
  SAY #39687 /* ~Как тебе угодно, но ты всё равно умрешь. Взять ее! Смерть врагам Врат Балдура!~ [BD39687] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 97 // from: 98.1
  SAY #70461 /* ~Как пожелаешь - будешь умирать долго. Взять его! Смерть врагам Врат Балдура!~ [BD70461] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 98 // from: 93.0 93.1
  SAY #39689 /* ~Теперь речь идет не только о девочке. Пол города хочет четвертовать тебя, другая половина готова к бунту во имя тебя. Врата Балдура пережили Саревока, железный кризис и крестовый поход Каэлар... Я не дам им сгинуть по твоей вине.~ [BD39689] */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #39690 /* ~Я готов<PRO_HIMHER> умереть за этот город... И смерть в самом деле столько раз проходила рядом, что не могу сосчитать, но я не умру за преступление, которого не совершал<PRO_HIMHER>.~ */ GOTO 96
  IF ~  !Gender(Player1,FEMALE)
~ THEN REPLY #39690 /* ~Я готов<PRO_HIMHER> умереть за этот город... И смерть в самом деле столько раз проходила рядом, что не могу сосчитать, но я не умру за преступление, которого не совершал<PRO_HIMHER>.~ */ GOTO 97
  IF ~~ THEN REPLY #39691 /* ~Город важнее любого из нас. Он переживет это. Как и я.~ */ GOTO 99
  IF ~  !Gender(Player1,FEMALE)
~ THEN REPLY #39692 /* ~В любом случае, ты не доживешь до того момента, чтобы увидеть, что произойдет, дубина.~ */ GOTO 100
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #39692 /* ~В любом случае, ты не доживешь до того момента, чтобы увидеть, что произойдет, дубина.~ */ GOTO 101
END

IF ~~ THEN BEGIN 99 // from: 98.2
  SAY #39693 /* ~Ты отчасти прав<PRO_HIMHER>.~ [BD39693] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 100 // from: 98.3
  SAY #39696 /* ~Мы скоро это узнаем. Уничтожить его! Пусть почувствует гнев Пламенного Кулака!~ [BD39696] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 101 // from: 98.4
  SAY #70443 /* ~Мы увидим это достаточно скоро! Прирежь её! Пусть познает гнев Пламенного Кулака!~ [BD70443] */
  IF ~~ THEN DO ~AddJournalEntry(59863,QUEST)
~ EXIT
END

IF ~  Global("bd_plot","global",480)
AreaCheck("bd4300")
~ THEN BEGIN 102 // from:
  SAY #38471 /* ~Скоро всё кончится, <CHARNAME>. Каэлар отступила в этот подвал. Оттуда нет выхода. Однако, наши маги почувствовали странную магическую ауру за дверью — мы должны быть осторожны. Ты готов<PRO_HIMHER> к последней битве?~ [BD38471] */
  IF ~  See("bdandrus")
!Dead("bdandrus")
~ THEN REPLY #65606 /* ~Что за магическая аура?~ */ DO ~SetGlobal("bd_plot","global",485)
~ EXTERN ~BDANDRUS~ 0
  IF ~  OR(2)
!See("bdandrus")
Dead("bdandrus")
See("bdffmage")
!Dead("bdffmage")
~ THEN REPLY #65606 /* ~Что за магическая аура?~ */ DO ~SetGlobal("bd_plot","global",485)
~ EXTERN ~BDFFMAGE~ 0
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65607 /* ~Я буду тем, кто поведёт в битву, капрал. За мной. Мы идём внутрь.~ */ DO ~SetGlobal("bd_plot","global",485)
~ EXTERN ~BDCORWIJ~ 180
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65607 /* ~Я буду тем, кто поведёт в битву, капрал. За мной. Мы идём внутрь.~ */ DO ~SetGlobal("bd_plot","global",485)
~ GOTO 103
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65608 /* ~Было бы лучше, если бы ты взял на себя инициативу в этом. Иди внутрь, Дункан, я последую за тобой.~ */ DO ~SetGlobal("bd_plot","global",485)
~ EXTERN ~BDCORWIJ~ 180
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65608 /* ~Было бы лучше, если бы ты взял на себя инициативу в этом. Иди внутрь, Дункан, я последую за тобой.~ */ DO ~SetGlobal("bd_plot","global",485)
~ GOTO 103
  IF ~~ THEN REPLY #65609 /* ~Мне нужно время на подготовку. Я вернусь, когда буду готов.~ */ DO ~SetGlobal("bd_plot","global",485)
~ GOTO 104
END

IF ~~ THEN BEGIN 103 // from: 102.3 102.5 105.1 105.3
  SAY #65610 /* ~Хорошо сказано. Открыть дверь, солдаты! Освободительный поход Сияющей Леди сейчас закончится!~ [BD65610] */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride("bdcutid2",DestroySelf())
CreateCreature("bdcutid2",[1.1],S)
StartCutSceneEx("bdcut45",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 104 // from: 102.6 105.4
  SAY #65611 /* ~Поспеши, <CHARNAME>. Чем больше у неё будет времени на подготовку к нашей встрече, тем сложнее будет битва.~ [BD65611] */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mdd1290_journal","locals",0)
~ THEN DO ~SetGlobal("bd_mdd1290_journal","locals",1)
AddJournalEntry(65620,QUEST)
~ EXIT
END

IF ~  Global("bd_plot","global",485)
Global("bd_bence_attacked","locals",0)
~ THEN BEGIN 105 // from:
  SAY #65614 /* ~Что скажешь, <CHARNAME>? Ты готов к последней битве?~ [BD65614] */
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65615 /* ~Я буду тем, кто поведёт в битву, капрал. За мной. Мы идём внутрь.~ */ EXTERN ~BDCORWIJ~ 180
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65615 /* ~Я буду тем, кто поведёт в битву, капрал. За мной. Мы идём внутрь.~ */ GOTO 103
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65616 /* ~Готов? Нет. Но это всё равно должно произойти.~ */ EXTERN ~BDCORWIJ~ 180
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65616 /* ~Готов? Нет. Но это всё равно должно произойти.~ */ GOTO 103
  IF ~~ THEN REPLY #65617 /* ~Мне нужно ещё время на подготовку. Я вернусь, когда буду готов.~ */ GOTO 104
END

IF ~  Global("bd_plot","global",485)
Global("bd_bence_attacked","locals",1)
~ THEN BEGIN 106 // from:
  SAY #65618 /* ~Ты хочешь войти? Как скажешь. Солдаты! Следуйте за героем! Настало время встретиться с Каэлар.~ [BD65618] */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride("bdcutid2",DestroySelf())
CreateCreature("bdcutid2",[1.1],S)
StartCutSceneEx("bdcut45",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 107 // from:
  SAY #69927 /* ~Это капрал Дункан, Первый. Почему вы не проводите тренировок с остальной частью вашего отряда?~ */
  IF ~~ THEN EXTERN ~BDSKIE~ 85
END

IF ~~ THEN BEGIN 108 // from:
  SAY #70052 /* ~Благодарю тебя, <CHARNAME>. Ну же, Голдбакер. Вернёмся к тренировкам.~ */
  IF ~~ THEN DO ~ActionOverride("bdskie",EscapeAreaObject("ff_camp"))
EscapeAreaObject("ff_camp")
~ EXIT
END

IF ~~ THEN BEGIN 109 // from:
  SAY #69929 /* ~Я занимаюсь этим, <CHARNAME>. Занимайся своими делами, и не мешайся.~ */
  IF ~~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0
  SAY #69930 /* ~Ски, послушай меня, пожалуйста. Я знаю, что ты не любишь тренировок, но они важны! Когда все становится плохо, навыки, которые ты могла бы изучить сейчас, возможно спасут твою жизнь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sddskie","BD7100",6)
ActionOverride("bdskie",DialogueInterrupt(FALSE))
DialogueInterrupt(FALSE)
~ EXIT
END
