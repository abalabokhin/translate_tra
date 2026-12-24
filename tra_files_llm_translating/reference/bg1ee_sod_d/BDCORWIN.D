// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCORWIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCORWIN~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67442 /* ~За Врата Балдура! Завалим дьявола!~ */
  IF ~~ THEN DO ~SetGlobal("bd_corwin_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 1 // from:
  SAY #50477 /* ~Ты уверен, что не хочешь, чтобы я была с тобой, <CHARNAME>? Великие Герцоги приказали мне находиться рядом.~ [BD50477] */
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("corwin")
~ THEN REPLY #50478 /* ~Я ценю это, Корвин. Но ты мне больше пригодишься в лагере. Позаботься о делах там, я разберусь с ними здесь.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~  NextTriggerObject("ff_camp")
IsOverMe("corwin")
~ THEN REPLY #50479 /* ~Я ценю это, Корвин. Но ты мне больше пригодишься здесь. Поддерживай порядок в лагере. Надеюсь, я скоро вернусь.~ */ GOTO 2
  IF ~~ THEN REPLY #50480 /* ~Я далек от того, чтобы отвергать мудрость Великих Герцогов. С возвращением в группу.~ */ GOTO 4
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #50481 /* ~Ты слишком отвлекаешь внимание. Когда я рядом с тобой, я не смотрю ни на что другое - не отчётливо, во всяком случае. На данный момент, лучше тебе остаться здесь.~ */ GOTO 3
  IF ~  !Global("bd_corwin_romanceactive","global",1)
!Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #50482 /* ~Я уверен, что они желали добра. Но я считаю, что мне будет лучше без тебя, по крайней мере, в данный момент. Жди меня здесь.~ */ GOTO 3
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("corwin")
~ THEN REPLY #50483 /* ~Проклятые Великие Герцоги. Они приказывают тебе, а не мне. Жди моего возвращения в лагерь.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~  NextTriggerObject("ff_camp")
IsOverMe("corwin")
~ THEN REPLY #50484 /* ~А я говорю тебе остаться здесь. Ты понимаешь?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.5
  SAY #50485 /* ~Ты делаешь ошибку, но тебе с этим жить. Береги себя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3 1.4 1.6
  SAY #50486 /* ~Как пожелаешь. Позаботься о себе.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #50487 /* ~Спасибо. Да. Такое чувство, что я почти хотела уйти.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalLT("bd_plot","global",101)
AreaCheck("bd1000")
~ THEN BEGIN 5 // from:
  SAY #42080 /* ~Лагерь разбит, стража расставлена. У нас был тяжелый марш-бросок на большое расстояние, но впереди еще много испытаний. Всем бы не помешал отдых, включая тебя. Возможно, сегодняшней ночью нам предоставлена последняя возможность хорошо выспаться. Как только мы пересечем мост, то окажемся на территории освободителей.~ [BD42080] */
  IF ~~ THEN REPLY #42082 /* ~Отдыхай, если хочешь, а я направляюсь дальше по дороге. Нам не нужны никакие сюрпризы до переправы через Извилистую Реку.~ */ DO ~SetGlobal("bd_plot","global",101)
~ GOTO 6
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42083 /* ~Хорошо выспаться? Незначительная награда за долгое путешествие.~ */ DO ~SetGlobal("bd_plot","global",101)
~ EXTERN ~BDSAFANJ~ 35
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42083 /* ~Хорошо выспаться? Незначительная награда за долгое путешествие.~ */ DO ~SetGlobal("bd_plot","global",101)
~ GOTO 11
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42084 /* ~Пламенный Кулак может выдержать больше. Мы должны продолжать двигаться, пока не доберемся до замка Драконьего Копья.~ */ DO ~SetGlobal("bd_plot","global",101)
~ EXTERN ~BDMINSCJ~ 36
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42084 /* ~Пламенный Кулак может выдержать больше. Мы должны продолжать двигаться, пока не доберемся до замка Драконьего Копья.~ */ DO ~SetGlobal("bd_plot","global",101)
~ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #42086 /* ~Не возражаешь, если я присоединюсь к тебе? Мне легче в городе, чем в лесу, но, возможно, я смогу помочь, и, может быть, обучиться кое-чему. Бенс позаботится о лагере.~ */
  IF ~~ THEN REPLY #42087 /* ~Да, добро пожаловать. Я найду применение кое-каким твоим навыкам.~ */ DO ~AddJournalEntry(59658,INFO)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42088 /* ~Полагаю, местечко для тебя найдется. Надеюсь, ты будешь держать себя в руках.~ */ DO ~AddJournalEntry(59659,INFO)
~ EXTERN ~BDVICONJ~ 5
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42088 /* ~Полагаю, местечко для тебя найдется. Надеюсь, ты будешь держать себя в руках.~ */ DO ~AddJournalEntry(59659,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #56825 /* ~Это просьба, или приказ?~ */ GOTO 7
  IF ~~ THEN REPLY #42089 /* ~Мне нужно двигаться быстро и тихо. Тебе тоже.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.3
  SAY #56826 /* ~Если мы потеряем тебя, то пропадёт наш единственный шанс захватить Драконье Копьё. Если с тобой что-нибудь случиться, я должна быть рядом, чтобы принять удар на себя.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.4 7.0 12.3
  SAY #56827 /* ~Герцоги хотят, чтобы их герой был в безопасности, а я хочу, чтобы герцоги были счастливы. Если ты покинешь этот лагерь, то можешь расчитывать, что я буду сопровождать тебя.~ */
  IF ~~ THEN REPLY #56828 /* ~Тогда прошу, присоединяйтесь ко мне, капитан.~ */ DO ~AddJournalEntry(59658,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #56829 /* ~Следуй за мной, если тебе хочется, но если ты подведёшь меня, то тебе придется уйти.~ */ DO ~AddJournalEntry(59659,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #56830 /* ~Потеря нас обоих нанесёт большой удар по успеху нашего похода. Будет мудро, если ты останешься здесь.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #56831 /* ~Хорошо. Если это твое решение, я уважаю его. Но ты совершаешь ошибку, которая может дорого стоить нам обоим.~ */
  IF ~~ THEN DO ~AddJournalEntry(59660,INFO)
AddJournalEntry(59657,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.4
  SAY #42092 /* ~Моим солдатам нужен отдых. Если тебе действительно не хочется спать, то в лагере полно работы. За его пределами тоже.~ [BD42092] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 5.2
  SAY #42094 /* ~Ты хочешь повернуть назад?~ */
  IF ~~ THEN REPLY #60734 /* ~Совет Четверых попросил меня присоединиться к этой операции. Я не отвернусь от Врат Балдура в трудный час.~ */ GOTO 12
  IF ~~ THEN REPLY #42095 /* ~Каэлар чуть не убила меня и мою подругу Имоен. Это не останется безнаказанным.~ */ GOTO 12
  IF ~~ THEN REPLY #42096 /* ~Если я поверну назад, то Каэлар ударит мне в спину. Я встречусь с ней лицом к лицу.~ */ GOTO 12
  IF ~~ THEN REPLY #42097 /* ~Это невозможно с того момента, как Каэлар сделала из меня мишень.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0 11.1 11.2 11.3
  SAY #42098 /* ~Я хочу разведать дорогу впереди, чтобы избежать сюрпризов. Присоединишься ко мне? Что-то мне подсказывает, что ты опытнее меня в условиях дикой природы.~ */
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42099 /* ~Это интересно. Время, проведенное в твоей компании, всегда приносит плоды.~ */ DO ~AddJournalEntry(59658,INFO)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42099 /* ~Это интересно. Время, проведенное в твоей компании, всегда приносит плоды.~ */ DO ~AddJournalEntry(59658,INFO)
~ EXTERN ~BDVICONJ~ 5
  IF ~~ THEN REPLY #42100 /* ~Я собиралась предложить то же самое. И кому-то ведь нужно беречь тебя от неприятностей.~ */ DO ~AddJournalEntry(59659,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #42101 /* ~Я подумаю, но пока не спешу покидать лагерь.~ */ GOTO 8
END

IF ~~ THEN BEGIN 13 // from: 6.0 6.2 8.0 8.1 12.0 12.2
  SAY #42104 /* ~Вот и славно.~ */
  IF ~~ THEN DO ~AddJournalEntry(59657,QUEST)
JoinParty()
~ EXIT
END

IF ~  AreaCheck("bd1000")
!GlobalLT("bd_plot","global",170)
GlobalLT("bd_plot","global",175)
~ THEN BEGIN 14 // from:
  SAY #35900 /* ~Ты в порядке, <CHARNAME>? Мне послышался гром с перекрестка — я собралась посылать войска на твои поиски.~ [BD35900] */
  IF ~~ THEN REPLY #35901 /* ~Люди Каэлар разрушили мост и теперь по нему не пройти. Если мы хотим пересечь Извилистую Реку, то нам придется идти в обход через Мост Боарескира.~ */ DO ~SetGlobal("bd_plot","global",175)
~ EXTERN ~BDBENCE~ 11
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #35903 /* ~Каэлар и я обменялись парой слов, но это ничего не дало.~ */ DO ~SetGlobal("bd_plot","global",175)
~ EXTERN ~BDGLINTJ~ 2
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #35903 /* ~Каэлар и я обменялись парой слов, но это ничего не дало.~ */ DO ~SetGlobal("bd_plot","global",175)
~ GOTO 18
  IF ~~ THEN REPLY #35904 /* ~Один из последователей Каэлар был... весьма нетерпелив. Мост пал очередной жертвой освободительного похода.~ */ DO ~SetGlobal("bd_plot","global",175)
~ EXTERN ~BDBENCE~ 11
END

IF ~~ THEN BEGIN 15 // from:
  SAY #35910 /* ~Да пусть это и ложь, Бенс. Они не враги.~ [BD35910] */
  IF ~  Gender(Player1,MALE)
~ THEN EXTERN ~BDBENCE~ 12
  IF ~  Gender(Player1,FEMALE)
~ THEN EXTERN ~BDBENCE~ 13
END

IF ~~ THEN BEGIN 16 // from:
  SAY #35913 /* ~Следи за тоном, КАПРАЛ Дункан. Мы можем обсудить это позже лично.~ [BD35913] */
  IF ~~ THEN REPLY #35914 /* ~Что сделано, то сделано. Мы должны собирать лагерь и отправляться к Мосту Боарескира так быстро, как сможем.~ */ GOTO 17
  IF ~~ THEN REPLY #35915 /* ~Послушай капитана, КАПРАЛ.~ */ GOTO 19
  IF ~~ THEN REPLY #35916 /* ~Хватит болтовни. Бриджфорт ждет.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.2 18.0
  SAY #35917 /* ~Согласна. Расскажи это всем, Дункан. Нанеси новый маршрут на их карты. Мы выдвинемся сразу, как только наш друг подготовится.~ [BD35917] */
  IF ~~ THEN DO ~AddJournalEntry(66861,QUEST_DONE)
AddJournalEntry(66862,QUEST)
ActionOverride("bdbence",EscapeAreaObject("ff_camp"))
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 14.2
  SAY #35923 /* ~Ты говорил с Аргент?! Она там была? Почему... что она сказала? ~ [BD35923] */
  IF ~~ THEN REPLY #35924 /* ~Это не имеет значения. Нам следует как можно скорее добраться до Бриджфорта.~ */ GOTO 17
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN REPLY #35925 /* ~Вообще-то я плохо помню. Что-то нравоучительное.~ */ EXTERN ~BDBAELOJ~ 6
  IF ~  !IsValidForPartyDialogue("baeloth")
~ THEN REPLY #35925 /* ~Вообще-то я плохо помню. Что-то нравоучительное.~ */ GOTO 19
  IF ~~ THEN REPLY #35926 /* ~Она сказала, что наши пути снова пересекутся, когда я достигну Драконьего Копья.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 16.1 18.2 18.3
  SAY #35933 /* ~Мы должны добраться до Бриджфорта. Капрал, оповести войска, пусть собирают лагерь. Убедись, что новый маршрут нанесен на наши карты. Мы выдвинемся сразу, как наш друг будет готов.~ [BD35933] */
  IF ~~ THEN EXTERN ~BDBENCE~ 14
END

IF ~~ THEN BEGIN 20 // from:
  SAY #35935 /* ~Отправляемся к Мосту Боарескира, как только будем готовы. Если у тебя остались здесь дела — самое время их завершить — сомневаюсь, что в ближайшее время мы снова окажемся здесь.~ [BD35935] */
  IF ~~ THEN DO ~AddJournalEntry(66861,QUEST_DONE)
AddJournalEntry(66862,QUEST)
ActionOverride("bdbence",EscapeAreaObject("ff_camp"))
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #42307 /* ~Если не получится, то просто убей столько освободителей, сколько сможешь и позаботься о том, чтобы выжить. Ты нам еще пригодишься.~ [BD42307] */
  IF ~~ THEN EXTERN ~BDBENCE~ 21
END

IF ~~ THEN BEGIN 22 // from:
  SAY #36750 /* ~ГОТОВЬТЕСЬ К БОЮ! Битва за Бриджфорт идет полным ходом и Пламенный Кулак примет в ней участие!~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #36751 /* ~Вперед! Вперед, ВПЕРЕД!~ */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
~ EXIT
END

IF ~  GlobalLT("bd_fists_attack","global",2)
NextTriggerObject("ff_camp")
IsOverMe("corwin")
AreaCheck("bd7100")
~ THEN BEGIN 24 // from:
  SAY #42809 /* ~Есть вести о крестовом походе, <CHARNAME>?~ */
  IF ~  Global("bd_bf_attack","global",1)
~ THEN REPLY #42810 /* ~Я говорил<PRO_HIMHER> с Кхалидом, и бойцы Бриджфорта готовы к нападению. Пришло время сразиться с крестовым походом.~ */ DO ~SetGlobal("bd_fists_attack","global",2)
~ GOTO 29
  IF ~  Global("bd_barghest_plot","global",0)
Global("bd_pc_knows_barghest","global",1)
~ THEN REPLY #58017 /* ~Я немного разузнал об Освободительном походе. Их лидера зовут Баргест.~ */ GOTO 25
  IF ~  GlobalGT("bd_barghest_plot","global",0)
~ THEN REPLY #58018 /* ~Я немного разузнал об Освободительном походе. Их лидером является полу-орк, по имени Баргест.~ */ GOTO 26
  IF ~~ THEN REPLY #58019 /* ~Хотела бы ты временно пойти со мной? Мне нужна твоя помощь.~ */ GOTO 27
  IF ~  Global("bd_bf_attack","global",0)
~ THEN REPLY #58020 /* ~Мы должны атаковать Освободительный поход как можно скорее.~ */ GOTO 28
  IF ~~ THEN REPLY #42812 /* ~Мне нечем поделиться с тобой.~ */ GOTO 31
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #58021 /* ~Баргест сражавшийся в войнах Драконьего Копья? Я слышал о нем. Он опасный противник.~ */
  IF ~  Global("bd_bf_attack","global",1)
~ THEN REPLY #58022 /* ~Я говорил с Кхалидом, и защитники Бриджфорта готовы к атаке. Пришло время вступить в бой с Освободительным походом.~ */ DO ~SetGlobal("bd_fists_attack","global",2)
~ GOTO 29
  IF ~~ THEN REPLY #58023 /* ~Ты можешь временно пойти со мной? Мне нужна твоя помощь.~ */ GOTO 27
  IF ~  Global("bd_bf_attack","global",0)
~ THEN REPLY #58024 /* ~Мы должны атаковать Освободительный поход как можно скорее.~ */ GOTO 28
  IF ~~ THEN REPLY #58025 /* ~Мне пора в путь.~ */ GOTO 33
END

IF ~~ THEN BEGIN 26 // from: 24.2
  SAY #58021 /* ~Баргест сражавшийся в войнах Драконьего Копья? Я слышал о нем. Он опасный противник.~ */
  IF ~  Global("bd_bf_attack","global",1)
~ THEN REPLY #58022 /* ~Я говорил с Кхалидом, и защитники Бриджфорта готовы к атаке. Пришло время вступить в бой с Освободительным походом.~ */ DO ~SetGlobal("bd_fists_attack","global",2)
~ GOTO 29
  IF ~~ THEN REPLY #58023 /* ~Ты можешь временно пойти со мной? Мне нужна твоя помощь.~ */ GOTO 27
  IF ~  Global("bd_bf_attack","global",0)
~ THEN REPLY #58024 /* ~Мы должны атаковать Освободительный поход как можно скорее.~ */ GOTO 28
  IF ~~ THEN REPLY #58025 /* ~Мне пора в путь.~ */ GOTO 33
END

IF ~~ THEN BEGIN 27 // from: 24.3 25.1 26.1
  SAY #58026 /* ~Я с удовольствием помогу. Пойдем.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.4 25.2 26.2
  SAY #58027 /* ~Я не хочу, чтобы Пламенный Кулак разбирался с Освободительным походом в одиночку. Во-первых, заручись помощью Бриджфорта. А потом скажи мне, когда они будут готовы сражаться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 24.0 25.0 26.0
  SAY #42813 /* ~Наконец-то время пришло. Я всё подготовлю.~ */
  IF ~~ THEN REPLY #42814 /* ~Сделай это быстро. Я пойду с тобой.~ */ GOTO 30
  IF ~~ THEN REPLY #42815 /* ~Отлично. Подожди, пока не услышишь звуки боя из форта. Я собираюсь вернуться туда и сражаться с защитниками.~ */ GOTO 35
  IF ~~ THEN REPLY #58028 /* ~Сначала объединимся с тобой. Я буду сражаться на твоей стороне.~ */ GOTO 34
  IF ~~ THEN REPLY #58029 /* ~Погоди. Я не хочу драться - по крайней мере сейчас.~ */ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 29.0 36.0
  SAY #42816 /* ~Отлично, воины! Пришло время угостить освободителей сталью Пламенного Кулака. Приготовиться к битве! Вперед, в атаку!~ */
  IF ~~ THEN DO ~SetGlobal("bd_fists_attack","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 24.5
  SAY #42817 /* ~От тебя не дождешься помощи. Уходи отсюда и сделай что-нибудь полезное, или хотя бы перестань тратить мое время.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.3
  SAY #42818 /* ~Хорошо. Мы будем готовы выдвигаться, как только ты скажешь.~ */
  IF ~~ THEN DO ~AddJournalEntry(59776,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 25.3 26.3
  SAY #58030 /* ~Хорошая работа. Дай мне знать, если ты разузнаешь что-то ещё.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 29.2 36.3
  SAY #58031 /* ~Мне нравится, как это звучит. Мы объединимся с тобой, а потом пойдем.~ */
  IF ~~ THEN DO ~SetGlobal("bd_fists_attack","global",3)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 29.1 36.2
  SAY #59532 /* ~Мы будем готовы к движению, как только начнется битва.~ */
  IF ~~ THEN DO ~AddJournalEntry(59776,INFO)
~ EXIT
END

IF ~  Global("bd_fists_attack","global",2)
NextTriggerObject("ff_camp")
IsOverMe("corwin")
AreaCheck("bd7100")
~ THEN BEGIN 36 // from:
  SAY #42819 /* ~Мы готовы к атаке, <CHARNAME>. А ты?~ */
  IF ~~ THEN REPLY #42820 /* ~Самое время. Начинайте атаку.~ */ GOTO 30
  IF ~~ THEN REPLY #42821 /* ~Еще не совсем.~ */ GOTO 37
  IF ~~ THEN REPLY #58032 /* ~Подожди, пока не услышишь звуки боя из форта. Я собираюсь вернуться туда и сражаться с защитниками.~ */ GOTO 35
  IF ~~ THEN REPLY #58033 /* ~Сначала объединимся с тобой. Я буду сражаться на твоей стороне.~ */ GOTO 34
END

IF ~~ THEN BEGIN 37 // from: 36.1
  SAY #42822 /* ~Дай мне знать, когда будешь готов<PRO_HIMHER>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",313)
AreaCheck("bd3000")
~ THEN BEGIN 38 // from:
  SAY #44112 /* ~Для меня удивительно видеть тебя здесь. Я думала, тебя послали проникнуть в Драконье Копьё снизу.~ [BD44112] */
  IF ~~ THEN REPLY #44113 /* ~Я скоро туда отправлюсь.~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 42
  IF ~~ THEN REPLY #44114 /* ~Дурацкое поручение. Я сомневаюсь, что эти пещеры вообще существуют.~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 39
  IF ~~ THEN REPLY #44115 /* ~Я не прыгаю и не бегаю по команде Торсина де Ленси или кого-то еще.~ */ DO ~SetGlobal("bd_plot","global",315)
~ GOTO 43
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #44116 /* ~Некоторым из командиров будет более комфортно с тобой вне лагеря, чем в нем, но они не настолько глупы, чтобы растрачивать твои таланты. Есть путь в замок под Драконьим Копьём. Я в этом уверена.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #44117 /* ~Лучше позаботиться о пещерах раньше, чем позже. Ты же не хочешь, чтобы тебя видел де Ленси.~ */
  IF ~~ THEN REPLY #44118 /* ~Я действительно такой ужасный отвлекающий фактор?~ */ GOTO 44
  IF ~~ THEN REPLY #44119 /* ~Не беспокойся о де Ленси. Я могу справиться с ним.~ */ GOTO 41
  IF ~~ THEN REPLY #44120 /* ~Я не боюсь Торсина де Ленси.~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.1 40.2 45.0
  SAY #44121 /* ~Я беспокоюсь не о тебе. Когда де Ленси расстроен, его люди расплачиваются за это. Иди, делай то, что тебя просили. Не давай ему повода срывать свою злость на хороших солдатах.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from: 38.0
  SAY #44122 /* ~Рада это слышать. Не смею тебя задерживать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 38.2
  SAY #44123 /* ~Никто и не говорил, чтобы ты это делал.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 40.0
  SAY #44124 /* ~Весть о том, что произошло на мосту Боарескир, летит через лагерь, и история меняется с каждым рассказчиком. Пройдёт совсем немного времени, и кто-нибудь начнёт утверждать, что сам Баал появился и пожал тебе руку. Это заставляет людей нервничать, а нервные люди с оружием и магией - плохая комбинация.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #44126 /* ~Затихни на некоторое время. Иди в пещеры. Я уверена, к тому времени, как ты вернешься, эти истории уже умрут. Хорошо?~ */
  IF ~~ THEN REPLY #44127 /* ~Ладно. Я сделаю, как ты говоришь.~ */ GOTO 41
  IF ~  !IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #61102 /* ~А если мне нравится быть главным героем этих сказок о чудесах и приключениях?~ */ GOTO 46
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #61102 /* ~А если мне нравится быть главным героем этих сказок о чудесах и приключениях?~ */ EXTERN ~BDMKHIIJ~ 101
  IF ~~ THEN REPLY #44128 /* ~В этом лагере полно обученных солдат. Наёмники Пламенного Кулака, члены городской гвардии Вотердипа. Если у них со мной проблемы, то это не моя проблема.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 43.0 45.1 45.3
  SAY #44129 /* ~Тебя попросили что-то сделать. У меня такое впечатление, что ты согласился. Возможно, я ошибаюсь. В любом случае, у меня свои дела, так что я оставляю тебя с твоими.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",591)
ReputationLT(Player1,10)
~ THEN BEGIN 47 // from:
  SAY #39386 /* ~Надеюсь, у тебя есть хорошее объяснение этому, <CHARNAME>.~ [BD39386] */
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #39387 /* ~Понимаю, как это выглядит, Корвин, но клянусь, что я не виноват<PRO_HIMHER>.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 48
  IF ~  !Global("bd_corwin_romanceactive","global",1)
!Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #39387 /* ~Понимаю, как это выглядит, Корвин, но клянусь, что я не виноват<PRO_HIMHER>.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 49
  IF ~~ THEN REPLY #39388 /* ~Я не знаю, что произошло. Ски здесь не было, вместо нее... было... чудовище — жутко страшное!~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 51
  IF ~~ THEN REPLY #39389 /* ~Я не стану оправдываться ни перед тобой, ни перед кем-либо еще.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 50
END

IF ~~ THEN BEGIN 48 // from: 47.0 52.0 52.1
  SAY #39390 /* ~Я хочу тебе верить, правда хочу.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 68
END

IF ~~ THEN BEGIN 49 // from: 47.1
  SAY #39391 /* ~Ты знаешь, как это выглядит, и понимаешь, почему мне так трудно поверить тебе.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 68
END

IF ~~ THEN BEGIN 50 // from: 47.3 52.3
  SAY #39392 /* ~Если продолжишь так говорить, то испробуешь топор палач, если конечно протянешь так долго. Сомневаюсь, что правосудие герцога Сильвершилда будет следовать закону.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 68
END

IF ~~ THEN BEGIN 51 // from: 47.2 52.2
  SAY #39393 /* ~Ну, тебе лучше разобраться, что произошло и побыстрее. Правосудие герцога Сильвершилда не будет следовать закону.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 68
END

IF ~  Global("bd_plot","global",591)
!ReputationLT(Player1,10)
~ THEN BEGIN 52 // from:
  SAY #69745 /* ~Нет. НЕТ. Это... этого не может быть. Этого просто не может быть!~ */
  IF ~~ THEN REPLY #69746 /* ~Ты знаешь меня, Корвин. Ты знаешь, что я этого не делал - Я НЕ МОГ сделать этого...~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 48
  IF ~  Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #61428 /* ~Она оказалась чудовищем и напала на меня! Мне пришлось защищаться. Я не знаю, как это произошло...~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 48
  IF ~  !Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #61428 /* ~Она оказалась чудовищем и напала на меня! Мне пришлось защищаться. Я не знаю, как это произошло...~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 51
  IF ~~ THEN REPLY #39389 /* ~Я не стану оправдываться ни перед тобой, ни перед кем-либо еще.~ */ DO ~SetGlobal("bd_plot","global",592)
~ GOTO 50
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 53 // from:
  SAY #56086 /* ~<CHARNAME>. Что тебе нужно?~ [BD56086] */
  IF ~~ THEN REPLY #56087 /* ~Я хочу, чтобы ты пошла со мной.~ */ GOTO 54
  IF ~~ THEN REPLY #56088 /* ~Твои навыки пропадают впустую. Оставайся здесь, и они будут потеряны полностью. Присоединяйся ко мне, и я обещаю, что найду способ их лучшего применения.~ */ GOTO 54
  IF ~~ THEN REPLY #56089 /* ~Сейчас ничего.~ */ GOTO 55
  IF ~~ THEN REPLY #56090 /* ~От тебя? Не льсти себе.~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 53.0 53.1
  SAY #56091 /* ~Великие Герцоги хотели, чтобы я присматривала за тобой. Это будет легче сделать рядом с тобой, чем отсюда. Пойдем.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.2
  SAY #56092 /* ~Если это изменится, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from: 53.3
  SAY #56093 /* ~Примерь это на себя. А если вспомнишь о чем-то, чего хочешь, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXIT
END
