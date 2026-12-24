// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLADLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLADLE~

IF ~  Dead("bdentran")
Global("bd_sdd315_entrance_guard_fight","locals",0)
~ THEN BEGIN 0 // from:
  SAY #40218 /* ~Что там за шум?~ */
  IF ~~ THEN REPLY #40219 /* ~Ничего такого. Просто... борьба с белкой немного вышла из-под контроля.~ */ DO ~SetGlobal("bd_sdd315_entrance_guard_fight","locals",1)
~ GOTO 3
  IF ~~ THEN REPLY #62020 /* ~Наёмники.~ */ DO ~SetGlobal("bd_sdd315_entrance_guard_fight","locals",1)
~ GOTO 3
  IF ~~ THEN REPLY #62021 /* ~Обычная дурость. Один охранник утверждал, что он сильнее предан Каэлар, чем другой, слово за слово, и...~ */ DO ~SetGlobal("bd_sdd315_entrance_guard_fight","locals",1)
~ GOTO 3
END

IF ~  Global("BD_DungeonSlug","GLOBAL",2)
Global("bd_sdd325bb_slug_freed","bd5100",0)
~ THEN BEGIN 1 // from:
  SAY #69511 /* ~Мне казалось, что мы избавили это место от огров. Похоже, мы одного не заметили, и он пронёсся здесь, как бурый увалень!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd325bb_slug_freed","bd5100",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from: 3.0
  SAY #40204 /* ~Добро пожаловать! Чем могу быть полезен сегодня?~ [BD40204] */
  IF ~~ THEN REPLY #40205 /* ~Для начала скажи мне кто ты.~ */ GOTO 5
  IF ~~ THEN REPLY #40206 /* ~Что это за место?~ */ GOTO 8
  IF ~  !Global("BD_SDD705_TURIN","GLOBAL",0)
Global("SDD705_PERMISSION","GLOBAL",0)
!Dead("bdturin")
OR(2)
Global("SDD705_TALK","bd5100",3)
Global("BD_SDD705_CORWIN","LOCALS",3)
~ THEN REPLY #62019 /* ~У нас есть зелья огненного дыхания? Мне оно нужно для служебного дела освободительного похода.~ */ GOTO 4
  IF ~  Global("bd_sdd311_moving_crates","GLOBAL",0)
~ THEN REPLY #40208 /* ~У тебя есть какая-нибудь работа для меня?~ */ GOTO 12
  IF ~~ THEN REPLY #40210 /* ~Избавь меня от дальнейших вопросов. У меня нет времени на болтовню.~ */ GOTO 26
  IF ~  Global("bd_315_depot_reward","GLOBAL",0)
Global("BD_SDD315","GLOBAL",5)
~ THEN REPLY #40211 /* ~Спасенный мною крестоносец в пещерах велел отыскать тебя.~ */ GOTO 18
  IF ~  Global("bd_315_depot_reward","GLOBAL",0)
Global("BD_SDD315","GLOBAL",5)
~ THEN REPLY #40212 /* ~Ты можешь наполнить мой кошелек золотом, чтобы спасти товарища-крестоносца от смертельной болезни.~ */ GOTO 18
  IF ~  Global("bd_315_depot_reward","GLOBAL",1)
~ THEN REPLY #40214 /* ~Мужчина, которому мне довелось помочь, обещал, что ты дашь мне награду за спасение его жизни.~ */ GOTO 20
  IF ~  Global("bd_sdd311_moving_crates","GLOBAL",2)
~ THEN REPLY #40215 /* ~Я переложил<PRO_HIMHER> зерно для тебя.~ */ GOTO 14
  IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
Global("bd_gf_told_ladle","GLOBAL",0)
~ THEN REPLY #40216 /* ~Сахуагина больше нет. Путь свободен.~ */ DO ~SetGlobal("bd_gf_told_ladle","GLOBAL",1)
~ GOTO 22
  IF ~  Global("bd_sdd311_moving_crates","GLOBAL",4)
~ THEN REPLY #40217 /* ~Я СНОВА переложил<PRO_HIMHER> зерно для тебя.~ */ GOTO 16
END

IF ~~ THEN BEGIN 3 // from: 0.0 0.1 0.2
  SAY #40220 /* ~Что опять?! Боги, помогите нам...~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #62022 /* ~Ну, я не буду копаться в ящиках ради твоего «служебного дела». Тебе надо, ты и ищи. Уходи, я занят.~ [BD62022] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 8.1
  SAY #40221 /* ~Мое имя Ладл. Я ведущий руководитель этого склада. Управляю и направляю. Ты можешь считать меня сердцем этой операции. После Каэлар, конечно, слава ТОЙ, КОТОРАЯ СИЯЕТ и ВСЕМ ТЕМ, КТО ХОДИТ ПОД ЕЕ СВЕТОМ.~ [BD40221] */
  IF ~~ THEN REPLY #40228 /* ~Рад<PRO_HIMHER> встрече, Ладл. Меня зовут <CHARNAME>.~ */ GOTO 7
  IF ~~ THEN REPLY #40223 /* ~Удивительно, что ты до сих пор не командуешь легионами войск. Ты мог бы закончить весь этот крестовый поход за пару дней.~ */ GOTO 6
  IF ~~ THEN REPLY #40224 /* ~Да. Слава Каэлар. Я <CHARNAME>.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #40225 /* ~Приятно знакомиться с теми, кто ценит мой вклад, а в добавок умело скрывает свой сарказм!~ */
  IF ~~ THEN REPLY #40226 /* ~<CHARNAME>. Приятно познакомиться.~ */ GOTO 7
  IF ~~ THEN REPLY #40229 /* ~Можешь называть меня <CHARNAME>. Или «<PRO_SIRMAAM>», если хочешь.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.2 6.0 6.1 8.3 11.0 11.1 17.0
  SAY #40230 /* ~Чем я могу помочь?~ */
  IF ~~ THEN REPLY #40232 /* ~Что это за место?~ */ GOTO 8
  IF ~  GlobalLT("bd_sdd700_gf","GLOBAL",3)
~ THEN REPLY #40233 /* ~Почему здесь так много ящиков?~ */ GOTO 9
  IF ~  Global("bd_sdd311_moving_crates","GLOBAL",0)
~ THEN REPLY #40234 /* ~Для меня есть какая-нибудь работа?~ */ GOTO 12
  IF ~~ THEN REPLY #40235 /* ~Пока ничего, спасибо. Возможно, мы еще поговорим.~ */ GOTO 25
  IF ~~ THEN REPLY #40236 /* ~Оставь меня.~ */ GOTO 26
END

IF ~~ THEN BEGIN 8 // from: 2.1 7.0
  SAY #40237 /* ~Это подземный склад. Сюда приходят поставки для замка и перенаправляются в Драконье Копье. Соглашусь, что это не привлекательная работа, но важная.~ [BD40237] */
  IF ~  GlobalLT("bd_sdd700_gf","GLOBAL",3)
~ THEN REPLY #40239 /* ~Почему здесь так много ящиков?~ */ GOTO 9
  IF ~~ THEN REPLY #40231 /* ~Скажи еще раз, кто ты такой?~ */ GOTO 5
  IF ~  Global("bd_sdd311_moving_crates","GLOBAL",0)
~ THEN REPLY #40208 /* ~У тебя есть какая-нибудь работа для меня?~ */ GOTO 12
  IF ~~ THEN REPLY #40240 /* ~Понятно. У меня еще один вопрос.~ */ GOTO 7
  IF ~~ THEN REPLY #65810 /* ~Я пойду.~ */ GOTO 26
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0
  SAY #40244 /* ~Из-за земноводных. Шугенов или как вы их там называете.~ [BD40244] */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40245 /* ~Земноводных?~ */ EXTERN ~BDJAHEIJ~ 84
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40245 /* ~Земноводных?~ */ GOTO 10
  IF ~  CheckStatGT(Player1,15,WIS)
~ THEN REPLY #40246 /* ~Шугенов? Ты имеешь в виду сахуагинов?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40247 /* ~Вообще не понимаю, о чём ты говоришь.~ */ EXTERN ~BDJAHEIJ~ 84
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40247 /* ~Вообще не понимаю, о чём ты говоришь.~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #40248 /* ~Объясни, гном.~ */ EXTERN ~BDEDWINJ~ 100
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #40248 /* ~Объясни, гном.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.2 9.4 9.6
  SAY #40251 /* ~Отвратительные существа с чешуей и острыми зубами. Бегут на вас с копьем, как только увидят. Они захватили пещеру и заблокировали путь к замку.~ */
  IF ~~ THEN REPLY #40252 /* ~Я могу поговорить с этими существами о поставках, возможно удастся договориться.~ */ GOTO 11
  IF ~~ THEN REPLY #40253 /* ~На меня постоянно накидываются толпы существ с оружием наперевес. Мне разобраться с ними?~ */ GOTO 11
  IF ~~ THEN REPLY #40254 /* ~Кучка амфибий мешает вашей операции? Каэлар не обрадуется. Тебе нужна помощь, Ладл. Я могу убить этих существ за определенную плату.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #40255 /* ~Они надоедают, но не мешают. Думаю, в ближайшее время ситуация разрешится. Пока что оставим всё как есть.~ */
  IF ~~ THEN REPLY #40256 /* ~Как пожелаешь. У меня еще один вопрос.~ */ DO ~AddJournalEntry(61946,QUEST)
~ GOTO 7
  IF ~~ THEN REPLY #40257 /* ~Тебе же хуже. У меня есть еще вопросы.~ */ DO ~AddJournalEntry(61946,QUEST)
~ GOTO 7
END

IF ~~ THEN BEGIN 12 // from: 2.3 7.2 8.2
  SAY #40258 /* ~Работа всегда найдется. Видишь эту кучу ящиков? Они полны зерна. Перенеси их к пустым ящикам у реки.~ */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40259 /* ~Считай, уже сделано.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",1)
AddJournalEntry(61911,QUEST)
~ EXTERN ~BDDORNJ~ 78
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40259 /* ~Считай, уже сделано.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",1)
AddJournalEntry(61911,QUEST)
~ GOTO 26
  IF ~~ THEN REPLY #40260 /* ~Какая плата мне за это причитается?~ */ GOTO 13
  IF ~~ THEN REPLY #40261 /* ~Я не буду тратить свое время на столь тривиальную задачу.~ */ GOTO 26
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #40262 /* ~Посмотрим после того, как работа будет сделана.~ */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40263 /* ~Ладно, ладно. Я в деле.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",1)
AddJournalEntry(61911,QUEST)
~ EXTERN ~BDDORNJ~ 78
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40263 /* ~Ладно, ладно. Я в деле.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",1)
AddJournalEntry(61911,QUEST)
~ GOTO 26
  IF ~~ THEN REPLY #40264 /* ~У меня есть дела поважнее.~ */ GOTO 26
END

IF ~~ THEN BEGIN 14 // from: 2.8
  SAY #40275 /* ~Ты перетащил<PRO_HIMHER> каждый мешок? Ничего не оставил<PRO_HIMHER>? Отлично. Теперь у меня есть еще одно задание для тебя. Оно чуть посложнее предыдущего, поэтому слушай внимательно. Тебе нужно взять всё зерно и перетащить его обратно сюда.~ */
  IF ~~ THEN REPLY #40276 /* ~Подожди, что?~ */ GOTO 15
  IF ~~ THEN REPLY #40277 /* ~Перетащить его ОБРАТНО? Мне итак пришлось возиться целую вечность!~ */ GOTO 15
  IF ~~ THEN REPLY #40278 /* ~Если это какая-то легкомысленная шутка, то знай, что я скверно переношу такой «юмор».~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #40283 /* ~Ты просил<PRO_HIMHER> работу, а не ВАЖНУЮ работу. Так что перетащи всё обратно сюда или ступай своей дорогой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",3)
AddJournalEntry(61912,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 2.10
  SAY #40289 /* ~Признаюсь не думал, что ты это сделаешь. Я впечатлен. Проблема в операциях, вроде этой, заключается в том, что вокруг снуют толпы, жаждущие действовать. Мне не нужна кучка непоседливых освободителей на свою голову.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #40297 /* ~Теперь ты понимаешь разницу между работой и полезной работой и доказал<PRO_HIMHER>, что можешь с ней справиться. Вот, возьми это.~ */
  IF ~~ THEN REPLY #40298 /* ~Я ценю это. А теперь у меня есть еще несколько вопросов.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",5)
GiveItemCreate("POTN37",Player1,1,0,0)
GiveItemCreate("POTN21",Player1,1,0,0)
AddexperienceParty(12000)
AddJournalEntry(61913,QUEST_DONE)
~ GOTO 7
  IF ~~ THEN REPLY #40299 /* ~Хм-м. Мне пришлось ее сделать, а теперь пора уходить.~ */ DO ~SetGlobal("bd_sdd311_moving_crates","GLOBAL",5)
GiveItemCreate("POTN37",Player1,1,0,0)
GiveItemCreate("POTN21",Player1,1,0,0)
AddexperienceParty(12000)
AddJournalEntry(61913,QUEST_DONE)
~ GOTO 25
END

IF ~~ THEN BEGIN 18 // from: 2.5 2.6
  SAY #40300 /* ~Ах да, ты оказал<PRO_HIMHER> помощь нашему отравленному товарищу. Снимаю перед тобой шляпу. Вот, эти зелья недавно свалились с телеги. Ужасные ухабистые дороги здесь.~ [BD40300] */
  IF ~~ THEN REPLY #40301 /* ~Спасибо. Рад<PRO_HIMHER> был<PRO_HIMHER> услужить.~ */ GOTO 21
  IF ~~ THEN REPLY #40302 /* ~В правильном месте, в правильное время. Спасибо за зелья, и дай мне знать, если что-то еще «свалится» с телеги.~ */ GOTO 21
  IF ~~ THEN REPLY #40303 /* ~Это всё, что мне полагается? Этого не достаточно.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.2
  SAY #40304 /* ~Придется довольствоваться этим. Мы тут внизу не купаемся в роскоши. А теперь ступай своей дорогой; у меня еще есть дела.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN12",Player1,0,0,0)
GiveItemCreate("POTN18",Player1,0,0,0)
SetGlobal("bd_315_depot_reward","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 2.7
  SAY #40306 /* ~Ах да, ты вылечил<PRO_HIMHER> его... после того, как потребовал<PRO_HIMHER> плату. Он ВСЁ мне рассказал про тебя... Ну, уговор есть уговор. Вот, эти зелья недавно свалились с телеги. Возьми их и уходи. Я надеюсь, что в тяжелый для тебя период, ты встретишь такую же любезную душу, под стать себе.~ [BD40306] */
  IF ~~ THEN DO ~GiveItemCreate("POTN12",Player1,0,0,0)
GiveItemCreate("POTN18",Player1,0,0,0)
SetGlobal("bd_315_depot_reward","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 18.0 18.1
  SAY #40308 /* ~Да прибудет с тобой свет Леди. Всяческих успехов в твоих путешествиях.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN12",Player1,0,0,0)
GiveItemCreate("POTN14",Player1,0,0,0)
GiveItemCreate("POTN18",Player1,0,0,0)
SetGlobal("bd_315_depot_reward","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 2.9
  SAY #40309 /* ~Зачем ты это сделал<PRO_HIMHER>? Я вроде говорил тебе, что о нём позаботятся!~ */
  IF ~~ THEN REPLY #40310 /* ~Твои припасы застряли здесь. Теперь ты можешь спокойно их переместить, куда сочтешь нужным.~ */ GOTO 23
  IF ~~ THEN REPLY #40311 /* ~Это обыкновенная любезность.~ */ GOTO 23
  IF ~~ THEN REPLY #40312 /* ~Я сделал<PRO_HIMHER> то, что посчитал<PRO_HIMHER> нужным, и мне не нужно твое разрешение.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0 22.1 22.2
  SAY #40313 /* ~Ты безмозглая тупица! У нас и так мало времени. Теперь нам придется перетащить все эти ящики на другую сторону реки!~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #40317 /* ~Полагаю, что в конце концов нам придется перетащить припасы. На этот раз я тебя отпущу, но не вздумай снова лезть ко мне со своей помощью! Ступай отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 7.3 17.1
  SAY #40321 /* ~Ну, удачи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 2.4 7.4 8.4 12.1 12.3 13.1 13.2
  SAY #40322 /* ~Тогда ступай своей дорогой.~ */
  IF ~~ THEN EXIT
END
