// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDISABEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDISABEL~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #42975 /* ~Стой на месте! Ты жив<PRO_HIMHER> или мертв<PRO_HIMHER>?~ [BD42975] */
  IF ~~ THEN REPLY #42976 /* ~Я жив<PRO_HIMHER>... на данный момент, по крайней мере~ */ DO ~SetGlobal("bd_123_first_talk","myarea",1)
~ EXTERN ~BDIKROS~ 0
  IF ~~ THEN REPLY #42977 /* ~Жив<PRO_HIMHER> и мне не хочется этого менять. Как насчет того, чтобы опустить меч?~ */ DO ~SetGlobal("bd_123_first_talk","myarea",1)
~ EXTERN ~BDIKROS~ 0
  IF ~~ THEN REPLY #42978 /* ~Мертв<PRO_HIMHER>, как гвоздь в притолоке. Мне стало скучно в своей могиле, и я решил<PRO_HIMHER> прогуляться.~ */ DO ~SetGlobal("bd_123_first_talk","myarea",1)
~ EXTERN ~BDIKROS~ 0
  IF ~~ THEN REPLY #42979 /* ~Если не перестанешь размахивать этим мечом перед моим носом, то здесь станет на одного мертвеца больше.~ */ DO ~SetGlobal("bd_123_first_talk","myarea",1)
~ EXTERN ~BDIKROS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42981 /* ~Хм-м... посмотрим. Что тебе здесь нужно?~ */
  IF ~~ THEN REPLY #42982 /* ~Я увидел<PRO_HIMHER> ваш лагерь. Вы последователи Сияющей Леди?~ */ GOTO 2
  IF ~~ THEN REPLY #42983 /* ~Просто резвлюсь в лесу.~ */ GOTO 3
  IF ~~ THEN REPLY #42984 /* ~Ничего особого. Просто проходил<PRO_HIMHER> мимо.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #42985 /* ~Освободители? Фу. Мы похожи на тех, кому больше нечем заняться, как только фанатеть от самолюбия сумасшедшей? Нет. У довольно нас важное дело. Прямо сейчас мы охотимся на коварную нежить. Не путайся под ногами.~ [BD42985] */
  IF ~~ THEN EXTERN ~BDIKROS~ 1
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #42986 /* ~Резвись где-нибудь в другом месте. Мы охотимся на коварную нежить и не можем позволить себе отвлекаться. Не путайся под ногами.~ */
  IF ~~ THEN EXTERN ~BDIKROS~ 1
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #42987 /* ~Мы охотимся на коварную нежить и не можем позволить себе отвлекаться. Не путайся под ногами.~ */
  IF ~~ THEN EXTERN ~BDIKROS~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #57265 /* ~Мы охотимся на вампира, если тебе это интересно.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #57266 /* ~В убийстве вампира нам не нужна помощь.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #57267 /* ~Всё будет хорошо. Мы опытные охотники на вампиров, у нас отличное снаряжение, и мы способны за себя постоять.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 22.0
  SAY #66962 /* ~Действительно? Ты спас мир от неприятностей, незнакомец, и свершил правосудие над злобной тварью.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 9 // from: 5.0 6.0 7.0
  SAY #42992 /* ~Теперь, если позволишь, у нас есть дела. Отойди в сторону.~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN REPLY #42993 /* ~Вампир! Такое мерзкое существо не должно существовать. Позвольте мне помочь вам уничтожить его.~ */ GOTO 11
  IF ~  TimeOfDay(NIGHT)
~ THEN REPLY #42993 /* ~Вампир! Такое мерзкое существо не должно существовать. Позвольте мне помочь вам уничтожить его.~ */ GOTO 12
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #42994 /* ~Я борюсь со злом. Пожалуйста, позволь мне помочь вам в этой важной миссии.~ */ GOTO 10
  IF ~~ THEN REPLY #42995 /* ~Что ж, не буду мешать вам искать это чудовище.~ */ GOTO 21
  IF ~  Global("bd_122_accepted","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #42996 /* ~У тебя с собой красивый щит. Он случайно не из таверны полурослика, а?~ */ GOTO 16
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #42997 /* ~Буду признательна твоей помощи, ми<PRO_LADYLORD>.~ */
  IF ~~ THEN GOTO 11
  IF ~  TimeOfDay(NIGHT)
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.0 18.0
  SAY #42998 /* ~Мы загнали вампира в угол. Он понаставил ловушек на пути, поэтому мы не можем добраться до него, но в то же время, его единственный выход — через нас. Приходи сюда после наступления темноты, если ты хочешь помочь нам покончить с ним.~ [BD42998] */
  IF ~~ THEN REPLY #42999 /* ~Я приду.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 21
  IF ~~ THEN REPLY #43000 /* ~Я подумаю над этим.~ */ GOTO 21
  IF ~~ THEN REPLY #43001 /* ~Разбирайтесь как-нибудь сами.~ */ GOTO 21
END

IF ~~ THEN BEGIN 12 // from: 9.1 10.1 18.1
  SAY #49240 /* ~Мы загнали вампира в угол. Он понаставил ловушек на пути, поэтому мы не можем добраться до него, но в то же время, его единственный выход - через нас. Мы ожидаем, что он может появиться в любой момент. Ты готов к битве?~ */
  IF ~  Range(LastTalkedToBy,5)
~ THEN REPLY #49241 /* ~Готов.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 14
  IF ~  !Range(LastTalkedToBy,5)
~ THEN REPLY #49241 /* ~Готов.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 15
  IF ~~ THEN REPLY #49242 /* ~Дай мне несколько минут, чтобы подготовиться.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 13
  IF ~~ THEN REPLY #49243 /* ~Всегда готов, хотя я не уверен, что это одно из тех дел, в котором я хочу участвовать.~ */ GOTO 21
  IF ~~ THEN REPLY #49244 /* ~Сражайтесь сами со своим вампиром.~ */ GOTO 21
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #49245 /* ~Не задерживайся слишком долго. Вампир может появиться в любой момент.~ */
  IF ~~ THEN DO ~AddJournalEntry(61966,QUEST)
SetGlobal("bd_123_status","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #49246 /* ~Смотрите! Там, за деревьями!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc123a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.1
  SAY #49246 /* ~Смотрите! Там, за деревьями!~ */
  IF ~~ THEN DO ~ClearAllActions()
ActionOverride(LastTalkedToBy,MoveToPoint([2487.3522]))
StartCutSceneMode()
StartCutSceneEx("bdc123a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 9.4
  SAY #43002 /* ~Что это ты имеешь в виду?~ */
  IF ~~ THEN REPLY #43003 /* ~Щит исчез после того, как сожгли «Чистое серебро». Ты нашла его?~ */ GOTO 17
  IF ~~ THEN REPLY #43004 /* ~Я не говорю, что ты ВЗЯЛА этот щит, но я также не уверен<PRO_HIMHER> в обратном.~ */ GOTO 17
  IF ~~ THEN REPLY #43005 /* ~Я имею в виду, что ты вор. Отдавай щит.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1 16.2
  SAY #43006 /* ~Нам этот щит нужнее, чем какому-то трактирщику. Оставь это дело или я тебя заколю.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_takos","global",1)
~ EXTERN ~BDIKROS~ 2
END

IF ~~ THEN BEGIN 18 // from:
  SAY #43011 /* ~Ага, мне подходит. Хорошо. Когда вампир погибнет, щит станет твоим.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_shield_promise","global",1)
~ GOTO 11
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~SetGlobal("bd_123_shield_promise","global",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 19 // from:
  SAY #43012 /* ~Только дотронься до этого щита и ты пожалеешь. Мой клинок острый и готов к битве.~ */
  IF ~~ THEN EXTERN ~BDIKROS~ 3
END

IF ~~ THEN BEGIN 20 // from:
  SAY #43016 /* ~Ты не оставляешь мне выбора!~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("bdikros",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 9.3 11.0 11.1 11.2 12.3 12.4
  SAY #43017 /* ~Как знаешь. Всё-таки, если этот вампир появится, пока ты здесь, у тебя не будет выбора.~ */
  IF ~~ THEN DO ~AddJournalEntry(61966,QUEST)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("bd_123_status","global",0)
~ THEN BEGIN 22 // from:
  SAY #49294 /* ~Если ты здесь не для того, чтобы помочь нам сразиться с вампиром, можешь идти дальше своей дорогой.~ [BD49294] */
  IF ~  Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #66963 /* ~Вампир уже мёртв. Я нашёл его в пещере и всадил кол в его сердце.~ */ GOTO 8
  IF ~  !Global("bd_123_tsolak_dead","global",1)
~ THEN REPLY #49295 /* ~Скажи мне ещё раз, какая помощь вам нужна.~ */ GOTO 23
  IF ~  !Global("bd_123_tsolak_dead","global",1)
!TimeOfDay(NIGHT)
~ THEN REPLY #49296 /* ~Я хочу помочь вам.~ */ GOTO 24
  IF ~  !Global("bd_123_tsolak_dead","global",1)
TimeOfDay(NIGHT)
~ THEN REPLY #49296 /* ~Я хочу помочь вам.~ */ GOTO 25
  IF ~  !Global("bd_123_tsolak_dead","global",1)
Global("bd_122_accepted","global",1)
!PartyHasItem("bdshld02")
~ THEN REPLY #49297 /* ~В сгоревшей гостинице прямо по дороге пропал щит. Ты ничего об этом не знаешь?~ */ GOTO 28
  IF ~~ THEN REPLY #49298 /* ~По-прежнему не заинтересован.~ */ GOTO 33
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #49299 /* ~Мы загнали вампира в угол. Он поставил ловушки на пути, поэтому мы не можем приблизиться, но у него нет иного выхода, кроме как через нас. Скоро, мы покончим с его жалким существованием.~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN REPLY #57268 /* ~Я с тобой.~ */ GOTO 24
  IF ~  TimeOfDay(NIGHT)
~ THEN REPLY #57268 /* ~Я с тобой.~ */ GOTO 25
  IF ~  Global("bd_122_accepted","global",1)
!PartyHasItem("bdshld02")
~ THEN REPLY #49297 /* ~В сгоревшей гостинице прямо по дороге пропал щит. Ты ничего об этом не знаешь?~ */ GOTO 28
  IF ~~ THEN REPLY #57269 /* ~Что ж, тогда не буду мешать. Можешь попробовать.~ */ GOTO 33
END

IF ~~ THEN BEGIN 24 // from: 22.2 23.0 30.0
  SAY #49300 /* ~Встретимся здесь после наступления темноты. Вместе будем поджидать это существо.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_status","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 22.3 23.1 30.1
  SAY #49301 /* ~Он появится здесь с минуты на минуту. Готов к битве?~ */
  IF ~~ THEN REPLY #49302 /* ~Готов.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 27
  IF ~~ THEN REPLY #49303 /* ~Мне нужно несколько минут, чтобы подготовиться.~ */ DO ~SetGlobal("bd_123_status","global",1)
~ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.1
  SAY #49304 /* ~Давай быстрее. Вампир может появиться в любой момент.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.0
  SAY #49305 /* ~Смотрите! Там, на деревьях!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc123a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 22.4 23.2
  SAY #49306 /* ~На что это ты намекаешь?~ */
  IF ~~ THEN REPLY #49307 /* ~Щит исчез после того, как сожгли «Стерлинг Сильвер». Ты нашла его?~ */ GOTO 29
  IF ~~ THEN REPLY #49308 /* ~Я не говорю, что именно ты ВЗЯЛА щит, но я не могу сказать ОБРАТНОЕ.~ */ GOTO 29
  IF ~~ THEN REPLY #49309 /* ~Я намекаю на то, что я думаю, что ты вор. Отдавай щит.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1 28.2
  SAY #49310 /* ~Нам нужен щит больше, чем хозяину гостиницы. Брось это дело или я тебя насквозь проткну.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_takos","global",1)
~ EXTERN ~BDIKROS~ 5
END

IF ~~ THEN BEGIN 30 // from:
  SAY #49315 /* ~Да. Это подойдёт. Ладно. Когда вампир будет уничтожен, щит будет твоим.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_shield_promise","global",1)
~ GOTO 24
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~SetGlobal("bd_123_shield_promise","global",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 31 // from:
  SAY #49316 /* ~Дотронешься до этого щита и ты пожалеешь об этом. Мой клинок острый и готов к битве.~ */
  IF ~~ THEN EXTERN ~BDIKROS~ 6
END

IF ~~ THEN BEGIN 32 // from:
  SAY #49319 /* ~Ты не оставляешь мне выбора!~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("bdikros",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 22.5 23.3
  SAY #49320 /* ~Как знаешь. Если этот вампир появится, пока ты здесь, тебе лучше быть готовым к битве.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_123_status","global",1)
~ THEN BEGIN 34 // from:
  SAY #43018 /* ~Кто тут?~ [BD43018] */
  IF ~  !TimeOfDay(NIGHT)
~ THEN REPLY #43019 /* ~Это я, <CHARNAME>.~ */ GOTO 36
  IF ~  TimeOfDay(NIGHT)
~ THEN REPLY #43019 /* ~Это я, <CHARNAME>.~ */ EXTERN ~BDIKROS~ 9
  IF ~~ THEN REPLY #43020 /* ~Ах! Я хочу твоей крови!~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.2
  SAY #43021 /* ~Это не смешно.~ */
  IF ~~ THEN EXTERN ~BDIKROS~ 8
END

IF ~~ THEN BEGIN 36 // from: 34.0
  SAY #43023 /* ~Еще пока не ночь. Возвращайся после наступления темноты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #43026 /* ~Твои дни убийств невинных сочтены!~ */
  IF ~~ THEN EXTERN ~BDTSOLAK~ 1
END

IF ~~ THEN BEGIN 38 // from:
  SAY #43033 /* ~Достаточно болтовни! Убить монстра... сейчас же!~ [BD43033] */
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #43034 /* ~Дай ему сказать, Изабелла.~ */ GOTO 41
  IF ~  !CheckStatGT(Player1,16,CHR)
~ THEN REPLY #43034 /* ~Дай ему сказать, Изабелла.~ */ GOTO 39
  IF ~~ THEN REPLY #43035 /* ~Есть план получше — убить тебя, Изабелла. Ты, наверное накопила ряд прекрасных магических предметов в роли охотницы на вампиров. Они мне нужны.~ */ GOTO 40
  IF ~~ THEN REPLY #43036 /* ~Умри, вампир!~ */ EXTERN ~BDTSOLAK~ 4
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #43037 /* ~Ты либо с ним, либо с нами. Каков твой выбор?~ */
  IF ~~ THEN REPLY #43038 /* ~Если мне нужно выбирать, то я предпочитаю смерть вампира.~ */ EXTERN ~BDTSOLAK~ 4
  IF ~~ THEN REPLY #43039 /* ~Вразуми свою компаньонку, Икрос. Я не хочу сражаться с вами.~ */ EXTERN ~BDIKROS~ 10
  IF ~~ THEN REPLY #43040 /* ~Будут неприятности, если ты не успокоишься. Я плохо реагирую на ультиматумы.~ */ GOTO 40
  IF ~~ THEN REPLY #57245 /* ~Я не твоя марионетка, Изабелла. И я не собираюсь убивать, или умирать по твоей команде.~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 38.2 39.2 39.3
  SAY #43045 /* ~Если ты поддержишь монстра, то пойдешь против нас. Но долго ты не продержишься!~ */
  IF ~~ THEN DO ~ChangeSpecifics("bdtsolak",ALLIES_NEUTRAL)
ChangeEnemyAlly("bdtsolak",GOODBUTBLUE)
Enemy()
ActionOverride("bdikros",Enemy())
SetGlobal("bd_123_sided_with_tsolak","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 38.0
  SAY #43046 /* ~Если ему есть что сказать, пусть поторопится.~ */
  IF ~  OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #43047 /* ~Кто ты, вампир?~ */ EXTERN ~BDTSOLAK~ 5
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #43047 /* ~Кто ты, вампир?~ */ EXTERN ~BDTSOLAK~ 9
  IF ~  OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #43048 /* ~С какой целью ты здесь?~ */ EXTERN ~BDTSOLAK~ 5
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #43048 /* ~С какой целью ты здесь?~ */ EXTERN ~BDTSOLAK~ 9
  IF ~  !Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #43049 /* ~У многих ли ты пил кровь? Сколько умерло от твоей руки?~ */ EXTERN ~BDTSOLAK~ 7
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #43049 /* ~У многих ли ты пил кровь? Сколько умерло от твоей руки?~ */ EXTERN ~BDTSOLAK~ 9
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #43049 /* ~У многих ли ты пил кровь? Сколько умерло от твоей руки?~ */ EXTERN ~BDTSOLAK~ 10
END

IF ~  Global("bd_123_status","global",2)
Global("bd_123_tsolak_defeated","global",1)
~ THEN BEGIN 42 // from:
  SAY #43073 /* ~Проклятье! Монстр ушел!~ [BD43073] */
  IF ~  Kit(LastTalkedToBy,GODLATHANDER)
~ THEN REPLY #47289 /* ~Не бойся, Владыка Утра поведёт нас к его останкам.~ */ GOTO 43
  IF ~~ THEN REPLY #43074 /* ~Еще не всё пропало. Куда он мог отправиться?~ */ GOTO 43
  IF ~~ THEN REPLY #43075 /* ~Его нетрудно будет найти. Нам просто нужно искать израненное и разъяренное облако.~ */ GOTO 43
  IF ~~ THEN REPLY #43076 /* ~Это твоя вина. Почему ты не сказала мне, что он может превратиться в туман?~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2 42.3
  SAY #43077 /* ~Он, должно быть, вернулся в свой склеп... это где-то по дороге. Мы еще не нашли его. Он исцелится там, но на это уйдет время. Вот, возьми этот кол. Если ты найдешь Цолака, вбей его ему в сердце.~ [BD43077] */
  IF ~~ THEN DO ~AddJournalEntry(61712,QUEST)
GiveItemCreate("bdstake",LastTalkedToBy,0,0,0)
SetGlobal("bd_123_status","global",3)
~ EXIT
END

IF ~  Global("bd_123_status","global",3)
!Global("bd_123_tsolak_dead","global",1)
~ THEN BEGIN 44 // from:
  SAY #43079 /* ~Чего же ты ждешь? Иди и найди вампира!~ */
  IF ~~ THEN REPLY #49251 /* ~Я потерял кол. У тебя есть ещё?~ */ GOTO 45
  IF ~~ THEN REPLY #49252 /* ~Я обезвредил ловушки на пути в логово вампира.~ */ GOTO 46
  IF ~~ THEN REPLY #49253 /* ~Я вернусь, когда вампир будет уничтожен.~ */ GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #49248 /* ~О ради всего... держи. Постарайся не потерять его.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdstake",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #49249 /* ~Ты уверен, что обезвредил их все? Я не хочу рисковать и наткнуться на одну из них, которую ты пропустил. Теперь вампир безвреден. Просто найди его тело и вонзи ему кол.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.2
  SAY #49250 /* ~Тогда иди!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_123_status","global",2)
Global("bd_123_tsolak_dead","global",1)
~ THEN BEGIN 48 // from:
  SAY #43085 /* ~Какие новости?~ [BD43085] */
  IF ~  GlobalLT("bd_123_status","global",4)
~ THEN REPLY #43086 /* ~С Цолаком покончено. Больше он никого не убьет.~ */ GOTO 49
  IF ~  GlobalLT("bd_123_status","global",4)
~ THEN REPLY #43087 /* ~Мне бы хотелось поблагодарить тебя за помощь в убийстве Цолака. Хотелось, но я не могу, так как это произошло без твоего участия.~ */ GOTO 49
  IF ~  GlobalLT("bd_123_status","global",4)
!Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 50
  IF ~  GlobalLT("bd_123_status","global",4)
Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 54
  IF ~  GlobalLT("bd_123_status","global",4)
!Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 55
  IF ~  GlobalLT("bd_123_status","global",4)
Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43088 /* ~Я здесь за своей наградой.~ */ GOTO 56
  IF ~  Global("bd_123_status","global",4)
!Dead("bdikros")
Range("bdikros",20)
~ THEN REPLY #43089 /* ~Мне нечего сообщить. Прощай.~ */ EXTERN ~BDIKROS~ 20
  IF ~  Global("bd_123_status","global",4)
OR(2)
Dead("bdikros")
!Range("bdikros",20)
~ THEN REPLY #43089 /* ~Мне нечего сообщить. Прощай.~ */ GOTO 53
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.1
  SAY #43090 /* ~Мне кажется, убийство Цолака прошло без осложнений.~ */
  IF ~  !Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43091 /* ~Я искореняю зло всюду где встречаю его, и мало что меня может удержать.~ */ GOTO 50
  IF ~  Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43091 /* ~Я искореняю зло всюду где встречаю его, и мало что меня может удержать.~ */ GOTO 54
  IF ~  !Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43091 /* ~Я искореняю зло всюду где встречаю его, и мало что меня может удержать.~ */ GOTO 55
  IF ~  Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43091 /* ~Я искореняю зло всюду где встречаю его, и мало что меня может удержать.~ */ GOTO 56
  IF ~  !Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43092 /* ~С ними или без, но мы договаривались, что я получу за него награду.~ */ GOTO 50
  IF ~  Global("bd_123_takos","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43092 /* ~С ними или без, но мы договаривались, что я получу за него награду.~ */ GOTO 54
  IF ~  !Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43092 /* ~С ними или без, но мы договаривались, что я получу за него награду.~ */ GOTO 55
  IF ~  Global("bd_123_takos","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43092 /* ~С ними или без, но мы договаривались, что я получу за него награду.~ */ GOTO 56
  IF ~  Global("bd_123_shield_promise","global",1)
HasItem("bdshld02",Myself)
~ THEN REPLY #43093 /* ~Спасибо. А теперь дай мне щит, пожалуйста.~ */ GOTO 51
  IF ~  Global("bd_123_shield_promise","global",1)
!HasItem("bdshld02",Myself)
~ THEN REPLY #43093 /* ~Спасибо. А теперь дай мне щит, пожалуйста.~ */ GOTO 56
END

IF ~~ THEN BEGIN 50 // from: 8.0 48.2 49.0 49.4
  SAY #43094 /* ~Вот, возьми этот щит. Он принадлежал полурослику, гостиница которого сгорела к востоку отсюда. Верни его ему с моими извинениями.~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 49.8
  SAY #57256 /* ~Конечно. Вот, держи.~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 50.0 51.0 54.0
  SAY #43096 /* ~Возьми также это золото, пожалуйста. Пусть оно поможет в путешествиях.~ */
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43097 /* ~Спасибо. И удачи в путешествиях.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43098 /* ~Я никогда не отказываюсь от золота.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43099 /* ~Ничтожная сумма, но я возьму ее, тем не менее.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43097 /* ~Спасибо. И удачи в путешествиях.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43098 /* ~Я никогда не отказываюсь от золота.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #43099 /* ~Ничтожная сумма, но я возьму ее, тем не менее.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 48.7 52.0 52.1 52.2 52.3 52.4 52.5 55.0 55.1 55.2 55.3 55.4 55.5
  SAY #43100 /* ~До новых встреч.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from: 48.3 49.1 49.5
  SAY #46392 /* ~Вот, возьми этот щит. Это тот, о котором ты спрашивал, тот, который принадлежит полурослику. Верни его ему с моими извинениями.~ */
  IF ~~ THEN DO ~GiveItem("bdshld02",LastTalkedToBy)
~ GOTO 52
END

IF ~~ THEN BEGIN 55 // from: 48.4 49.2 49.6 57.0
  SAY #48419 /* ~Возьми это золото и мою благодарность. Пусть все боги, которыми ты дорожишь, охраняют тебя в твоих путешествиях.~ */
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61716,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48420 /* ~Благодарю. Тебе также удачи в твоих путешествиях.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48421 /* ~Я никогда не откажусь от золота.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN REPLY #48422 /* ~Это немного, но думаю, что этого будет достаточно.~ */ DO ~AddJournalEntry(61717,QUEST_DONE)
GiveGoldForce(250)
AddexperienceParty(9000)
SetGlobal("bd_123_status","global",4)
~ GOTO 53
END

IF ~~ THEN BEGIN 56 // from: 48.5 49.3 49.7 49.9
  SAY #49263 /* ~Ты, безусловно, заслуживаешь награды, я не могу с этим поспорить. К сожалению, щит, который я нашёл, пропал куда-то. Ты ведь ничего не знаешь об этом, правда?~ */
  IF ~~ THEN REPLY #49264 /* ~Я взял его. Он не принадлежал тебе.~ */ GOTO 57
  IF ~~ THEN REPLY #49265 /* ~Я понятия не имею, о чём ты говоришь.~ */ GOTO 57
  IF ~~ THEN REPLY #49266 /* ~Теперь щит принадлежит мне.~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1 56.2
  SAY #49267 /* ~Меня это не так сильно волнует. Вампир мёртв. Это всё, что имеет значение.~ */
  IF ~~ THEN GOTO 55
END
