// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVICONI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVICONI~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67448 /* ~Я не продержусь долго в этом месте без тебя. Когда дьявол умрет, я уйду с тобой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60583 /* ~Я покидаю тебя, <CHARNAME>.~ [BD60583] */
  IF ~~ THEN REPLY #60584 /* ~Тебе не нужно делать этого, Викония. Я вижу в тебе добродетель. Подавляя её, ты делаешь себе хуже.~ */ GOTO 3
  IF ~~ THEN REPLY #60585 /* ~Зачем ты делаешь это?~ */ GOTO 2
  IF ~~ THEN REPLY #60586 /* ~Ты совершаешь роковую ошибку.~ */ GOTO 5
  IF ~~ THEN REPLY #60587 /* ~Тогда ступай. Не пытайся изменить то, что беспокоит тебя, просто беги от этого. Я и не жду от тебя ничего более разумного.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #60588 /* ~Наши цели и методы их достижения слишком разные. Ты всегда стремишься к свету, а я же предпочитаю тьму. Если мы продолжим наш путь вместе, никто из нас не добьётся того, чего хочет. Поэтому я ухожу.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #60589 /* ~Ты видишь только то, что хочешь видеть. А я вижу вещи такими, какие они есть на самом деле. Чтобы счастливо жить во тьме, нужно слиться с ней, как делаю это я, иначе ты погибнешь. И я не позволю, чтобы ты или кто-то другой стал причиной моей гибели.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.3
  SAY #60590 /* ~Так предсказуемо... Ты будешь сражаться до последнего вздоха ради людишек, но всё ждёшь, как бы отделаться от дроу. Мне больно смотреть на тебя, <CHARNAME>. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #60591 /* ~Такую же роковую, как совершила, примкнув в твои ряды. Не стоило быть такой наивной и пытаться привести тебя к мудрости Шар, но ты дал мне надежду. Я никогда не прощу тебе этого. Счастливо оставаться.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66267 /* ~Только дурак захочет оставить кого-то с моими способностями в таком месте, как это.~ [BD66267] */
  IF ~~ THEN REPLY #66268 /* ~Возможно. Тем не менее, я хочу, чтобы ты остался здесь и дождался моего возвращения.~ */ GOTO 7
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("viconia")
~ THEN REPLY #66269 /* ~Иди ко входу в склеп. Я найду тебя там в ближайшее время.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 7
  IF ~~ THEN REPLY #66270 /* ~Я не дурак. Оставайся со мной.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #66271 /* ~Ладно. Но не заставляй меня ждать слишком долго.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #66272 /* ~Тогда всё в порядке. Давайте сделаем то, что должны, чтобы закончить эту авантюру.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 9 // from:
  SAY #50458 /* ~Ты хочешь, чтобы я ушла?~ [BD50458] */
  IF ~~ THEN REPLY #50459 /* ~На данный момент, Викония. Оставайся тут. Возможно, ты скоро мне понадобишься.~ */ GOTO 11
  IF ~  NextTriggerObject("ff_camp")
IsOverMe("viconia")
~ THEN REPLY #50460 /* ~Я ненавижу смотреть, как ты уходишь, поэтому уйду я. Оставайся в лагере, пока я не вернусь.~ */ GOTO 10
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("viconia")
~ THEN REPLY #50461 /* ~Я ненавижу смотреть, как ты уходишь, но я это переживу. Жди меня в лагере.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 10
  IF ~~ THEN REPLY #50462 /* ~Нет. Ты останешься тут. Я уйду.~ */ GOTO 10
  IF ~~ THEN REPLY #50463 /* ~Я хотел, но я передумал. Оставайся со мной.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.2 9.3
  SAY #50464 /* ~Считай, что тебе повезло, я терпеливая женщина, <CHARNAME>. Я останусь здесь... на время.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #50465 /* ~Вопрос, который тебе стоило бы задать, понадобишься ли ты мне. Хорошо. Иди по своим делам. Я останусь здесь... на время.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.4
  SAY #50466 /* ~Ты принял мудрое решение.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #65625 /* ~Не все мы будем праздновать так, как ты, о, «герой».~ [BD65625] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 16
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 14 // from:
  SAY #65639 /* ~Был только один способ, которым это могло закончиться. Весь свет содрогнётся перед тьмой Шар.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_viconia_join","global",2)
AreaCheck("bd0101")
~ THEN BEGIN 15 // from:
  SAY #49412 /* ~Сколько ещё нам нужно ждать? Толпа - штука сложная. Я слишком хорошо знаю, что может случиться, когда настроение идёт на спад.~ [BD49412] */
  IF ~~ THEN REPLY #35469 /* ~Викония? Викония ДеВир? Ты ли это?~ */ DO ~SetGlobal("BD_MDD010_BANTER","bd0101",5)
SetGlobal("bd_viconia_join","global",2)
~ EXTERN ~BDPFAUG~ 1
  IF ~~ THEN REPLY #35470 /* ~Приветствую. Я <CHARNAME>. А ты?..~ */ DO ~SetGlobal("BD_MDD010_BANTER","bd0101",5)
SetGlobal("bd_viconia_join","global",2)
~ GOTO 21
  IF ~~ THEN REPLY #35471 /* ~Я вас знаю, миледи?~ */ DO ~SetGlobal("BD_MDD010_BANTER","bd0101",5)
SetGlobal("bd_viconia_join","global",2)
~ GOTO 21
END

IF ~~ THEN BEGIN 16 // from:
  SAY #66703 /* ~«Наша» дроу? Я не принадлежу никому, Пфауг. И уж точно не тебе.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #35474 /* ~Рада тебя повстречать, <CHARNAME>. Давненько не виделись.~ */
  IF ~  Global("bd_was_in_party","locals",1)
~ THEN REPLY #35475 /* ~Мне жаль, что ты ушла после инцидента с Корлазом.~ */ GOTO 18
  IF ~  !Global("bd_was_in_party","locals",1)
~ THEN REPLY #60731 /* ~После того, как Саревок пал, я искал тебя. Что произошло?~ */ GOTO 18
  IF ~~ THEN REPLY #35477 /* ~Что ты здесь делаешь?~ */ EXTERN ~BDPFAUG~ 5
  IF ~~ THEN REPLY #65487 /* ~Я рад встрече. Но мне надо идти. Возможно, мы ещё поговорим позже.~ */ GOTO 22
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1
  SAY #35478 /* ~Я здесь по личным делам. Это всё, что тебе нужно знать.~ */
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #35479 /* ~Ты моя подруга, Викония. Мне хочется узнать, что происходит в твоей жизни.~ */ EXTERN ~BDDYNAHJ~ 37
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #35479 /* ~Ты моя подруга, Викония. Мне хочется узнать, что происходит в твоей жизни.~ */ EXTERN ~BDPFAUG~ 5
  IF ~~ THEN REPLY #35480 /* ~Что ты делаешь с этим отупевшим дворфом?~ */ EXTERN ~BDPFAUG~ 5
  IF ~~ THEN REPLY #35481 /* ~Ты заслуживаешь лучшей компании, чем этот дуэргар. Присоединяйся ко мне.~ */ EXTERN ~BDPFAUG~ 2
END

IF ~~ THEN BEGIN 19 // from:
  SAY #35507 /* ~Я уже говорила тебе, Пфауг — я не принадлежу никому.~ */
  IF ~~ THEN EXTERN ~BDPFAUG~ 3
END

IF ~~ THEN BEGIN 20 // from:
  SAY #35511 /* ~Я так не думаю. Вспомни, кому обязаны Врата Балдура, и что случилось с Саревоком. Пойдем, <CHARNAME>. Оставим этого иблиса дворфа барахтаться в собственной мерзости.~ [BD35511] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_join","global",3)
AddJournalEntry(59638,INFO)
JoinParty()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("bd_viconia_join","global",3)
AddJournalEntry(59639,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 15.1 15.2
  SAY #35515 /* ~Меня зовут Викония ДеВир. Обстоятельства привели меня к участию в походе против Каэлар, а также к сотрудничеству с этим дворфом.~ */
  IF ~~ THEN REPLY #35517 /* ~Викония! Узнаю тебя, но что ты здесь делаешь?~ */ EXTERN ~BDPFAUG~ 5
  IF ~~ THEN REPLY #35518 /* ~Приятно встретить тебя. Я так понимаю, ты примкнула к этому каравану?~ */ EXTERN ~BDPFAUG~ 5
  IF ~~ THEN REPLY #35519 /* ~Обстоятельства, должно быть, действительно странные. Ты заслуживаешь лучшей компании.~ */ GOTO 23
  IF ~~ THEN REPLY #65488 /* ~Возможно, мы встретимся по дороге позже. А сейчас мне пора идти.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 17.3 21.3 23.2
  SAY #35527 /* ~Я уверен, мы скоро снова поговорим, <CHARNAME>. Ведауст.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #35530 /* ~Это было предложение, <CHARNAME>?~ */
  IF ~~ THEN REPLY #35531 /* ~Только если ты его примешь.~ */ EXTERN ~BDPFAUG~ 2
  IF ~~ THEN REPLY #35532 /* ~Больше чем предложение. Ты заслуживаешь большего, чем эта мерзкая сточная крыса.~ */ EXTERN ~BDPFAUG~ 2
  IF ~~ THEN REPLY #65489 /* ~Я не могу взять тебя с собой прямо сейчас, но мы ещё увидимся, я уверен. А пока - береги себя.~ */ GOTO 22
END

IF ~  AreaCheck("bd0101")
OR(2)
Global("bd_viconia_join","global",1)
Global("bd_viconia_join","global",2)
GlobalLT("bd_plot","global",300)
~ THEN BEGIN 24 // from:
  SAY #42008 /* ~Тебе снова что-то нужно?~ [BD42008] */
  IF ~  Gender(Player1,MALE)
IsValidForPartyDialogue("safana")
~ THEN REPLY #42009 /* ~Всего лишь поговорить с тобой, дорогая леди.~ */ EXTERN ~BDSAFANJ~ 33
  IF ~  Gender(Player1,MALE)
!IsValidForPartyDialogue("safana")
~ THEN REPLY #42009 /* ~Всего лишь поговорить с тобой, дорогая леди.~ */ GOTO 25
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #42010 /* ~Я подумал<PRO_HIMHER>, что мы могли бы поговорить.~ */ GOTO 26
  IF ~~ THEN REPLY #42011 /* ~Ты заслуживаешь лучшей компании, чем дуэргар. Не согласишься ли ты присоединиться ко мне?~ */ GOTO 28
  IF ~~ THEN REPLY #42012 /* ~Мне от тебя ничего не нужно, дроу.~ */ GOTO 30
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #42013 /* ~Поболтать и ничего более? Я знаю, чего хотят от меня мужчины.~ [BD42013] */
  IF ~~ THEN REPLY #42014 /* ~Ты не знаешь, что от тебя хочет этот мужчина.~ */ GOTO 34
  IF ~~ THEN REPLY #42015 /* ~Мне ничего не нужно от тебя.~ */ GOTO 27
  IF ~~ THEN REPLY #42016 /* ~Ты слишком много думаешь о себе и слишком мало обо мне. Прощай.~ */ GOTO 32
END

IF ~~ THEN BEGIN 26 // from: 24.2
  SAY #42017 /* ~Нам не о чем разговаривать.~ [BD42017] */
  IF ~~ THEN REPLY #42018 /* ~Есть о чём. Я хочу, чтобы ты присоединилась ко мне.~ */ GOTO 28
  IF ~~ THEN REPLY #42019 /* ~Только не говори мне, что тебе больше нравится компания Хаммерласта, чем моя.~ */ GOTO 33
  IF ~~ THEN REPLY #42020 /* ~Как пожелаешь. Прощай.~ */ GOTO 32
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #42021 /* ~Мне ничего от тебя не надо.~ [BD42021] */
  IF ~~ THEN REPLY #42022 /* ~Сила не только внутри, она также исходит от тех, кто рядом с тобой... а не над тобой, как у Хаммерласта.~ */ GOTO 28
  IF ~~ THEN REPLY #42023 /* ~Дай мне шанс доказать, что ты ошибаешься. Присоединяйся ко мне.~ */ GOTO 28
  IF ~~ THEN REPLY #42024 /* ~Ну и наслаждайся компанией дуэргара, дроу. Вы заслуживаете друг друга.~ */ GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 24.3 26.0 27.0 27.1 33.0 34.0
  SAY #42026 /* ~Мне? Присоединиться к тебе? Это свело бы Пфауга с ума.~ [BD42026] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #66704 /* ~И свести его с ума. Мы уходим?~ [BD66704] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_join","global",3)
AddJournalEntry(59638,INFO)
JoinParty()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("bd_viconia_join","global",3)
AddJournalEntry(59639,INFO)
JoinParty()
~ EXIT
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("bd_viconia_join","global",3)
AddJournalEntry(59640,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 24.4 34.1
  SAY #42027 /* ~Тогда тебе повезло. Ты как раз получишь «ничего».~ [BD42027] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 27.2
  SAY #42028 /* ~Пфауг грубый, но честный в своих намерениях. Можешь сказать то же самое?~ [BD42028] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 25.2 26.2 33.1
  SAY #42029 /* ~Прощай.~ [BD42029] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 26.1
  SAY #42030 /* ~Не пытайся думать за меня. Тебе не понравится результат.~ [BD42030] */
  IF ~~ THEN REPLY #42031 /* ~Присоединяйся ко мне, и мне не придется угадывать твои мысли.~ */ GOTO 28
  IF ~~ THEN REPLY #42032 /* ~Как пожелаешь. Прощай.~ */ GOTO 32
  IF ~~ THEN REPLY #42033 /* ~Не приказывай мне. Тебе это понравится еще меньше.~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 25.0
  SAY #42034 /* ~Ух ты, и что он хочет?~ [BD42034] */
  IF ~~ THEN REPLY #42035 /* ~Как я уже говорил<PRO_HIMHER>: приятного общества. Оставь этого дворфа, и пусть он идет своей дурацкой дорогой, и присоединяйся ко мне.~ */ GOTO 28
  IF ~~ THEN REPLY #42036 /* ~Ничего. Я смотрю на тебя и ничего не вижу, ничего не чувствую — чего тут можно хотеть-то?~ */ GOTO 30
END

IF ~~ THEN BEGIN 35 // from: 33.2
  SAY #42037 /* ~Тогда проваливай. Я устала от твоего голоса.~ [BD42037] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_viconia_romanceactive","global",2)
~ THEN BEGIN 36 // from:
  SAY #53924 /* ~Я никогда не думала, что увижу тебя таким, аббил. Кровь на руках и страх в твоих глазах. Я думала, что ты умнее.~ [BD53924] */
  IF ~~ THEN REPLY #53925 /* ~Ты же не веришь, что я убил Ски Сильвершилд, не так ли?~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 37
  IF ~~ THEN REPLY #53926 /* ~Ты пришла сюда, чтобы насмехаться надо мной, или ты собираешься помочь мне выбраться отсюда?~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 44
  IF ~~ THEN REPLY #53927 /* ~У меня нет настроения на болтовню.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 46
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #53928 /* ~Почему нет? В твоей крови есть хаос. Это я понимаю. Девушка не была большой потерей для нас. Подходящая жертва.~ [BD53928] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53929 /* ~Ты монстр.~ */ GOTO 42
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53929 /* ~Ты монстр.~ */ GOTO 38
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53930 /* ~Я невиновен, Викония. Клянусь.~ */ GOTO 42
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53930 /* ~Я невиновен, Викония. Клянусь.~ */ GOTO 39
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53931 /* ~Ты пришла сюда, чтобы насмехаться надо мной, или ты собираешься помочь мне выбраться отсюда?~ */ GOTO 44
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53931 /* ~Ты пришла сюда, чтобы насмехаться надо мной, или ты собираешься помочь мне выбраться отсюда?~ */ GOTO 41
END

IF ~~ THEN BEGIN 38 // from: 37.1
  SAY #70305 /* ~Ты тот, кто томится в оболочке. И все же, хотя ты и называешь меня монстром, я освободил бы тебя из нее, если бы смог.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 39 // from: 37.3 45.1
  SAY #70306 /* ~Ты говоришь, что это имеет значение. Невинный, виновный, оно не делает различий в этом мире. Заслужил ли ты бремя, которое наложено на тебя? Я считаю что нет.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 40 // from: 41.0 47.1
  SAY #70307 /* ~Ты запутался в паутине, из которой тебе не выбраться. Я сыт по горло подобным и не стану помогать тебе в этом.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 41 // from: 37.5
  SAY #70308 /* ~Алас, я не могу.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 42 // from: 37.0 37.2
  SAY #53932 /* ~Ты говоришь это мне? Ты тот, кто держал нож в теле молодой девочки, пока она не обмякла, и кровь её не потекла по твоей руке?~ [BD53932] */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #53933 /* ~Ты можешь заявлять о своей невиновности, но... среди нас нет невиновных. Ты - в последнюю очередь.~ [BD53933] */
  IF ~~ THEN REPLY #53934 /* ~Ты пришла сюда, чтобы насмехаться надо мной, или ты собираешься помочь мне выбраться отсюда?~ */ GOTO 44
  IF ~~ THEN REPLY #53935 /* ~Я не могу поверить, что ты думаешь обо мне так, Викония.~ */ GOTO 47
  IF ~~ THEN REPLY #53936 /* ~Если так ты думаешь, тогда уходи.~ */ GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 36.1 37.4 43.0
  SAY #53937 /* ~Увы, я не могу. Я хотела бы помочь тебе, убийце или нет. Ты спас меня раньше, и я верну тебе должок.~ [BD53937] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 38.0 44.0
  SAY #53938 /* ~Но если меня поймают, я буду казнена без всякого сожаления со стороны скотин, которые управляют этим городом. В моей жизни достаточно угроз. Я не могу связать её с жизнью убийственного отпрыска Баала.~ [BD53938] */
  IF ~~ THEN REPLY #53940 /* ~Ну, тогда прощай.~ */ GOTO 46
  IF ~~ THEN REPLY #53939 /* ~Ты не можешь оставить меня так. Я невиновен, говорю тебе! Я НЕВИНОВЕН!~ */ GOTO 39
  IF ~~ THEN REPLY #53941 /* ~Я не могу поверить, что ты думаешь обо мне так, Викония.~ */ GOTO 47
END

IF ~~ THEN BEGIN 46 // from: 36.2 40.0 43.2 45.0
  SAY #53942 /* ~Прощай, <CHARNAME>. Я могла бы называть тебя другом. Возможно, однажды наши пути снова пересекутся.~ [BD53942] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 39.0 43.1 45.2
  SAY #53943 /* ~Но ты ПОВЕРИШЬ в это. Один в своей камере до последнего своего дня, ты поверишь в это. У тебя не будет выбора.~ [BD53943] */
  IF ~~ THEN GOTO 48
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 40
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #53944 /* ~Теперь прощай, <CHARNAME>. Я могла бы называть тебя другом. Возможно, однажды наши пути снова пересекутся.~ [BD53944] */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 49 // from:
  SAY #66273 /* ~Что я могу для тебя сделать?~ [BD66273] */
  IF ~~ THEN REPLY #66274 /* ~Я хочу, чтобы ты присоединился ко мне.~ */ GOTO 51
  IF ~~ THEN REPLY #66275 /* ~Много вещей, но ничего такого, что мне нужно сейчас. Продолжай ждать.~ */ GOTO 50
  IF ~~ THEN REPLY #66276 /* ~Ничего в данный момент. Будь здесь.~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.1 49.2
  SAY #66277 /* ~У меня не так много вариантов, чтобы делать что-то другое в этом месте, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 49.0
  SAY #66278 /* ~Возможно, ты не так глуп, как я думал. Отлично.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalLT("bd_viconia_join","global",2)
~ THEN BEGIN 52 // from:
  SAY #65880 /* ~Ты что-то хочешь, <PRO_RACE>?~ [BD65880] */
  IF ~  BeenInParty("viconia")
~ THEN REPLY #65881 /* ~Что привело тебя сюда, Викония ДеВир?~ */ DO ~SetGlobal("bd_viconia_join","global",3)
~ GOTO 53
  IF ~  !BeenInParty("viconia")
~ THEN REPLY #65882 /* ~Как тебя зовут, дроу?~ */ DO ~SetGlobal("bd_viconia_join","global",3)
~ GOTO 57
  IF ~~ THEN REPLY #65883 /* ~Священница. Ты можешь помочь мне?~ */ DO ~SetGlobal("bd_viconia_join","global",3)
~ GOTO 61
  IF ~~ THEN REPLY #65884 /* ~Ничего.~ */ DO ~SetGlobal("bd_viconia_join","global",3)
~ GOTO 62
END

IF ~~ THEN BEGIN 53 // from: 52.0 58.0
  SAY #65885 /* ~То же, что приводило меня в большинство других мест в последнее время: самосохранение. Пламенный Кулак предложил щедрые условия тем, кто будет сражаться с Сияющей Леди - даже преступникам, таким как этот дуэргар.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #65886 /* ~Мой вид плохо воспринимают обитатели поверхности. Если я хочу продолжать жить во Вратах Балдура, то иметь поддержку Кулака очень полезно.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #65887 /* ~А ты? Почему ты ввязался в эту авантюру?~ */
  IF ~~ THEN REPLY #65888 /* ~Это длинная история. Присоединяйся ко мне, и я тебе её расскажу.~ */ GOTO 56
  IF ~~ THEN REPLY #65889 /* ~Из-за мести. Хочешь помочь мне её осуществить?~ */ GOTO 56
  IF ~~ THEN REPLY #65890 /* ~Это героическая история, но я не хочу делиться ею с такими, как ты.~ */ GOTO 62
END

IF ~~ THEN BEGIN 56 // from: 55.0 55.1 61.0
  SAY #65891 /* ~Охотно. Лишь бы быть подальше от этого убогого дварфа. Пойдём быстрее, пока он не понял, что происходит.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 52.1
  SAY #65892 /* ~Я Викония из дома ДеВир, я служу Ночной Певунье, Шар.~ */
  IF ~~ THEN REPLY #65893 /* ~Как могла дроу, поклонница богини тьмы, не меньше, присоединиться к походу Пламенного Кулака?~ */ GOTO 58
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65894 /* ~Неужели Совет в таком отчаянии, что теперь они обращаются к таким злодеям?~ */ EXTERN ~BDCORWIJ~ 334
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65894 /* ~Неужели Совет в таком отчаянии, что теперь они обращаются к таким злодеям?~ */ GOTO 59
  IF ~~ THEN REPLY #65895 /* ~Приятно познакомиться. Возможно, мы ещё поговорим.~ */ GOTO 60
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #65896 /* ~Ты хочешь знать, что привело меня сюда?~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 59 // from: 57.2
  SAY #65898 /* ~Если рассказы о тебе хоть немного правдивы, <CHARNAME>, ты вряд ли можешь судить меня за характер. Внутри тебя тьма - такая, что видна любому, у кого есть глаза.~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 57.3 59.0 61.2
  SAY #65899 /* ~Если Шар пожелает, то так и будет. А до тех пор, прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from: 52.2
  SAY #65900 /* ~Да, я могу. Я священница Ночной Певуньи, Шар.~ */
  IF ~~ THEN REPLY #65901 /* ~Тогда присоединяйся ко мне.~ */ GOTO 56
  IF ~~ THEN REPLY #65902 /* ~Я не хочу испортить свою репутацию, взяв тебя в группу.~ */ GOTO 62
  IF ~~ THEN REPLY #65903 /* ~Подожди меня здесь. Мне надо тщательно обдумать этот вопрос. Если ты мне понадобишься, мы поговорим снова.~ */ GOTO 60
END

IF ~~ THEN BEGIN 62 // from: 52.3 55.2 61.1
  SAY #65904 /* ~Тогда я не вижу смысла тратить на тебя время. Уходи.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 63 // from:
  SAY #50426 /* ~<CHARNAME>. Чем обязана... давай назовём это удовольствием.~ [BD50426] */
  IF ~~ THEN REPLY #50427 /* ~Я нуждаюсь в твоих талантах, Викония ДеВир. Присоединяйся ко мне.~ */ GOTO 64
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #50428 /* ~Это, именно, то, как я бы назвал это, миледи.~ */ GOTO 65
  IF ~~ THEN REPLY #50429 /* ~Ты обижаешь меня. Как бы ты назвала это, если не удовольствием?~ */ GOTO 66
  IF ~~ THEN REPLY #50430 /* ~Твои таланты пропадают попусту тут. Им найдётся лучше применение... и ты получишь больше от этого выгоды... если присоединишься ко мне.~ */ GOTO 68
END

IF ~~ THEN BEGIN 64 // from: 63.0 65.0 68.2
  SAY #50431 /* ~Твоё понимание очевидного впечатляет. Хорошо. Я присоединюсь к тебе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 63.1
  SAY #50432 /* ~Называй это, как хочешь. Но ты не ответил на мой вопрос.~ */
  IF ~~ THEN REPLY #50433 /* ~Мне бы не помешала женщина с твоими талантами на моей стороне.~ */ GOTO 64
  IF ~~ THEN REPLY #50434 /* ~Как бы ты тогда хотела, чтобы я называл это, если не удовольствием?~ */ GOTO 66
  IF ~~ THEN REPLY #50435 /* ~И не собираюсь. Прощай.~ */ GOTO 72
END

IF ~~ THEN BEGIN 66 // from: 63.2 65.1
  SAY #50436 /* ~Лично я буду называть тебя всё более раздражающим. Чего ты хочешь?~ */
  IF ~~ THEN REPLY #50437 /* ~Тебя, Викония. Я хочу, чтобы ты присоединилась ко мне.~ */ GOTO 67
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #50438 /* ~Чего ты предлагаешь?~ */ GOTO 73
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #50438 /* ~Чего ты предлагаешь?~ */ GOTO 74
  IF ~~ THEN REPLY #50439 /* ~Мне от тебя ничего не нужно.~ */ GOTO 71
END

IF ~~ THEN BEGIN 67 // from: 66.0 68.0 69.0
  SAY #50440 /* ~Мудрое решение. Не знаю, насколько мудрое для меня, чтобы согласиться с этим предложением... но я принимаю его, по крайней мере, на данный момент.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 63.3 74.0
  SAY #50441 /* ~Ты хочешь, чтобы я присоединилась к тебе?~ */
  IF ~~ THEN REPLY #50442 /* ~Именно это я и сказал.~ */ GOTO 67
  IF ~~ THEN REPLY #50443 /* ~Если бы я попросил тебя присоединиться ко мне, согласилась бы ты?~ */ GOTO 69
  IF ~~ THEN REPLY #50444 /* ~Конечно. Кто бы не стал?~ */ GOTO 64
  IF ~~ THEN REPLY #50445 /* ~Мне от тебя ничего не надо, дроу.~ */ GOTO 71
END

IF ~~ THEN BEGIN 69 // from: 68.1
  SAY #50446 /* ~Есть один верный способ узнать.~ */
  IF ~~ THEN REPLY #50447 /* ~Что ж, замечательно. Я хочу, чтобы ты была в моей компании..~ */ GOTO 67
  IF ~~ THEN REPLY #50448 /* ~Я буду иметь это в виду.~ */ GOTO 70
  IF ~~ THEN REPLY #50449 /* ~Когда ты закончишь играть в свои игры, дайте мне знать. А пока, всего хорошего.~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 69.1
  SAY #50450 /* ~Ты уверен, что у тебя есть на это способности? Но зачем я спрашиваю, когда я и так знаю ответ. Желаю приятного времяпровождения, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 66.3 68.3 74.2
  SAY #50451 /* ~Тогда ты это и получишь от меня от всего сердца. Хорошего времяпровождения.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 65.2 69.2 74.1
  SAY #50452 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 73 // from: 66.1
  SAY #50453 /* ~Тебе? Я ничего не предлагаю. Прощай, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from: 66.2
  SAY #50454 /* ~Не играй со мной в игры.~ */
  IF ~~ THEN REPLY #50455 /* ~Очень хорошо. Я бы хотел, чтобы ты присоединилась ко мне. Я нуждаюсь в твоих способностях.~ */ GOTO 68
  IF ~~ THEN REPLY #50456 /* ~Ты не хочешь играть со мной? Обидно. Прощай, Викония.~ */ GOTO 72
  IF ~~ THEN REPLY #50457 /* ~По правде говоря, у тебя нет ничего, что я хочу.~ */ GOTO 71
END
