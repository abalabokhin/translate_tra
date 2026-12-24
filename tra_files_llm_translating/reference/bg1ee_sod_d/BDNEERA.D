// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNEERA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNEERA~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67447 /* ~Давайте сделаем это!~ */
  IF ~~ THEN DO ~SetGlobal("bd_neera_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #36602 /* ~Эй! Нам надо поговорить. У меня было всё, ради чего стоило держаться, но я больше не могу!~ [BD36602] */
  IF ~~ THEN REPLY #36603 /* ~Что случилось, Нира?~ */ GOTO 3
  IF ~~ THEN REPLY #36604 /* ~«Пока не можешь». А не «вообще не можешь». Тебе ПОКА тяжело держаться.~ */ GOTO 2
  IF ~  !Race(Player1,HALF_ELF)
~ THEN REPLY #36605 /* ~У меня не хватает терпения выслушивать твое нытье, полуэльфийка.~ */ GOTO 7
  IF ~  Race(Player1,HALF_ELF)
~ THEN REPLY #36606 /* ~У меня не хватает терпения выслушивать твое нытье.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #36607 /* ~Не пытайся сменить тему. То, что со мной происходит, это серьезно.~ [BD36607] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 7.0
  SAY #36608 /* ~То, что с тобой творится в последнее время — это всё не хорошо.~ [BD36608] */
  IF ~~ THEN REPLY #36609 /* ~Прости, что разочаровываю тебя.~ */ GOTO 4
  IF ~~ THEN REPLY #36610 /* ~От тебя это прозвучало как-то зловеще...~ */ GOTO 9
  IF ~~ THEN REPLY #36611 /* ~Если тебе это не нравится — уходи. Я не собираюсь менять свой подход к делу, чтобы угодить твоей прихоти.~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #36612 /* ~Я РАЗОЧАРОВАНА, <CHARNAME>. У тебя столько возможностей, а ты тратишь силы... на это.~ [BD36612] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 8.0 9.0
  SAY #36613 /* ~Найди меня, когда разберешься в себе. Уверена, ты справишься с этим.~ [BD36613] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #36614 /* ~Береги себя, <CHARNAME>.~ [BD36614] */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2 1.3
  SAY #36615 /* ~Видишь, вот именно с этим у меня и проблемы!~ [BD36615] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 3.2
  SAY #36616 /* ~Замечательно. Я ухожу.~ [BD36616] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 3.1
  SAY #36617 /* ~Как есть, так и звучит. Я не могу быть с тобой, по крайней мере, пока это происходит.~ [BD36617] */
  IF ~~ THEN GOTO 5
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #66340 /* ~О, ну давай! Ты же не собираешься бросить меня в этой вонючей дыре, не так ли?~ */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("neera")
~ THEN REPLY #66341 /* ~Все будет хорошо, Нира. Жди меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 11
  IF ~~ THEN REPLY #66342 /* ~Оставайся здесь и жди моего возвращения.~ */ GOTO 11
  IF ~~ THEN REPLY #66343 /* ~Нет. Можешь пока остаться со мной.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1
  SAY #66344 /* ~И пропустить всю пыль, паутину и насилие? Ладно. Если надо, то надо. Увидимся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.2
  SAY #66346 /* ~Оцени это!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 13 // from:
  SAY #36618 /* ~Ты больше не хочешь, чтобы я была рядом, <CHARNAME>?~ [BD36618] */
  IF ~~ THEN REPLY #36619 /* ~Ничего личного, Нира. Я просто делаю то, что будет лучше для всех.~ */ GOTO 14
  IF ~  GlobalLT("bd_neera_plot","global",20)
~ THEN REPLY #36620 /* ~Меня уже достали твои вопли на того, кого здесь нет.~ */ GOTO 16
  IF ~~ THEN REPLY #36621 /* ~Я не хочу видеть тебя рядом с собой.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #36622 /* ~Как скажешь.~ [BD36622] */
  IF ~~ THEN REPLY #36623 /* ~Побудь здесь. Я вернусь за тобой, если передумаю.~ */ GOTO 15
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("neera")
~ THEN REPLY #36624 /* ~Иди в лагерь. Там ты будешь в безопасности.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 16.0 16.1 17.0 17.1
  SAY #36625 /* ~Как хочешь...~ [BD36625] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #36626 /* ~Понимаю.~ [BD36626] */
  IF ~~ THEN REPLY #36627 /* ~Побудь здесь. Я вернусь за тобой, если передумаю.~ */ GOTO 15
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("neera")
~ THEN REPLY #36628 /* ~Иди в лагерь. Там ты будешь в безопасности.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 17 // from: 13.2
  SAY #36629 /* ~Ну и ну, спасибо.~ */
  IF ~~ THEN REPLY #36630 /* ~Побудь здесь. Я вернусь за тобой, если передумаю.~ */ GOTO 15
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("neera")
~ THEN REPLY #36631 /* ~Иди в лагерь. Там ты будешь в безопасности.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 15
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 18 // from:
  SAY #36632 /* ~Эй, <CHARNAME>.~ [BD36632] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_neera_plot","global",0)
AreaCheck("bd3000")
~ THEN BEGIN 19 // from:
  SAY #58455 /* ~Эй, как дела?~ */
  IF ~~ THEN REPLY #58456 /* ~Нира. Не ожидал тебя здесь увидеть.~ */ DO ~SetGlobal("bd_neera_plot","global",1)
~ GOTO 21
  IF ~~ THEN REPLY #58457 /* ~Дела идут, несмотря на все мои усилия.~ */ DO ~SetGlobal("bd_neera_plot","global",1)
~ GOTO 24
  IF ~~ THEN REPLY #58458 /* ~Что ты тут делаешь, эльфийка?~ */ DO ~SetGlobal("bd_neera_plot","global",1)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.2
  SAY #58459 /* ~Полуэльфийка. Я полуэльфийка.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 19.0 20.0 24.0
  SAY #58460 /* ~В Бриджфорте мне почти нечего терять. Я слышала от людей, кто в этом разразбирается, что Каэлар юридически лишили прав всей собственности во Вратах Балдура, что мне удобно. У меня там с этим были проблемы однажды, раз пять или шесть. На удивление легковоспламеняющийся город, эти Врата Балдура...~ */
  IF ~  Dead("bdrayphu")
~ THEN REPLY #58461 /* ~Я рад, что ты решила направить свои усилия против Каэлар. Возможно, ты хочешь пойти со мной? Я мог бы использовать кое-что из твоих сил, хотя они и непредсказуемы.~ */ GOTO 22
  IF ~  !Dead("bdrayphu")
~ THEN REPLY #58461 /* ~Я рад, что ты решила направить свои усилия против Каэлар. Возможно, ты хочешь пойти со мной? Я мог бы использовать кое-что из твоих сил, хотя они и непредсказуемы.~ */ GOTO 23
  IF ~  !Dead("bdrayphu")
~ THEN REPLY #58462 /* ~Мне об этом не докладывали, но, я думаю, тебе лучше знать. Эй, почему бы тебе не оставить паладина и не присоединиться ко мне?~ */ GOTO 23
  IF ~  Dead("bdrayphu")
~ THEN REPLY #58463 /* ~Неужели? Расскажи мне подробнее. Серьёзно, присоединяйся ко мне. У нас будет хорошая компания... и какой-нибудь резерв, если что-то пойдёт не так.~ */ GOTO 22
  IF ~~ THEN REPLY #58464 /* ~Ты не можешь контролировать свою силу. Ты не должна была приходить сюда. Ты - опасность для всех нас.~ */ GOTO 25
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.3
  SAY #58465 /* ~Считай меня принятой!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.1 21.2
  SAY #58466 /* ~Считай меня зачисленной... если мне придется выслушивать ещё одну отповедь паладина я, я, я... я не знаю, что я буду делать. Что-то прискорбное, судя по мне. <CHARNAME>, забери меня отсюда.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 19.1
  SAY #58467 /* ~Да, события будут это делать. Происходить - это единственная вещь, которую они умеют, правда.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 25 // from: 21.4
  SAY #58468 /* ~Хорошо-о-о... Думаю, что этот разговор уже не может закончится лучше, чем сейчас, так что я просто позволю тебе уйти, да? Да, да, я так и сделаю. Всего тебе хорошего.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_neera_plot","global",0)
GlobalGT("bd_plot","global",249)
AreaCheck("bd2100")
~ THEN BEGIN 26 // from:
  SAY #42441 /* ~ЧТО? Э-э, в смысле... привет! Привет!~ [BD36431] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",1)
~ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #42442 /* ~Погоди-ка. Я узнаю этот голос... НЕТ, НЕ ТВОЙ, А НОВЕНЬКИЙ... твой.~ [BD42442] */
  IF ~~ THEN REPLY #42443 /* ~Ты не помнишь меня? <CHARNAME>? Вместе мы нашли того необузданного мага, которого ты искал<PRO_HIMHER>...~ */ GOTO 28
  IF ~~ THEN REPLY #42444 /* ~Я тебя знаю?~ */ GOTO 32
  IF ~~ THEN REPLY #42445 /* ~Это мне должно польстить? Я <CHARNAME>. Кто же меня узнал?~ */ GOTO 30
  IF ~~ THEN REPLY #42446 /* ~Я тебе не верю. И не начинай. ~ */ GOTO 36
END

IF ~~ THEN BEGIN 28 // from: 27.0 32.1 32.2
  SAY #42447 /* ~Адой. Не произноси это имя. Знаю, я сама произнесла его, не ты. Хотела бы я никогда не произносить его, да и тебе не советую.~ [BD36440] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #42448 /* ~Тише! Я тут пытаюсь поговорить с моим другом. Так о чем это я? Ах да, Адой. Его дух преследует меня. Тебя когда-нибудь преследовал тот, кто еще не мертв? Ну, если нет, то он как раз делает то, что называлось бы преследованием, если он был бы мертвым.~ [BD36441] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 27.2
  SAY #42449 /* ~Нира. Я волшебница. Тише, Адой! Я тут пытаюсь поговорить... <CHARNAME>... тебя когда-нибудь преследовал тот, кто еще не мертв? Я знаю, что за тобой может охотиться не охотник, но...~ [BD36442] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.0 30.0 38.0
  SAY #42451 /* ~Да, мы говорим о тебе, и ты, отнюдь, не упрощаешь это дело. Так что, помолчи. ПОМОЛЧИ!.. Ты же не можешь его слышать, ведь так, <CHARNAME>?~ [BD36447] */
  IF ~~ THEN REPLY #42452 /* ~Нет.~ */ GOTO 39
  IF ~~ THEN REPLY #60749 /* ~Всё, что я слышу - это то, как ты ругаешь себя.~ */ GOTO 39
  IF ~~ THEN REPLY #60750 /* ~Оставляю тебя наедине с твоим скрипучим голосом.~ */ GOTO 36
END

IF ~~ THEN BEGIN 32 // from: 27.1
  SAY #42453 /* ~Да, мы знакомы! Нира, помнишь?~ [BD36449] */
  IF ~~ THEN REPLY #42454 /* ~Нира, мне бы пригодилась твоя помощь. Хочешь присоединиться ко мне?~ */ GOTO 37
  IF ~  !Kit(Player1,WILDMAGE)
~ THEN REPLY #42455 /* ~Ох, точно. Необузданная волшебница. Мы вместе искали того, кто, как ты думала, поможет тебе...~ */ GOTO 28
  IF ~  Kit(Player1,WILDMAGE)
~ THEN REPLY #42456 /* ~Точно, точно. Ты тоже необузданный маг. Мы искали того, кто, как ты думала, сможет тебе помочь.~ */ GOTO 28
  IF ~~ THEN REPLY #42457 /* ~Нет. Но в любом случае пошли со мной. Это может помочь мне вспомнить. ~ */ GOTO 37
  IF ~~ THEN REPLY #42458 /* ~Нет. И не думаю, что собираюсь начинать.~ */ GOTO 36
END

IF ~~ THEN BEGIN 33 // from: 37.1
  SAY #42480 /* ~Правда? Это так, так замечательно!~ [BD36479] */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 50.0
  SAY #42462 /* ~Это мне по силам.~ */
  IF ~~ THEN DO ~AddJournalEntry(59742,INFO)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 45.3 49.1 50.1
  SAY #42463 /* ~Ага, хорошо.~ */
  IF ~~ THEN DO ~AddJournalEntry(59742,INFO)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 27.3 31.2 32.4 33.0 39.1
  SAY #71128 /* ~Послушай, ты должен помочь мне, ПОЖАЛУЙСТА. Адой у меня в голове, и это сводит меня с ума! Мне нужны ингредиенты для зелья, чтобы избавиться от него. У меня есть мертвая вода из-под Боарескирского моста, мне осталось найти только лапу семиногого паука.~ */
  IF ~~ THEN GOTO 43
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 1
END

IF ~~ THEN BEGIN 37 // from: 32.0 32.3
  SAY #42464 /* ~Это мне по силам. Тише! Я тут пытаюсь поговорить с <CHARNAME>. Так о чём это я?~ */
  IF ~~ THEN REPLY #42465 /* ~Даже не знаю. С кем ты разговариваешь?~ */ GOTO 38
  IF ~~ THEN REPLY #42466 /* ~О Бриджфорте, но битва закончилась. Ты свободна.~ */ GOTO 33
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #42467 /* ~Адой. Его дух преследует меня. Тебя когда-нибудь преследовал тот, кто еще не мертв? Ну, если нет, то он как раз делает то, что называлось бы преследованием, если он был бы мертвым.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 39 // from: 31.0 31.1
  SAY #42471 /* ~Я пытаюсь найти ингредиенты для... эй, я тут РАЗГОВАРИВАЮ... для зелья, которое заставит его ЗАТКНУТЬСЯ РАДИ ВСЕГО СВЯТОГО! ~ [BD36470] */
  IF ~~ THEN REPLY #42472 /* ~Чего тебе не хватает?~ */ DO ~SetGlobal("bd_neera_plot","global",5)
AddJournalEntry(59542,QUEST)
~ GOTO 41
  IF ~~ THEN REPLY #42473 /* ~Я не стану соперничать с теми, кто борется за твое внимание. Недалеко отсюда есть лагерь Пламенного Кулака. Возможно, кто-то сможет тебе помочь там.~ */ GOTO 36
END

IF ~~ THEN BEGIN 40 // from:
  SAY #42474 /* ~Ага, хорошо. Ниже уже падать некуда, верно? ДА, Я ЗНАЮ, АДОЙ, ЭТО ПРОСТО ТАКОЕ ВЫРАЖЕНИЕ! БЛИН!~ */
  IF ~~ THEN DO ~AddJournalEntry(59742,INFO)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.0
  SAY #42475 /* ~Давай посмотрим. Мертвая вода из-под Моста Боарескира уже есть. Значит нужна нога семиногого паука.~ [BD36474] */
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #42476 /* ~Понятия не имею, где нам ее искать.~ */ GOTO 43
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #42476 /* ~Понятия не имею, где нам ее искать.~ */ EXTERN ~BDVOGHIJ~ 1
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #42477 /* ~У меня есть нога семиногого паука. Не понимаю зачем таскаю ее с собой. Вот, сделай одолжение, забирай.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 42
  IF ~  !PartyHasItem("bdspider")
Global("bd_found_spider_cave","global",1)
~ THEN REPLY #42478 /* ~Недалеко отсюда есть логово гигантских пауков. Твоя столь желанная нога может быть у одного из его обитателей.~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.2 41.3
  SAY #42480 /* ~Правда? Это так, так замечательно!~ [BD36479] */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 36.0 41.0 42.0
  SAY #42481 /* ~Мне также нужно перо из крыла планетара, немного белладонны, зелье восприятия и сок одной репы.~ [BD36482] */
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #42482 /* ~У меня есть перо планетара. ~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
~ GOTO 45
  IF ~  IsValidForPartyDialogue("SAFANA")
PartyHasItem("potn39")
~ THEN REPLY #42483 /* ~Мне удалось найти зелье восприятия.~ */ EXTERN ~BDSAFANJ~ 51
  IF ~  !IsValidForPartyDialogue("SAFANA")
PartyHasItem("potn39")
~ THEN REPLY #42483 /* ~Мне удалось найти зелье восприятия.~ */ GOTO 47
  IF ~  PartyHasItem("bdfeath")
PartyHasItem("potn39")
~ THEN REPLY #42486 /* ~У меня есть перо и зелье... Можешь забирать.~ */ GOTO 49
  IF ~~ THEN REPLY #42487 /* ~У меня пока нет ничего из твоего списка, но ты можешь пойти со мной и мы найдем всё вместе. Обещаю.~ */ GOTO 44
  IF ~~ THEN REPLY #42488 /* ~У меня нет ни одной из этих вещей. Но я буду посматривать по сторонам.~ */ GOTO 50
END

IF ~~ THEN BEGIN 44 // from: 43.4 45.0 45.1 45.2 47.0 49.0
  SAY #42489 /* ~Правда? Отлично. Я с тобой.~ [BD36490] */
  IF ~~ THEN DO ~AddJournalEntry(59741,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.0 47.1 48.0
  SAY #42490 /* ~Надеюсь, я не слишком забегаю вперед, но по-моему я люблю тебя.~ [BD36491] */
  IF ~  Global("bd_gave_neera_item","bd2100",1)
~ THEN REPLY #42491 /* ~Идем со мной и вместе мы найдем оставшиеся ингредиенты. Обещаю.~ */ GOTO 44
  IF ~  Global("bd_gave_neera_item","bd2100",0)
~ THEN REPLY #42492 /* ~Идем со мной и вместе мы найдем все ингредиенты, которые тебе нужны. Обещаю.~ */ GOTO 44
  IF ~~ THEN REPLY #42493 /* ~Пойдем. У нас много дел.~ */ GOTO 44
  IF ~~ THEN REPLY #42494 /* ~Недалеко отсюда есть лагерь Пламенного Кулака. Возможно, ты сможешь найти ряд других ингредиентов там.~ */ GOTO 35
END

IF ~~ THEN BEGIN 46 // from:
  SAY #42496 /* ~Вообще-то я полуэльфийка, дамочка. И поверь, в моей голове сейчас хватает раздражающих голосов, так что не стоит добавлять туда еще твой.~ [BD36497] */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 43.2 46.0
  SAY #42497 /* ~Ты дашь мне зелье, <CHARNAME>?~ [BD36498] */
  IF ~~ THEN REPLY #42498 /* ~Идем со мной, и вместе мы найдем все ингредиенты, которые тебе нужны. Обещаю.~ */ GOTO 44
  IF ~~ THEN REPLY #42499 /* ~Конечно.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59552,QUEST)
~ GOTO 45
  IF ~~ THEN REPLY #42500 /* ~Отдам за 100 золотых.~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.2
  SAY #42501 /* ~По рукам. Отдавай зелье.~ */
  IF ~~ THEN DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
GiveGoldForce(100)
AddJournalEntry(59552,QUEST)
~ GOTO 45
END

IF ~~ THEN BEGIN 49 // from: 43.3
  SAY #42502 /* ~Они мне нужны. Они — моя лучшая возможность вышвырнуть Адоя из моей головы... О ДА, Я СОБИРАЮСЬ ВЫШВЫРНУТЬ ТЕБЯ ИЗ МОЕЙ ГОЛОВЫ! И ЭТОТ МОМЕНТ НЕ ЗА ГОРАМИ, ПОВЕРЬ МНЕ!~ [BD42502] */
  IF ~~ THEN REPLY #42503 /* ~Вот, возьми перо и зелье. Идем со мной, и я помогу тебе найти недостающие ингредиенты.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
DestroyItem("potn39")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 44
  IF ~~ THEN REPLY #42504 /* ~Вот перо и зелье. Недалеко отсюда есть лагерь Пламенного Кулака. Возможно, ты сможешь найти ряд других ингредиентов там.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
DestroyItem("potn39")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 35
END

IF ~~ THEN BEGIN 50 // from: 43.5
  SAY #42505 /* ~Ох, знаю, что это было непросто. Спасибо.~ [BD36506] */
  IF ~~ THEN REPLY #42506 /* ~Недалеко отсюда есть лагерь Пламенного Кулака... Немного удобнее, чем в этой камере... но только чуть-чуть. Жди меня там, пока я не вернусь.~ */ GOTO 34
  IF ~~ THEN REPLY #42507 /* ~Возможно, ты мне понадобишься в ближайшие дни. Жди меня в лагере Пламенного Кулака внизу по дороге.~ */ GOTO 35
END

IF ~  Global("bd_neera_plot","global",0)
GlobalLT("bd_plot","global",250)
AreaCheck("bd2100")
~ THEN BEGIN 51 // from:
  SAY #36431 /* ~ЧТО?!~ [BD36431] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",1)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #36432 /* ~О, в смысле... привет! Привет!~ [BD36432] */
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36433 /* ~Привет.~ */ GOTO 53
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36433 /* ~Привет.~ */ EXTERN ~BDKHALIJ~ 23
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #36435 /* ~Погоди-ка. Я знаю этот голос... НЕТ, НЕ ТВОЙ, А НОВЕНЬКИЙ... твой.~ */
  IF ~~ THEN REPLY #36436 /* ~Конечно же ты знаешь меня. <CHARNAME>. Ты помогла мне разобраться с железным кризисом...~ */ GOTO 82
  IF ~~ THEN REPLY #36437 /* ~Ты не помнишь меня? <CHARNAME>? Вместе мы нашли того необузданного мага, которого ты искала...~ */ GOTO 54
  IF ~~ THEN REPLY #43920 /* ~Я тебя знаю?~ */ GOTO 59
  IF ~~ THEN REPLY #36438 /* ~Ты можешь узнать, если хочешь. Я <CHARNAME>. А ты?..~ */ GOTO 56
  IF ~~ THEN REPLY #36439 /* ~Я тебе не верю. И не начинай. Там, недалеко, лагерь Пламенного Кулака. Я найду тебя там, если вдруг ты мне понадобишься.~ */ GOTO 62
END

IF ~~ THEN BEGIN 54 // from: 53.1 59.2 59.3
  SAY #36440 /* ~Адоя. Не произноси это имя. Знаю, я сама произнесла его, не ты. Хотела бы я никогда не произносить его, да и тебе не советую.~ [BD36440] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #36441 /* ~Тише! Я тут пытаюсь поговорить. Так о чём это я? Ах да, Адой. Его дух преследовал меня. Тебя когда-нибудь преследовал дух того, кто еще не мертв?~ [BD36441] */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 56 // from: 53.3
  SAY #36442 /* ~Нира. Я маг.~ [BD36442] */
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN GOTO 57
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 24
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #36444 /* ~Ладно, хорошо, я необузданный маг. Теперь ты доволен?~ [BD36444] */
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN GOTO 64
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 25
END

IF ~~ THEN BEGIN 58 // from: 55.0
  SAY #36447 /* ~Да, мы говорим о тебе, и ты, отнюдь, этому не способствуешь. Так что, помолчи. ПОМОЛЧИ!.. Ты же не можешь его слышать, ведь так, <CHARNAME>?~ [BD36447] */
  IF ~~ THEN REPLY #36448 /* ~Нет.~ */ GOTO 68
END

IF ~~ THEN BEGIN 59 // from: 53.2
  SAY #36449 /* ~Да, мы знакомы! Нира, помнишь?~ [BD36449] */
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36450 /* ~Нира! Превосходно. Мне бы пригодилась твоя помощь... если, конечно, ты присоединишься ко мне.~ */ EXTERN ~BDKHALIJ~ 26
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36450 /* ~Нира! Превосходно. Мне бы пригодилась твоя помощь... если, конечно, ты присоединишься ко мне.~ */ GOTO 61
  IF ~  !Kit(Player1,WILDMAGE)
~ THEN REPLY #36451 /* ~Ох, точно. Необузданный маг. Мы вместе искали другого мага, который, как ты думала, поможет тебе...~ */ GOTO 54
  IF ~  Kit(Player1,WILDMAGE)
~ THEN REPLY #36452 /* ~Точно, точно. Ты тоже необузданный маг. Мы искали другого дикого мага, который, как ты думала, сможет тебе помочь.~ */ GOTO 54
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36453 /* ~Нет. Но всё может измениться, если ты пойдешь со мной.~ */ EXTERN ~BDKHALIJ~ 26
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #36453 /* ~Нет. Но всё может измениться, если ты пойдешь со мной.~ */ GOTO 61
  IF ~~ THEN REPLY #36454 /* ~Нет. И я не собираюсь даже начинать. Уходи их Бриджфорта и иди на восток. Там лагерь Пламенного Кулака... Я найду тебя там, если ты мне понадобишься.~ */ GOTO 62
END

IF ~~ THEN BEGIN 60 // from:
  SAY #36456 /* ~Заткнись. И теперь, когда мы всё прояснили, я НЕ говорила с Адоем, Кхалид. А теперь, <CHARNAME>...~ [BD36456] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 59.1 59.5 60.0 64.0 64.1
  SAY #36457 /* ~Ты сможешь забрать меня из этого долбанного форта? Да? Можешь на меня рассчитывать.~ [BD36457] */
  IF ~~ THEN DO ~AddJournalEntry(59741,INFO)
SetGlobal("bd_bin057_joinparty","GLOBAL",1)
~ GOTO 68
END

IF ~~ THEN BEGIN 62 // from: 53.4 59.6
  SAY #36458 /* ~Вау. Ты здесь всего минуту, а уже надоедаешь меня пуще Адоя, а ведь я думала, что это невозможно.~ [BD36458] */
  IF ~~ THEN DO ~AddJournalEntry(59742,INFO)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 67.0 76.3 80.1 81.0
  SAY #36460 /* ~Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from: 57.0 82.0
  SAY #36461 /* ~Что ты здесь делаешь? Как тебя сюда занесло?~ [BD36461] */
  IF ~~ THEN REPLY #36462 /* ~Я из Врат Балдура. С небольшим войском Пламенного Кулака менее чем в дне пути отсюда. Здесь оборона долго не продержится. Ты поможешь мне прорвать осаду?~ */ GOTO 61
  IF ~~ THEN REPLY #36463 /* ~Идем со мной. Я покажу тебе.~ */ GOTO 61
  IF ~~ THEN REPLY #36464 /* ~Я скажу тебе, но нужно убедиться, что никто нас не услышит.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.2
  SAY #36465 /* ~Да. Да, полагаю, это честно.~ [BD36465] */
  IF ~~ THEN REPLY #36466 /* ~Идем со мной и я заберу тебя, когда отправлюсь.~ */ GOTO 66
  IF ~~ THEN REPLY #36467 /* ~Оставляю тебя делать... то чем ты занималась до этого.~ */ GOTO 68
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #36468 /* ~Ты можешь забрать меня из этого проклятого места? Тогда можешь на меня рассчитывать.~ */
  IF ~~ THEN DO ~AddJournalEntry(59741,INFO)
SetGlobal("bd_bin057_joinparty","GLOBAL",1)
~ GOTO 68
END

IF ~~ THEN BEGIN 67 // from:
  SAY #36469 /* ~Фи. Я знала, что это маловероятно.~ [BD36469] */
  IF ~  !Global("bd_bin057_joinparty","GLOBAL",1)
~ THEN GOTO 63
  IF ~  Global("bd_bin057_joinparty","GLOBAL",1)
~ THEN DO ~SetGlobal("bd_bin057_joinparty","GLOBAL",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 58.0 61.0 65.1 66.0
  SAY #36470 /* ~Я пытаюсь найти ингредиенты для... эй, я тут РАЗГОВАРИВАЮ... для зелья, которое заставит его ЗАТКНУТЬСЯ КО ВСЕМ ЧЕРТЯМ!
~ [BD36470] */
  IF ~~ THEN REPLY #36471 /* ~И что тебе нужно?~ */ DO ~SetGlobal("bd_neera_plot","global",5)
AddJournalEntry(59542,QUEST)
~ GOTO 71
  IF ~~ THEN REPLY #36472 /* ~Похоже, что слишком много голосов требуют твоего внимания. Не буду добавлять к ним свой, чтобы не перегружать тебя. Прощай.~ */ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.1
  SAY #36473 /* ~Ниже уже падать некуда, верно? ДА, Я ЗНАЮ, АДОЙ, ЭТО ПРОСТО ТАКОЕ ВЫРАЖЕНИЕ!~ [BD36473] */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #71128 /* ~Послушай, ты должен помочь мне, ПОЖАЛУЙСТА. Адой у меня в голове, и это сводит меня с ума! Мне нужны ингредиенты для зелья, чтобы избавиться от него. У меня есть мертвая вода из-под Боарескирского моста, мне осталось найти только лапу семиногого паука.~ */
  IF ~~ THEN GOTO 74
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 17
END

IF ~~ THEN BEGIN 71 // from: 68.0
  SAY #36474 /* ~Давай посмотрим. Мертвая вода из под Моста Боарескира уже есть. Значит нужна нога семиногого паука.~ [BD36474] */
  IF ~  !IsValidForPartyDialogue("VOGHILN")
!IsValidForPartyDialogue("MINSC")
~ THEN REPLY #36475 /* ~Понятия не имею, где нам ее искать.~ */ GOTO 74
  IF ~  !IsValidForPartyDialogue("VOGHILN")
IsValidForPartyDialogue("MINSC")
~ THEN REPLY #36475 /* ~Понятия не имею, где нам ее искать.~ */ EXTERN ~BDMINSCJ~ 54
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #36475 /* ~Понятия не имею, где нам ее искать.~ */ EXTERN ~BDVOGHIJ~ 17
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36476 /* ~У меня есть нога семиногого паука. Понятия не имею зачем таскаю ее с собой. Вот, сделай одолжение, забирай.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 72
  IF ~  !PartyHasItem("bdspider")
Global("bd_found_spider_cave","global",1)
~ THEN REPLY #36477 /* ~Недалеко отсюда есть логово гигантских пауков. Твоя столь желанная нога может быть у одного из его обитателей.~ */ GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.3 71.4
  SAY #36479 /* ~Правда? Это так, так замечательно!~ [BD36479] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 73 // from:
  SAY #36481 /* ~Я думаю, до.~ [BD36481] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 70.0 71.0 72.0 73.0
  SAY #36482 /* ~Мне также нужно перо из крыла планетара, немного белладонны, зелье восприятия и сок одной репы.~ [BD36482] */
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #36483 /* ~У меня есть перо планетара.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
~ GOTO 76
  IF ~  IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
~ THEN REPLY #36484 /* ~Не так давно мне попалось зелье восприятия.~ */ EXTERN ~BDSAFANJ~ 57
  IF ~  !IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
~ THEN REPLY #36484 /* ~Не так давно мне попалось зелье восприятия.~ */ GOTO 78
  IF ~  PartyHasItem("bdfeath")
PartyHasItem("potn39")
~ THEN REPLY #36487 /* ~У меня есть перо и зелье... Можешь забирать.~ */ GOTO 80
  IF ~~ THEN REPLY #36488 /* ~У меня пока нет ничего из твоего списка, но ты можешь пойти со мной и мы найдем всё вместе. Обещаю.~ */ GOTO 75
  IF ~~ THEN REPLY #36489 /* ~У меня нет ни одной из этих вещей. Но я буду посматривать по сторонам.~ */ GOTO 81
END

IF ~~ THEN BEGIN 75 // from: 74.4 76.0 76.1 76.2 80.0
  SAY #36490 /* ~Правда? Отлично. Я с тобой.~ [BD36490] */
  IF ~~ THEN DO ~AddJournalEntry(59741,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 74.0 78.0 78.1 79.0
  SAY #36491 /* ~Надеюсь, я не слишком забегаю вперед, но по-моему я люблю тебя.~ [BD36491] */
  IF ~  Global("bd_gave_neera_item","bd2100",1)
~ THEN REPLY #36492 /* ~Идем со мной и вместе мы найдем оставшиеся ингредиенты. Обещаю.~ */ GOTO 75
  IF ~  Global("bd_gave_neera_item","bd2100",0)
~ THEN REPLY #36493 /* ~Идем со мной и вместе мы найдем все ингредиенты, которые тебе нужны. Обещаю.~ */ GOTO 75
  IF ~~ THEN REPLY #36494 /* ~Пойдем. У нас много дел.~ */ GOTO 75
  IF ~~ THEN REPLY #36495 /* ~Удачи в поиске остальных ингредиентов.~ */ GOTO 63
END

IF ~~ THEN BEGIN 77 // from:
  SAY #36497 /* ~Я полуэльфийка, дамочка. И мне более чем хватает скрипучих голосов в моей голове, так что тебе не стоит присоединятся к общему гаму.~ [BD36497] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 74.2 77.0
  SAY #36498 /* ~Ты дашь мне зелье, <CHARNAME>?~ [BD36498] */
  IF ~~ THEN REPLY #36499 /* ~Да, сразу, как только достану его.~ */ GOTO 76
  IF ~~ THEN REPLY #36500 /* ~Конечно.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59552,QUEST)
~ GOTO 76
  IF ~~ THEN REPLY #36501 /* ~Дам. За 100 золотых.~ */ GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.2
  SAY #36502 /* ~Готово. Давай зелье.~ */
  IF ~~ THEN DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
GiveGoldForce(100)
AddJournalEntry(59552,QUEST)
~ GOTO 76
END

IF ~~ THEN BEGIN 80 // from: 74.3
  SAY #36503 /* ~Они мне нужны. Они — моя лучшая возможность вышвырнуть Адоя из моей головы... О ДА, Я СОБИРАЮСЬ ВЫШВЫРНУТЬ ТЕБЯ ИЗ МОЕЙ ГОЛОВЫ! И ЭТОТ МОМЕНТ НЕ ЗА ГОРАМИ, ПОВЕРЬ МНЕ!~ */
  IF ~~ THEN REPLY #36504 /* ~Вот, возьми перо и зелье. Идем со мной и я помогу тебе найти недостающие ингредиенты.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
DestroyItem("potn39")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 75
  IF ~~ THEN REPLY #36505 /* ~Вот перо и зелье. Желаю удачи в поиске остальных ингредиентов.~ */ DO ~SetGlobal("bd_gave_neera_item","bd2100",1)
TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
DestroyItem("potn39")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 63
END

IF ~~ THEN BEGIN 81 // from: 74.5
  SAY #36506 /* ~Ох, знаю, что это было не просто. Спасибо.~ [BD36506] */
  IF ~  !Global("bd_bin057_joinparty","GLOBAL",1)
~ THEN GOTO 63
  IF ~  Global("bd_bin057_joinparty","GLOBAL",1)
~ THEN DO ~SetGlobal("bd_bin057_joinparty","GLOBAL",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 53.0
  SAY #36507 /* ~Ты! Боги, я с трудом узнаю тебя.~ [BD36507] */
  IF ~~ THEN GOTO 64
END

IF ~  GlobalLT("bd_neera_plot","global",5)
~ THEN BEGIN 83 // from:
  SAY #36508 /* ~Эй, ты. Как дел... ДА, Я УЖЕ СПРАШИВАЮ. НЕ ЗАТРУДНИТ ЛИ ТЕБЯ ПОМОЛЧАТЬ ХОТЬ ПАРУ СЕКУНД? Не думаю, что в пути тебе попадалась белладонна. Или я ошибаюсь?~ [BD36508] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",5)
~ GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #36509 /* ~Что-то еще из этого списка?~ [BD36509] */
  IF ~  PartyHasItem("bdbellad")
~ THEN REPLY #37906 /* ~У меня есть цветок белладонны.~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 86
  IF ~  !PartyHasItem("bdbellad")
PartyHasItem("misc1i")
~ THEN REPLY #70635 /* ~У меня есть цветок беладонны, который я подобрал на острове оборотней...~ */ GOTO 85
  IF ~  !PartyHasItem("bdbellad")
~ THEN REPLY #36510 /* ~А что с ним?~ */ GOTO 88
  IF ~~ THEN REPLY #36511 /* ~Сомневаюсь. Да и по правде, мне нет смысла ее искать.~ */ GOTO 98
END

IF ~~ THEN BEGIN 85 // from: 84.1
  SAY #70636 /* ~Мне нужна СВЕЖАЯ беладонна, я не этот высушенный гербарий, собранный сто лет назад.~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 84.0 85.0
  SAY #36516 /* ~Ну и еще мне нужна нога семиногого паука.~ [BD36516] */
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36517 /* ~Да, у меня она есть! Что еще?~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 87
  IF ~~ THEN REPLY #36518 /* ~Фу. Мне отвратительно даже подбирать ее, не то что носить с собой. Что-нибудь еще? ~ */ GOTO 87
  IF ~~ THEN REPLY #36519 /* ~Не попадалась такая. Да и не хочется.~ */ GOTO 87
  IF ~  GlobalLT("bd_plot","global",300)
!PartyHasItem("bdspider")
Global("bd_found_spider_cave","global",1)
~ THEN REPLY #36520 /* ~Встречалась мне не так давно, но его у меня ее нет, да и там где была, уже, наверное, не достать.~ */ GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0 86.1 86.2 86.3
  SAY #36512 /* ~Перо из крыла планетара.~ [BD36512] */
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #36513 /* ~Один ингредиент у меня есть. Что еще тебе нужно?~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 90
  IF ~~ THEN REPLY #36514 /* ~Удачи в поисках. Что там еще в списке?~ */ GOTO 90
  IF ~~ THEN REPLY #36515 /* ~Этого мне еще не попадалось, но я буду посматривать по сторонам.~ */ GOTO 90
END

IF ~~ THEN BEGIN 88 // from: 84.2
  SAY #36512 /* ~Перо из крыла планетара.~ [BD36512] */
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #36513 /* ~Один ингредиент у меня есть. Что еще тебе нужно?~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 89
  IF ~~ THEN REPLY #36514 /* ~Удачи в поисках. Что там еще в списке?~ */ GOTO 89
  IF ~~ THEN REPLY #36515 /* ~Этого мне еще не попадалось, но я буду посматривать по сторонам.~ */ GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0 88.1 88.2
  SAY #36516 /* ~Ну и еще мне нужна нога семиногого паука.~ [BD36516] */
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36517 /* ~Да, у меня она есть! Что еще?~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 90
  IF ~~ THEN REPLY #36518 /* ~Фу. Мне отвратительно даже подбирать ее, не то что носить с собой. Что-нибудь еще? ~ */ GOTO 90
  IF ~~ THEN REPLY #36519 /* ~Не попадалась такая. Да и не хочется.~ */ GOTO 90
  IF ~  GlobalLT("bd_plot","global",300)
!PartyHasItem("bdspider")
Global("bd_found_spider_cave","global",1)
~ THEN REPLY #36520 /* ~Встречалась мне не так давно, но его у меня ее нет, да и там где была, уже, наверное, не достать.~ */ GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 87.0 87.1 87.2 89.0 89.1 89.2 89.3
  SAY #36521 /* ~Как насчет зелья восприятия?~ [BD36521] */
  IF ~  PartyHasItem("potn39")
~ THEN REPLY #36522 /* ~У меня одно с собой.~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 91
  IF ~~ THEN REPLY #36523 /* ~Чего нет, того нет.~ */ GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0 90.1
  SAY #36524 /* ~И наконец... не могу поверить, что я это говорю, но это правда есть в списке... сок одной репы.~ [BD36524] */
  IF ~  PartyHasItem("bdjuice")
~ THEN REPLY #36525 /* ~Есть. Не знаю зачем захотелось прихватить его с собой.~ */ DO ~SetGlobal("bd_pc_brought_stuff","locals",1)
~ GOTO 93
  IF ~~ THEN REPLY #36526 /* ~Зачем мне вообще мог понадобиться реповый сок?~ */ GOTO 92
  IF ~  Global("bd_pc_brought_stuff","locals",0)
~ THEN REPLY #36527 /* ~Прости, но ничего из твоего списка у меня нет.~ */ GOTO 100
END

IF ~~ THEN BEGIN 92 // from: 91.1
  SAY #36528 /* ~Не знаю. Что вообще можно делать с реповым соком? Ну, кроме как добавлять его в зелья.~ [BD36528] */
  IF ~~ THEN GOTO 95
  IF ~  Global("bd_pc_brought_stuff","locals",1)
~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 91.0 92.1
  SAY #36529 /* ~Хорошо. Давай то, что тебе удалось собрать. Это поможет мне убрать идиотский... ДА, Я СКАЗАЛА ИДИОТСКИЙ! ТЕБЕ НЕ НРАВИТСЯ? МОЖЕШЬ ПРОВАЛИВАТЬ... голос Адоя из моей головы.~ [BD36529] */
  IF ~~ THEN REPLY #36530 /* ~Конечно, Нира, всё здесь.~ */ DO ~TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
TakePartyItem("bdspider")
TakePartyItem("bdjuice")
TakePartyItem("bdbellad")
~ GOTO 94
  IF ~~ THEN REPLY #36531 /* ~Идем со мной. Вместе мы найдем всё, что тебе нужно.~ */ GOTO 96
  IF ~~ THEN REPLY #36532 /* ~Во сколько ты оцениваешь свое умственное здоровье?~ */ GOTO 97
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #36533 /* ~Ты лучше всех, <CHARNAME>.~ [BD36533] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 92.0 94.0 97.1 99.0 100.1
  SAY #36534 /* ~Вот, возьми список. Я всё равно еще не скоро забуду его содержимое. Так что, если вдруг тебе попадется что-то из него, дай мне знать, ладно?~ [BD36534] */
  IF ~~ THEN DO ~SetGlobal("bd_pc_brought_stuff","locals",0)
AddJournalEntry(59542,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 93.1 97.0 100.0
  SAY #36536 /* ~Серьезно? Ты не шутишь? Ты лучше всех, <CHARNAME>. Пойдем, поищем ингредиенты для моего зелья!~ [BD36536] */
  IF ~~ THEN DO ~SetGlobal("bd_pc_brought_stuff","locals",0)
AddJournalEntry(59542,QUEST)
JoinParty()
~ EXIT
  IF ~  AreaCheck("bd2100")
~ THEN DO ~SetGlobal("bd_pc_brought_stuff","locals",0)
AddJournalEntry(59741,INFO)
AddJournalEntry(59542,QUEST)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 97 // from: 93.2
  SAY #36537 /* ~У меня есть 198 золотых.~ [BD36537] */
  IF ~~ THEN REPLY #36538 /* ~Оставь их себе. Пойдем, поищем твои ингредиенты вместе.~ */ GOTO 96
  IF ~~ THEN REPLY #36539 /* ~Неплохо. Вот что мне удалось собрать.~ */ DO ~TakePartyItemNum("potn39",1)
TakePartyItem("bdfeath")
TakePartyItem("bdspider")
TakePartyItem("bdjuice")
TakePartyItem("bdbellad")
GiveGoldForce(198)
~ GOTO 95
  IF ~~ THEN REPLY #36540 /* ~Дай мне знать, когда соберешь еще.~ */ GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 84.3 97.2
  SAY #36541 /* ~Ты чудо, ты знаешь это <CHARNAME>? Просто чудо. Не понимаю, отчего половина Фэеруна желает твоей смерти.~ [BD36541] */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #36542 /* ~Погоди, не уходи... Я в хорошем смысле. Ты же не сможешь сделать омлет, не разбив пару яиц?~ [BD36542] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 100 // from: 91.2
  SAY #36543 /* ~Совсем ничего? Хотя, это не удивительно.~ [BD36543] */
  IF ~~ THEN REPLY #36544 /* ~Идем со мной, Нира. Мы найдем твои ингредиенты вместе.~ */ GOTO 96
  IF ~~ THEN REPLY #36545 /* ~Это довольно редкие ингредиенты.~ */ GOTO 95
END

IF ~  Global("bd_neera_plot","global",5)
~ THEN BEGIN 101 // from:
  SAY #36546 /* ~Эй, <CHARNAME>! Попалось еще что-нибудь из моего списка? Мне уже порядком надоела беготня Адоя в моей голове...~ [BD36546] */
  IF ~~ THEN REPLY #36547 /* ~Прости, Нира. Пока нет.~ */ GOTO 116
  IF ~  Global("bd_neera_has_spider","global",0)
PartyHasItem("bdspider")
~ THEN REPLY #36548 /* ~Вообще-то да. У меня есть нога паука.~ */ GOTO 104
  IF ~  Global("bd_neera_has_feather","global",0)
PartyHasItem("bdfeath")
~ THEN REPLY #36549 /* ~Мне попалось перо из крыла планетара.~ */ GOTO 105
  IF ~  Global("bd_neera_has_potion","global",0)
PartyHasItem("potn39")
~ THEN REPLY #36550 /* ~Тебе же нужно зелье восприятия? У меня тут завалялось одно.~ */ GOTO 106
  IF ~  Global("bd_neera_has_juice","global",0)
PartyHasItem("bdjuice")
~ THEN REPLY #36551 /* ~Реповый сок. Возьми. Мне он не нужен.~ */ GOTO 107
  IF ~  Global("bd_neera_has_belladonna","global",0)
PartyHasItem("bdbellad")
~ THEN REPLY #37906 /* ~У меня есть цветок белладонны.~ */ GOTO 108
  IF ~  Global("bd_neera_has_belladonna_totsc","global",0)
!PartyHasItem("bdbellad")
PartyHasItem("misc1i")
~ THEN REPLY #70635 /* ~У меня есть цветок беладонны, который я подобрал на острове оборотней...~ */ DO ~SetGlobal("bd_neera_has_belladonna_totsc","global",1)
~ GOTO 103
  IF ~~ THEN REPLY #65953 /* ~У меня пока ничего нет, но я хочу, чтобы ты присоединилась к моей группе.~ */ GOTO 117
END

IF ~~ THEN BEGIN 102 // from: 103.0 114.0 114.1 114.2 114.3 114.4
  SAY #36553 /* ~Что-то еще из списка?~ [BD36553] */
  IF ~  Global("bd_neera_has_spider","global",0)
PartyHasItem("bdspider")
~ THEN REPLY #36554 /* ~Нога паука.~ */ GOTO 104
  IF ~  Global("bd_neera_has_feather","global",0)
PartyHasItem("bdfeath")
~ THEN REPLY #36555 /* ~Перо из крыла планетара.~ */ GOTO 105
  IF ~  Global("bd_neera_has_potion","global",0)
PartyHasItem("potn39")
~ THEN REPLY #36556 /* ~Зелье восприятия.~ */ GOTO 106
  IF ~  Global("bd_neera_has_juice","global",0)
PartyHasItem("bdjuice")
~ THEN REPLY #36557 /* ~Реповый сок.~ */ GOTO 107
  IF ~  Global("bd_neera_has_belladonna","global",0)
PartyHasItem("bdbellad")
~ THEN REPLY #49293 /* ~Цветок белладонны.~ */ GOTO 108
  IF ~  Global("bd_neera_has_belladonna_totsc","global",0)
!PartyHasItem("bdbellad")
PartyHasItem("misc1i")
~ THEN REPLY #70635 /* ~У меня есть цветок беладонны, который я подобрал на острове оборотней...~ */ DO ~SetGlobal("bd_neera_has_belladonna_totsc","global",1)
~ GOTO 103
  IF ~~ THEN REPLY #36558 /* ~Это всё, что мне удалось найти.~ */ GOTO 119
  IF ~~ THEN REPLY #55671 /* ~У меня больше ничего нет, но я хочу, чтобы ты присоединилась к моей группе.~ */ GOTO 117
END

IF ~~ THEN BEGIN 103 // from: 101.6 102.5
  SAY #70636 /* ~Мне нужна СВЕЖАЯ беладонна, я не этот высушенный гербарий, собранный сто лет назад.~ */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 104 // from: 101.1 102.0
  SAY #65954 /* ~Это круто! Вау, она выглядит как обычная нога паука, да?~ [BD65954] */
  IF ~~ THEN REPLY #65955 /* ~Вот, возьми её.~ */ DO ~AddJournalEntry(59551,QUEST)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
~ GOTO 114
  IF ~~ THEN REPLY #36566 /* ~Во сколько ты это оценишь?~ */ GOTO 109
  IF ~~ THEN REPLY #65956 /* ~Я хочу пока её сохранить у себя.~ */ GOTO 115
END

IF ~~ THEN BEGIN 105 // from: 101.2 102.1
  SAY #65957 /* ~Вау, оно ОГРОМНО. Я думаю, планетарам требуется большая подъёмная сила.~ */
  IF ~~ THEN REPLY #65958 /* ~Оно теперь твоё.~ */ DO ~AddJournalEntry(59546,QUEST)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
~ GOTO 114
  IF ~~ THEN REPLY #36566 /* ~Во сколько ты это оценишь?~ */ GOTO 110
  IF ~~ THEN REPLY #65959 /* ~Несмотря на размер, я собираюсь пока сохранить его у себя.~ */ GOTO 115
END

IF ~~ THEN BEGIN 106 // from: 101.3 102.2
  SAY #65960 /* ~Отлично! Это именно то, что мне нужно.~ */
  IF ~~ THEN REPLY #65961 /* ~Одно зелье, только для тебя.~ */ DO ~AddJournalEntry(59552,QUEST)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
~ GOTO 114
  IF ~~ THEN REPLY #36566 /* ~Во сколько ты это оценишь?~ */ GOTO 111
  IF ~~ THEN REPLY #65962 /* ~Мне оно тоже нужно, и побольше, чем тебе.~ */ GOTO 115
END

IF ~~ THEN BEGIN 107 // from: 101.4 102.3
  SAY #65963 /* ~Я, правда, очень удивлена, что ты это нашёл. РЕПА ОЧЕНЬ ПИТАТЕЛЬНА, Я ЗНАЮ. Я могу это взять?~ */
  IF ~~ THEN REPLY #65964 /* ~Разумеется. Бери.~ */ DO ~AddJournalEntry(70637,QUEST)
SetGlobal("bd_neera_has_juice","global",1)
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
~ GOTO 114
  IF ~~ THEN REPLY #36566 /* ~Во сколько ты это оценишь?~ */ GOTO 112
  IF ~~ THEN REPLY #65965 /* ~На самом деле я собираюсь оставить это себе.~ */ GOTO 115
END

IF ~~ THEN BEGIN 108 // from: 101.5 102.4
  SAY #65966 /* ~Ооо, они красивые! Похожи на маленькие колокольчики, правда?~ */
  IF ~~ THEN REPLY #65967 /* ~Вот, бери. От всего сердца.~ */ DO ~AddJournalEntry(59553,QUEST)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
~ GOTO 114
  IF ~~ THEN REPLY #36566 /* ~Во сколько ты это оценишь?~ */ GOTO 113
  IF ~~ THEN REPLY #65968 /* ~Действительно. Я пока оставлю цветы у себя.~ */ GOTO 115
END

IF ~~ THEN BEGIN 109 // from: 104.1
  SAY #65969 /* ~Я думаю, что пауки довольно опасные противники в драке. ДА, АДОЙ, ОДНАЖДЫ ТЫ ДРАЛСЯ С ГОБЛИНОМ, Я ПОМНЮ. Вот 30 золотых монет.~ */
  IF ~~ THEN REPLY #65970 /* ~Спасибо. Вот нога.~ */ DO ~AddJournalEntry(59551,QUEST)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
GiveGoldForce(30)
~ GOTO 114
  IF ~~ THEN REPLY #65971 /* ~Опять же, что я буду делать с ногой паука? Держи её бесплатно.~ */ DO ~AddJournalEntry(59551,QUEST)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
~ GOTO 114
  IF ~~ THEN REPLY #65972 /* ~Я пока придержу её.~ */ GOTO 115
END

IF ~~ THEN BEGIN 110 // from: 105.1
  SAY #65973 /* ~Должно быть, её было очень трудно найти. Как насчёт 50 золотых?~ */
  IF ~~ THEN REPLY #65974 /* ~Думаю, это справедливая цена.~ */ DO ~AddJournalEntry(59546,QUEST)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
GiveGoldForce(50)
~ GOTO 114
  IF ~~ THEN REPLY #65975 /* ~Я просто дразнил тебя, Нира. Держи, она твоя.~ */ DO ~AddJournalEntry(59546,QUEST)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
~ GOTO 114
  IF ~~ THEN REPLY #65976 /* ~Думаю, я найду покупателя за лучшую цену.~ */ GOTO 115
END

IF ~~ THEN BEGIN 111 // from: 106.1
  SAY #65977 /* ~Как насчет поменяться? Я дам тебе это замечательное зелье силы взамен!~ */
  IF ~~ THEN REPLY #65978 /* ~Это справедливо.~ */ DO ~AddJournalEntry(59552,QUEST)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
GiveItemCreate("potn41",Player1,0,0,0)
~ GOTO 114
  IF ~~ THEN REPLY #65979 /* ~Силы у меня и так хватает. Бери зелье бесплатно.~ */ DO ~AddJournalEntry(59552,QUEST)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
~ GOTO 114
  IF ~~ THEN REPLY #65980 /* ~Извини. Мне больше нужно зелье восприятия.~ */ GOTO 115
END

IF ~~ THEN BEGIN 112 // from: 107.1
  SAY #65981 /* ~В самом деле? Я должна платить за сок репы? Ладно, вот 20 золотых монет.~ */
  IF ~~ THEN REPLY #65982 /* ~По рукам.~ */ DO ~AddJournalEntry(70637,QUEST)
SetGlobal("bd_neera_has_juice","global",1)
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
GiveGoldForce(20)
~ GOTO 114
  IF ~~ THEN REPLY #36569 /* ~За реповый сок? Я может быть и дитя Баала, но я не НАСТОЛЬКО коварное. 5 золотых сойдет.~ */ DO ~AddJournalEntry(70637,QUEST)
SetGlobal("bd_neera_has_juice","global",1)
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
GiveGoldForce(5)
~ GOTO 114
  IF ~~ THEN REPLY #65983 /* ~Никто другой никогда не заплатит мне за сок репы. Тебе тоже не нужно. Возьми бесплатно.~ */ DO ~AddJournalEntry(70637,QUEST)
SetGlobal("bd_neera_has_juice","global",1)
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
~ GOTO 114
  IF ~~ THEN REPLY #65984 /* ~На самом деле, я лучше оставлю его у себя. Вдруг когда-нибудь пригодится.~ */ GOTO 115
END

IF ~~ THEN BEGIN 113 // from: 108.1
  SAY #65985 /* ~Хочешь этот драгоценный камень? Он так же красив, как цветы. Видишь? О-о-о-о... как блестит...~ */
  IF ~~ THEN REPLY #65986 /* ~И правда. Давай его сюда.~ */ DO ~AddJournalEntry(59553,QUEST)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
GiveItemCreate("misc26",LastTalkedToBy,1,0,0)
~ GOTO 114
  IF ~~ THEN REPLY #65987 /* ~Это была просто шутка, Нира. Вот, возьми цветы.~ */ DO ~AddJournalEntry(59553,QUEST)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
~ GOTO 114
  IF ~~ THEN REPLY #65988 /* ~Нет, спасибо. Я лучше оставлю цветы себе.~ */ GOTO 115
END

IF ~~ THEN BEGIN 114 // from: 104.0 105.0 106.0 107.0 108.0 109.0 109.1 110.0 110.1 111.0 111.1 112.0 112.1 112.2 113.0 113.1
  SAY #36578 /* ~Спасибо, <CHARNAME>. Я правда ценю это. Ты даже не представляешь насколько.~ */
  IF ~  OR(2)
GlobalLT("bd_neera_items","global",0)
!GlobalLT("bd_neera_items","global",5)
~ THEN GOTO 102
  IF ~  Global("bd_neera_items","global",0)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
~ GOTO 102
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
~ GOTO 102
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
~ GOTO 102
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
~ GOTO 102
  IF ~  Global("bd_neera_items","global",4)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_plot","global",15)
AddexperienceParty(6000)
AddJournalEntry(71120,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 115 // from: 104.2 105.2 106.2 107.2 108.2 109.2 110.2 111.2 112.3 113.2 116.2
  SAY #36579 /* ~Проехали. Если найдешь что-нибудь из моего списка, дай мне знать. Хорошо? Хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from: 101.0
  SAY #65989 /* ~Понимаю. Если ты найдёшь что-нибудь... ну, ты знаешь, что делать.~ */
  IF ~~ THEN REPLY #36562 /* ~Идем со мной. Мы найдем остальное из твоего списка вместе.~ */ GOTO 117
  IF ~~ THEN REPLY #65990 /* ~Если я найду что-нибудь, я обязательно тебе скажу.~ */ GOTO 119
  IF ~~ THEN REPLY #65991 /* ~Я над этим подумаю. Может быть.~ */ GOTO 115
END

IF ~~ THEN BEGIN 117 // from: 101.7 102.7 116.0
  SAY #36573 /* ~Ты хочешь, чтобы мы пошли вместе?~ */
  IF ~~ THEN GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #36571 /* ~Серьезно? Ты не шутишь? Ты лучше всех, <CHARNAME>. Пойдём, найдём ингредиенты для зелья!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 119 // from: 102.6 116.1
  SAY #36578 /* ~Спасибо, <CHARNAME>. Я правда ценю это. Ты даже не представляешь насколько.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_neera_romanceactive","global",2)
~ THEN BEGIN 120 // from:
  SAY #53206 /* ~Вот это да. Цепи тебе не идут.~ [BD53206] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53207 /* ~Нира! Ты должна помочь мне выбраться отсюда.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 121
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #70274 /* ~Лучше цепи, чем петля за преступление, которое я не совершал.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 122
  IF ~~ THEN REPLY #53208 /* ~Гильдия шутов понесла большую потерю, когда ты решила специализироваться на магии.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 131
  IF ~~ THEN REPLY #53209 /* ~Я тоже рад<PRO_HIMHER> тебя видеть.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 133
END

IF ~~ THEN BEGIN 121 // from: 120.0 132.0
  SAY #53210 /* ~Ты убил<PRO_HIMHER> кое-кого, <CHARNAME>. Не просто убил<PRO_HIMHER>... а прикончил<PRO_HIMHER> её. Как ты это объяснишь? Я должна понять.~ [BD53210] */
  IF ~~ THEN REPLY #53211 /* ~Нет... ты же не веришь, что это я сделал<PRO_HIMHER>? Нет же?~ */ GOTO 122
  IF ~~ THEN REPLY #53212 /* ~Кто-то её убил. Не я. Я не знаю, кто или как они это сделали. И не узнаю, пока я заперт<PRO_HIMHER> в этой камере.~ */ GOTO 124
  IF ~~ THEN REPLY #53213 /* ~Ты действительно в это веришь? Тогда уходи. Ты мне не нужна.~ */ GOTO 122
END

IF ~~ THEN BEGIN 122 // from: 120.1 121.0 121.2
  SAY #53214 /* ~Ты этого не делал<PRO_HIMHER>?~ [BD53214] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53215 /* ~Конечно, я этого не делал<PRO_HIMHER>! Я не знаю, кто это сделал... и не знаю как. И не узнаю до тех пор, пока буду торчать здесь.~ */ GOTO 124
  IF ~  Global("bd_player_exiled","global",1)
OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #70275 /* ~Я не мог этого сделать. Я никогда бы не пал так низко.~ */ GOTO 125
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #70276 /* ~Я не совершал этого, Нира. Ты не веришь мне?~ */ GOTO 125
  IF ~~ THEN REPLY #53216 /* ~Постарайся подумать, хотя бы один раз в своей богами забытой жизни. Какая польза в убийстве Ски Сильвершилд? Что даст мне убийство дочери Великого Герцога, помимо смертного приговора?~ */ GOTO 128
  IF ~~ THEN REPLY #53217 /* ~Ты мне не веришь? Тогда уходи. Убирайся отсюда... сейчас же!~ */ GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.4
  SAY #53218 /* ~Прости меня, <CHARNAME>. Прощай.~ [BD53218] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 124 // from: 121.1 122.0 128.0 131.0
  SAY #53219 /* ~Прости меня, <CHARNAME>. Я верю тебе... я... но...~ [BD53219] */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 125 // from: 122.1 122.2 131.1 132.1
  SAY #70277 /* ~Я верю тебе, <CHARNAME>. Я сделаю. Сделаю за все хорошее.~ */
  IF ~~ THEN REPLY #70278 /* ~Это значит для меня все. Теперь ступай. Ты заслуживаешь лучшей жизни, которую никогда не получишь, оставшись со мной.~ */ GOTO 134
  IF ~~ THEN REPLY #70279 /* ~Если ты мне веришь, помоги мне выбраться отсюда.~ */ GOTO 126
  IF ~~ THEN REPLY #70280 /* ~Это не большой комфорт, но лучший в этом месте создать затруднительно. Что ты собираешься делать?~ */ GOTO 136
END

IF ~~ THEN BEGIN 126 // from: 125.1
  SAY #53233 /* ~Я не могу этого сделать.~ [BD53233] */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 124.0 126.0
  SAY #53220 /* ~Они заставили меня поклясться, что я не помогу тебе. Даже если бы я не... ты не представляешь, сколько людей, сколько волшебства они вкладывают, чтобы убедиться, что ты не сбежишь.~ [BD53220] */
  IF ~~ THEN REPLY #53221 /* ~Я понимаю. По крайней мере, кто-то верит мне. Это важно. Уходи, убирайся отсюда. Сейчас мне нужно уединение.~ */ GOTO 148
  IF ~~ THEN REPLY #53222 /* ~Я думал<PRO_HIMHER>, между нами было что-то, Нира.~ */ GOTO 129
  IF ~~ THEN REPLY #53223 /* ~Я дитя Баала. Они не станут рисковать мною, не после того, что случилось с Саревоком.~ */ GOTO 148
END

IF ~~ THEN BEGIN 128 // from: 122.3
  SAY #53224 /* ~Ага... В этом есть смысл.~ [BD53224] */
  IF ~~ THEN GOTO 124
END

IF ~~ THEN BEGIN 129 // from: 127.1
  SAY #53225 /* ~Было. Есть. Но некоторые горы слишком высоки, чтобы на них подняться, как бы вам ни хотелось обратного.~ [BD53225] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53226 /* ~Надеюсь, ты простишь моё разочарование, что ты даже не захотела попытаться подняться на эту.~ */ GOTO 144
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53226 /* ~Надеюсь, ты простишь моё разочарование, что ты даже не захотела попытаться подняться на эту.~ */ GOTO 134
  IF ~~ THEN REPLY #53227 /* ~И что ты теперь будешь делать?~ */ GOTO 136
  IF ~~ THEN REPLY #53228 /* ~Если ты не полезешь со мной на эту, я сделаю это в одиночку. Убирайся, Нира. Я никогда не думал<PRO_HIMHER>, что скажу это, но пока я не хочу видеть тебя.~ */ GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.3
  SAY #53229 /* ~Я поняла.~ [BD53229] */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 131 // from: 120.2
  SAY #53230 /* ~Я всегда считала, что упустила своё призвание.~ [BD53230] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53231 /* ~Мне здесь не место, Нира. Я не убивал<PRO_HIMHER> Ски. Ты знаешь это, ведь так? Ты должна.~ */ GOTO 124
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #53231 /* ~Мне здесь не место, Нира. Я не убивал<PRO_HIMHER> Ски. Ты знаешь это, ведь так? Ты должна.~ */ GOTO 125
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #70282 /* ~Рад увидеть тебя в последний раз, Нира. Но ты должна уйти. Ты заслуживаешь лучшей жизни, которую никогда не получишь, оставшись со мной.~ */ GOTO 134
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53232 /* ~Теперь, если ты закончила шутить, достань ключ от этой камеры. Мне нужно выбраться отсюда.~ */ GOTO 132
END

IF ~~ THEN BEGIN 132 // from: 131.3
  SAY #53233 /* ~Я не могу этого сделать.~ [BD53233] */
  IF ~~ THEN GOTO 121
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 125
END

IF ~~ THEN BEGIN 133 // from: 120.3
  SAY #53234 /* ~И я рада, что ты в порядке... по крайней мере, на данный момент.~ [BD53234] */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 134 // from: 125.0 129.1 131.2
  SAY #70283 /* ~Мы не всегда получаем то, что заслуживаем. Ты... здесь, и я... С чего начать?~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 133.0 134.0
  SAY #70284 /* ~Пока ты был, эмм.. в заключении, я наткнулся на дикого мага. Мертвого. Он был весь изрезан.~ [BD70284] */
  IF ~~ THEN REPLY #53236 /* ~Боги. С тобой всё в порядке?~ */ GOTO 137
  IF ~~ THEN REPLY #53237 /* ~Расчленён? Что ты имеешь в виду?~ */ GOTO 138
  IF ~~ THEN REPLY #53238 /* ~Кто это сделал?~ */ GOTO 140
END

IF ~~ THEN BEGIN 136 // from: 125.2 129.2
  SAY #53235 /* ~Ух. Пока ты был<PRO_HIMHER>, ух, в заключении, я... наткнулась на необузданного мага. Мёртвого. Он был расчленён.~ [BD53235] */
  IF ~~ THEN REPLY #53236 /* ~Боги. С тобой всё в порядке?~ */ GOTO 137
  IF ~~ THEN REPLY #53237 /* ~Расчленён? Что ты имеешь в виду?~ */ GOTO 138
  IF ~~ THEN REPLY #53238 /* ~Кто это сделал?~ */ GOTO 140
END

IF ~~ THEN BEGIN 137 // from: 135.0 136.0
  SAY #53239 /* ~Ты в тюрьме, а я натыкаюсь на необузданных мёртвых магов. Нет, я не в порядке! Мужчину, которого я нашла...~ [BD53239] */
  IF ~~ THEN GOTO 138
END

IF ~~ THEN BEGIN 138 // from: 135.1 136.1 137.0
  SAY #53240 /* ~Его внутренние органы исчезли. У него были отрезаны части тела. Его кожа была едва видна под всеми рунами, выжженными на ней.~ [BD53240] */
  IF ~~ THEN GOTO 140
  IF ~  !GlobalLT("SDD321","GLOBAL",8)
~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.1
  SAY #53241 /* ~Ты помнишь, что говорил Адой? После того, как мы привели его сюда с Плана Фуги?~ [BD53241] */
  IF ~~ THEN REPLY #53242 /* ~Остерегайся Красных Волшебников.~ */ GOTO 142
END

IF ~~ THEN BEGIN 140 // from: 135.2 136.2 138.0
  SAY #53243 /* ~Это были Красные Волшебники... я уверена в этом. Более чем уверена.~ [BD53243] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #53244 /* ~Я вспомнила, что видела некоторые из тех рунических символов, которые они нанесли на его тело, поэтому провела небольшое расследование. Это были тэйцы.~ [BD53244] */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 142 // from: 139.0 141.0
  SAY #53245 /* ~Я должна узнать, что происходит. Я уезжаю сегодня.~ [BD53245] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #53246 /* ~Оставив меня на произвол судьбы.~ */ GOTO 144
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #70285 /* ~Ты ничего не можешь сделать для меня. Помогай тем, кому еще можно помочь.~ */ GOTO 143
  IF ~~ THEN REPLY #53247 /* ~Я понимаю. Делай то, что должна.~ */ GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 142.1 142.2
  SAY #53248 /* ~Спасибо тебе.~ [BD53248] */
  IF ~~ THEN GOTO 145
END

IF ~~ THEN BEGIN 144 // from: 129.0 142.0
  SAY #53249 /* ~Прошу, не усложняй. Ты же знаешь, что я ничем не могу тебе помочь. На меня смотрят сотни глаз с той самой секунды, как я покинула Драконье Копье. Если я предприму что-то, то мы оба будем мертвы прежде чем всё закончится.~ [BD53249] */
  IF ~~ THEN GOTO 145
END

IF ~~ THEN BEGIN 145 // from: 143.0 144.0
  SAY #53250 /* ~Хотела бы я сделать что-то для тебя, но не могу. Но я могла бы помочь другим необузданным магам... если действовать быстро.~ [BD53250] */
  IF ~~ THEN GOTO 146
END

IF ~~ THEN BEGIN 146 // from: 145.0
  SAY #53251 /* ~Прощай, <CHARNAME>. И если уж на то пошло... удачи.~ [BD53251] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from:
  SAY #53252 /* ~И тебе. Прощай, <CHARNAME>.~ [BD53252] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 148 // from: 127.0 127.2 130.0
  SAY #53253 /* ~Если бы я могла что-то сделать, я бы это сделала. Мне жаль. Прощай, <CHARNAME>.~ [BD53253] */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_neera_plot","global",15)
~ THEN BEGIN 149 // from:
  SAY #36580 /* ~Эй, <CHARNAME>. Удивительные времена, а?~ [BD36580] */
  IF ~  GlobalLT("bd_neera_plot","global",20)
Global("bd_neera_sort_voice","locals",0)
~ THEN REPLY #36581 /* ~Они такие. Ты уже разобралась с голосом в своей голове?~ */ DO ~SetGlobal("bd_neera_sort_voice","locals",1)
~ GOTO 152
  IF ~~ THEN REPLY #36582 /* ~Очень. Идем со мной, и мы сделаем их еще удивительнее.~ */ GOTO 151
  IF ~~ THEN REPLY #36583 /* ~Ага. С другой стороны, нас скоро могут жестоко убить.~ */ GOTO 150
  IF ~~ THEN REPLY #36584 /* ~У меня нет времени сейчас с тобой болтать. И нет желания болтать с тобой позже.~ */ GOTO 154
END

IF ~~ THEN BEGIN 150 // from: 149.2
  SAY #36585 /* ~У тебя всегда такой оптимистичный взгляд?~ [BD36585] */
  IF ~~ THEN REPLY #36586 /* ~Почти. Он станет лучше, если ты будешь со мной.~ */ GOTO 151
  IF ~~ THEN REPLY #36587 /* ~Вот, мне кое-что попалось. Держи, Нира.~ */ GOTO 157
END

IF ~~ THEN BEGIN 151 // from: 149.1 150.0 152.0
  SAY #36588 /* ~Твое предложение как нельзя кстати. Давай сделаем это!~ [BD36588] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 152 // from: 149.0
  SAY #36589 /* ~Разобралась?.. Сейчас их не больше обычного, скажем так.~ [BD36589] */
  IF ~~ THEN REPLY #36590 /* ~Отлично. Теперь я не боюсь спросить: присоединишься ли ты ко мне в предстоящих испытаниях?~ */ GOTO 151
  IF ~~ THEN REPLY #36591 /* ~Ну, это, по крайней мере, хорошие новости. Удачи.~ */ GOTO 157
  IF ~~ THEN REPLY #36592 /* ~Хорошо. Мне нужны твои способности.~ */ GOTO 153
END

IF ~~ THEN BEGIN 153 // from: 152.2
  SAY #36593 /* ~Не торопись! Почему ты думаешь, что это меня заинтересует? ЛАДНО, мне интересно. Но неужели нельзя было преподнести это так, будто еще не всё предрешено? Забудь. Сделаем это.~ [BD36593] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 154 // from: 149.3
  SAY #36596 /* ~Вау. Ладно, я тебя услышала. Это последний раз, когда ты слышишь меня. Вот и всё. Нира замолкает. Конец, эпилог, грандиозный финал.~ [BD36596] */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 155 // from:
  SAY #36597 /* ~Вот и всё. Нира замолкает. Конец, эпилог, грандиозный финал.~ [BD36597] */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 154.0 155.0
  SAY #36598 /* ~Как говорят дроу: «Л'алурл фаэрбол жах мримм д'ссинсс».~ [BD36598] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 21
END

IF ~~ THEN BEGIN 157 // from: 150.1 152.1
  SAY #36601 /* ~Спасибо. И тебе.~ [BD36601] */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 158 // from:
  SAY #66347 /* ~<CHARNAME>! Как продвигается исследование склепа?~ */
  IF ~~ THEN REPLY #66348 /* ~Было бы лучше, если бы ты присоединился ко мне.~ */ GOTO 159
  IF ~~ THEN REPLY #66349 /* ~Я был в мрачных гробницах, но не много. Оставайся здесь, возможно, ты мне позже понадобишься.~ */ GOTO 160
  IF ~~ THEN REPLY #66350 /* ~У меня нет времени на болтовню.Не мешай мне работать.~ */ GOTO 161
END

IF ~~ THEN BEGIN 159 // from: 158.0
  SAY #66351 /* ~Не самое лучшее приглашение, из тех, что у меня когда-либо были, но я приму его. Давай покажем этому Корлазу, что к чему.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 160 // from: 158.1
  SAY #66352 /* ~Если это то, чего ты хочешь, это то, что ты получишь. Чем меньше я вижу это место, тем лучше. Это cuh-reeeee-PEE.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 161 // from: 158.2
  SAY #66353 /* ~Конечно, я могу это сделать. Никаких проблем. Я оставляю тебя с твоей работой.~ */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0
  SAY #66354 /* ~Так ты здесь... рабочий...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 163 // from:
  SAY #36632 /* ~Эй, <CHARNAME>.~ [BD36632] */
  IF ~~ THEN REPLY #36633 /* ~Нира. Я хочу, чтобы ты присоединилась ко мне.~ */ GOTO 165
  IF ~~ THEN REPLY #36634 /* ~Как дела, Нира?~ */ GOTO 166
  IF ~~ THEN REPLY #36635 /* ~Не сейчас, Нира.~ */ GOTO 164
END

IF ~~ THEN BEGIN 164 // from: 163.2
  SAY #36636 /* ~Чуть позже, <CHARNAME>. У меня еще есть пара дел.~ [BD36636] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 165 // from: 163.0
  SAY #36637 /* ~Это я могу.~ [BD36637] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 166 // from: 163.1
  SAY #36638 /* ~Бывало лучше, а бывало и хуже.~ [BD36638] */
  IF ~~ THEN REPLY #36639 /* ~Пусть хорошее улучшается, а плохое уменьшается.~ */ GOTO 170
  IF ~~ THEN REPLY #36640 /* ~Возможно, я смогу всё немного изменить к лучшему. Идем со мной.~ */ GOTO 167
  IF ~~ THEN REPLY #36641 /* ~Тебе бы чуть больше первого.~ */ GOTO 171
END

IF ~~ THEN BEGIN 167 // from: 166.1
  SAY #36642 /* ~О да, ведь пойти с тобой — это ТАКАЯ честь.~ [BD36642] */
  IF ~~ THEN REPLY #36643 /* ~Ты меня ранила, Нира.~ */ GOTO 173
  IF ~~ THEN REPLY #36644 /* ~Это такая разновидность чести...~ */ GOTO 169
  IF ~~ THEN REPLY #36645 /* ~Было бы разумно относиться к этому без сарказма.~ */ GOTO 168
END

IF ~~ THEN BEGIN 168 // from: 167.2
  SAY #36646 /* ~Мне еще не встречались те, кто счел бы меня разумной. Я пойду с тобой.~ [BD36646] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 169 // from: 167.1
  SAY #36647 /* ~Ага, хорошо. Я в деле.~ [BD36647] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 170 // from: 166.0
  SAY #36648 /* ~Спасибо. И тебе того же.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from: 166.2
  SAY #36649 /* ~Ага. Но я всё еще НАДЕЮСЬ на нечто большее, понятно?~ [BD36649] */
  IF ~~ THEN GOTO 172
END

IF ~~ THEN BEGIN 172 // from: 171.0
  SAY #36650 /* ~Хорошо, будь проще. Думаю, мы еще увидимся.~ [BD36650] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 173 // from: 167.0
  SAY #36651 /* ~Что ж, возможно я смогла бы залечить эту рану, сделав так, как ты скажешь. Можешь на меня рассчитывать.~ [BD36651] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
