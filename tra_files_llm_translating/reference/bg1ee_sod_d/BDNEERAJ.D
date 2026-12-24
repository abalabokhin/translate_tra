// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNEERAJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNEERAJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #46167 /* ~Ладно. Я хороший. Хороший. Я хороший.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #35963 /* ~Тише, <CHARNAME>! Вообще-то мне нужно немного сока из репы — это очередной компонент зелья, которое заставит Адоя замолчать. Ох, только не сейчас, Адой. Я работаю.~ [BD35963] */
  IF ~~ THEN EXTERN ~BDWILHEL~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #35965 /* ~Подожди! Вообще-то мне нужно немного сока из репы.~ [BD35965] */
  IF ~~ THEN EXTERN ~BDWILHEL~ 2
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 71
END

IF ~~ THEN BEGIN 3 // from:
  SAY #35967 /* ~Хорошо, как скажешь.~ [BD35967] */
  IF ~~ THEN EXTERN ~BDWILHEL~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #35984 /* ~Ну ладно, беру.~ [BD35984] */
  IF ~~ THEN EXTERN ~BDWILHEL~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #35986 /* ~Одну порцию сока из репы, пожалуйста.~ [BD35986] */
  IF ~~ THEN EXTERN ~BDWILHEL~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #40056 /* ~О-о-о, я чувствую магию.~ [BD40056] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 66
END

IF ~  Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
HasItem("bdfeath","Vichand_stash")
Range("Vichand_stash",15)
!See([ENEMY])
OR(4)
Global("bd_crusaders_retreat","bd2000",1)
Dead("bdvichan")
StateCheck("bdvichan",STATE_SLEEPING)
!Range("bdvichan",25)
OR(4)
Dead("bdbsent1")
!Range("bdbsent1",25)
!Global("bd_guard_stash","bd2000",2)
Global("bd_crusaders_retreat","bd2000",1)
~ THEN BEGIN 7 // from:
  SAY #36008 /* ~Смотри, вон, на той тележке.~ */
  IF ~~ THEN REPLY #36009 /* ~В чём дело?~ */ GOTO 11
  IF ~~ THEN REPLY #36010 /* ~Эта... эта телега до верху набита свитками! О боги, что за чудеса вы мне явили!~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #36011 /* ~Плесневелая бумага и прочий бесполезный мусор.~ */ EXTERN ~BDEDWINJ~ 70
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #36011 /* ~Плесневелая бумага и прочий бесполезный мусор.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #36012 /* ~Умерь сарказм, <CHARNAME>. Это перо из крыла планетара. И ТЕБЕ БЫ СТОИЛО УНЯТЬ САРКАЗМ, АДОЙ!~ [BD36012] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #36013 /* ~Это перо — еще один шаг на пути к извлечению Адоя из... да где бы он там ни был, и, в то же время, из моей жизни.~ [BD36013] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.0 12.0
  SAY #36014 /* ~Да? Ну, я тоже не буду по тебе скучать.~ [BD36014] */
  IF ~~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath","neera",0,0,0)
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath","neera",0,0,0)
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath","neera",0,0,0)
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.0
  SAY #36015 /* ~Перо из крыла планетара. Еще один... ЗАТКНИСЬ, ЗАТКНИСЬ, ЗАТКНИСЬ, ЗАТКНИСЬ! Извини. Как я ПЫТАЛАСЬ сказать, перо — это следующий шаг на пути к извлечению ЭТОГО парня ИЗ МОЕЙ ГОЛОВЫ.~ [BD36015] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 7.3
  SAY #36018 /* ~Меня не волнует плесневелая бумага. Это то самое перо, которое мне было нужно. Перо планетара... О, РАДИ ВСЕГО СВЯТОГО, ТЫ ЗАТКНЕШЬСЯ СЕГОДНЯ? Прости. Как я ПЫТАЛАСЬ сказать, перо — это следующий шаг на пути к извлечению ЭТОГО парня ИЗ МОЕЙ ГОЛОВЫ.~ [BD36018] */
  IF ~~ THEN GOTO 10
END

IF ~  Global("bd_neera_has_feather","global",0)
OR(2)
Global("bd_neera_plot","global",5)
Global("bd_neera_plot","global",11)
PartyHasItem("BDFEATH")
~ THEN BEGIN 13 // from:
  SAY #36165 /* ~Да! Еще на один шаг ближе к изгнанию кое-кого. Ты знаешь, о ком я говорю, Адой...~ [BD36165] */
  IF ~~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
AddJournalEntry(59546,QUEST)
DisplayStringHead(Myself,36026)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",1)
!HasItem("bdfeath",Myself)
~ THEN BEGIN 14 // from:
  SAY #36652 /* ~Эй, погоди, пока мы не ушли — тебе удалось достать перо из крыла планетара или нет?~ [BD36652] */
  IF ~~ THEN REPLY #36653 /* ~Ну, вообще-то да.~ */ DO ~SetGlobal("bd_neera_plot","global",5)
~ GOTO 15
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #36654 /* ~У меня есть одно, но для чего тебе оно вообще нужно? ~ */ DO ~SetGlobal("bd_neera_plot","global",5)
~ GOTO 17
  IF ~  !PartyHasItem("bdfeath")
~ THEN REPLY #36655 /* ~Извини, но нет.~ */ DO ~SetGlobal("bd_neera_plot","global",5)
~ GOTO 21
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #36656 /* ~Правда?~ [BD36656] */
  IF ~~ THEN REPLY #36657 /* ~Нет, это шутка. Прости.~ */ GOTO 16
  IF ~~ THEN REPLY #36658 /* ~Нет. Что, во имя Девяти Кругов Ада, мне делать с крылом планетара? Щекотать дэва?~ */ GOTO 16
  IF ~  PartyHasItem("bdfeath")
~ THEN REPLY #36659 /* ~Да. У Красного Волшебника из лагеря освободителей завалялось одно. Зачем оно тебе?~ */ GOTO 21
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #36664 /* ~Похоже, что Адой еще не самый ужасный среди нас.~ [BD36664] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 17 // from: 14.1
  SAY #36660 /* ~Есть? Это же ВЕЛИКОЛЕПНО!~ */
  IF ~~ THEN REPLY #36661 /* ~Вот, возьми. Но что ты будешь с ним делать?~ */ DO ~TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
~ GOTO 21
  IF ~~ THEN REPLY #36662 /* ~Оно может стать твоим за жалкие 50 монет.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #36695 /* ~По рукам. Возьми.~ */
  IF ~~ THEN REPLY #36663 /* ~Вот, возьми. Но не могу не спросить: что ты будешь с ним делать?~ */ DO ~TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
GiveGoldForce(50)
AddJournalEntry(59546,QUEST)
~ GOTO 21
  IF ~~ THEN REPLY #60751 /* ~Терпение, Нира. Хорошие вещи случаются с теми, кто умеет ждать. Вот твоё перо.~ */ DO ~TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
GiveGoldForce(50)
AddJournalEntry(59546,QUEST)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #60752 /* ~Не знаю, как долго я ещё СМОГУ ждать. Я здесь схожу с ума. Нет, даже хуже - у меня словно раздвоение личности.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 16.0
  SAY #36665 /* ~НЕТ, АДОЙ, ТЫ ВСЁ РАВНО МНЕ НЕ НРАВИШЬСЯ! ЭТО БЫЛО ОБРАЗНОЕ ВЫРАЖЕНИЕ!~ [BD36665] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 14.2 15.2 17.0 18.0 19.0 20.0
  SAY #36666 /* ~Я собираюсь собрать ингредиенты для... эй, я тут РАЗГОВАРИВАЮ... для зелья, которое ЗАСТАВИТ ЕГО ЗАТКНУТЬСЯ НАКОНЕЦ! Его зовут Адой. Ну, тот самый голос из моей головы, КОТОРЫЙ НИКОГДА НЕ ПРЕКРАЩАЕТ БАЛАБОЛИТЬ!~ [BD36666] */
  IF ~~ THEN DO ~AddJournalEntry(59542,QUEST)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #36667 /* ~Помимо пера, мне нужна мертвая вода из под Моста Боарескира, за которой, собственно, я и пришла в это место. Также, мне нужна нога семиногого паука.~ [BD36667] */
  IF ~~ THEN GOTO 25
  IF ~  IsValidForPartyDialogue("MINSC")
!PartyHasItem("bdspider")
~ THEN EXTERN ~BDMINSCJ~ 55
  IF ~  IsValidForPartyDialogue("VOGHILN")
!PartyHasItem("bdspider")
~ THEN EXTERN ~BDVOGHIJ~ 18
END

IF ~~ THEN BEGIN 23 // from:
  SAY #36669 /* ~Честно? Это же просто замечательно!~ [BD36721] */
  IF ~~ THEN GOTO 25
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 55
END

IF ~~ THEN BEGIN 24 // from:
  SAY #36671 /* ~Я думаю до.~ [BD36671] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 22.0 23.0 24.0
  SAY #36672 /* ~Ну и еще мне понадобится немного белладонны, зелье восприятия и сок одной репы.~ [BD36672] */
  IF ~  !IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #36673 /* ~Кажется, мне попалось недавно зелье восприятия.~ */ GOTO 30
  IF ~  IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #36673 /* ~Кажется, мне попалось недавно зелье восприятия.~ */ EXTERN ~BDSAFANJ~ 58
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #36070 /* ~Похоже, Тимора улыбнулась тебе, Нира. У меня, вообще-то, уже есть нога семиногого паука. Вот, возьми.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 277
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70630 /* ~К счастью, у меня действительно есть немного сока репы.~ */ DO ~TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #37906 /* ~У меня есть цветок белладонны.~ */ DO ~TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #36549 /* ~Мне попалось перо из крыла планетара.~ */ DO ~TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("misc1i")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70635 /* ~У меня есть цветок беладонны, который я подобрал на острове оборотней...~ */ GOTO 26
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59553,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59553,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59552,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59553,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59546,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
TakePartyItem("bdfeath")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
PartyHasItem("bdfeath")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
TakePartyItem("bdjuice")
TakePartyItem("bdbellad")
TakePartyItem("bdfeath")
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
DestroyItem("bdspider")
DestroyItem("bdjuice")
DestroyItem("bdbellad")
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",5)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_feather","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59546,QUEST)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 32
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #36675 /* ~Не сомневаюсь, ты их найдешь, Нира.~ */ GOTO 27
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
!PartyHasItem("bdfeath")
~ THEN REPLY #36676 /* ~Вообще-то, у меня пока нет ничего из твоего списка, но пойдём со мной и вместе мы найдём всё, что нужно, обещаю.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.6
  SAY #70636 /* ~Мне нужна СВЕЖАЯ беладонна, я не этот высушенный гербарий, собранный сто лет назад.~ */
  IF ~~ THEN REPLY #36675 /* ~Не сомневаюсь, ты их найдешь, Нира.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.33 25.34 26.0 28.0 46.0
  SAY #36677 /* ~Надеюсь, так и будет, <CHARNAME>. И надеюсь, что СКОРО.~ [BD36677] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.3 25.4 25.5 25.7 25.8 25.9 25.10 25.11 25.12 25.13 25.14 25.15 25.16 25.17 25.18 25.19 25.20 25.21 25.22 25.23 25.24 25.25 25.26 25.27 25.28 25.29 25.30 25.31 30.0 30.1 33.0
  SAY #36678 /* ~Надеюсь, я не слишком забегаю вперед, но по-моему я люблю тебя.~ [BD36678] */
  IF ~  !Global("bd_neera_has_belladonna","global",1)
!Global("bd_neera_has_feather","global",1)
!Global("bd_neera_has_potion","global",1)
!Global("bd_neera_has_juice","global",1)
!Global("bd_neera_has_spider","global",1)
~ THEN REPLY #36679 /* ~Мы найдем всё, что тебе нужно. Обещаю.~ */ GOTO 27
  IF ~~ THEN REPLY #36680 /* ~Так и должно быть, если ты здраво мыслишь.~ */ GOTO 34
END

IF ~~ THEN BEGIN 29 // from:
  SAY #36682 /* ~Вообще-то я полуэльфийка, дамочка. И поверь, в моей голове сейчас хватает раздражающих голосов, так что не стоит добавлять туда еще твой.~ [BD36682] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 25.0 29.0
  SAY #36683 /* ~Ты дашь мне зелье, <CHARNAME>?~ [BD36683] */
  IF ~  !PartyHasItem("potn39")
~ THEN REPLY #36684 /* ~Да, сразу, как только достану его.~ */ GOTO 28
  IF ~  PartyHasItem("potn39")
~ THEN REPLY #36685 /* ~Разумеется.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59552,QUEST)
~ GOTO 28
  IF ~  PartyHasItem("potn39")
~ THEN REPLY #36686 /* ~Только в обмен на нечто равноценное.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.2
  SAY #36687 /* ~По рукам. Забирай.~ */
  IF ~~ THEN DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
GiveItemCreate("potn34",Player1,1,0,0)
AddJournalEntry(59552,QUEST)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 25.32 31.0
  SAY #36688 /* ~О, да. Я уже в предвкушении... Наслаждайся моей головой, Адой. Надолго ты в ней не задержишься.~ [BD36688] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #36689 /* ~Спасибо, <CHARNAME>. Я правда ценю это. Ты даже не представляешь насколько.~ [BD36689] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 34 // from: 28.1 46.1
  SAY #36690 /* ~Не забывай, что ты говоришь с девушкой, которая слышит голоса в своей голове.~ [BD36690] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #36691 /* ~Один голос, как минимум. Один РАЗДРАЖАЮЩИЙ, НАПРЯГАЮЩИЙ, ВОЗМУТИТЕЛЬНЫЙ ГОЛОС!~ [BD36691] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_neera_plot","global",1)
HasItem("bdfeath",Myself)
~ THEN BEGIN 36 // from:
  SAY #36713 /* ~Перо из крыла планетара? Ты словно читаешь мои мысли, <CHARNAME>.~ [BD36713] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",5)
DestroyItem("bdfeath")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_feather","global",1)
AddJournalEntry(59546,QUEST)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #36714 /* ~Я не возражаю, когда это делаешь ты, В ОТЛИЧИЕ ОТ ЕЩЕ КОЕ-КОГО. ДА, АДОЙ, Я ГОВОРЮ О ТЕБЕ.~ [BD36714] */
  IF ~~ THEN REPLY #36715 /* ~Читаю твои мысли? Я не понимаю.~ */ GOTO 39
  IF ~~ THEN REPLY #36716 /* ~Читаю твои мысли? Ну уж нет. Я не знаю, что творится в твоей голове, и НЕ ХОЧУ знать.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.1
  SAY #36717 /* ~И правильно. Пожалуй, тебе не вынести того, что в ней происходит. Лишь боги знают о моих проблемах, но я к ним уже привыкла. Ко всем, кроме одной, естественно.~ [BD36717] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 37.0 38.0
  SAY #36718 /* ~Я пытаюсь достать ингредиенты для... эй, я тут РАЗГОВАРИВАТЬ пытаюсь... для зелья, которое НАКОНЕЦ ЗАТКНЕТ ЕГО! Перо — один из них.~ [BD36718] */
  IF ~~ THEN DO ~AddJournalEntry(59542,QUEST)
~ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #36719 /* ~Помимо пера, мне нужна мертвая вода из под Моста Боарескира, за которой, собственно, я и пришла в это место. Также, мне нужна нога семиногого паука.~ [BD36719] */
  IF ~~ THEN GOTO 43
  IF ~  IsValidForPartyDialogue("MINSC")
!PartyHasItem("bdspider")
~ THEN EXTERN ~BDMINSCJ~ 56
  IF ~  IsValidForPartyDialogue("VOGHILN")
!PartyHasItem("bdspider")
~ THEN EXTERN ~BDVOGHIJ~ 19
END

IF ~~ THEN BEGIN 41 // from:
  SAY #36721 /* ~Правда? Это же замечательно!~ [BD36721] */
  IF ~~ THEN GOTO 43
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 56
END

IF ~~ THEN BEGIN 42 // from:
  SAY #36722 /* ~До, я думаю.~ [BD36722] */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 40.0 41.0 42.0
  SAY #36723 /* ~Еще мне потребуется немного белладонны, зелье восприятия и сок одной репы.~ [BD36723] */
  IF ~  !IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #36673 /* ~Кажется, мне попалось недавно зелье восприятия.~ */ GOTO 48
  IF ~  IsValidForPartyDialogue("safana")
PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #36673 /* ~Кажется, мне попалось недавно зелье восприятия.~ */ EXTERN ~BDSAFANJ~ 59
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #36070 /* ~Похоже, Тимора улыбнулась тебе, Нира. У меня, вообще-то, уже есть нога семиногого паука. Вот, возьми.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 277
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #70630 /* ~К счастью, у меня действительно есть немного сока репы.~ */ DO ~TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(70637,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #37906 /* ~У меня есть цветок белладонны.~ */ DO ~TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
PartyHasItem("misc1i")
~ THEN REPLY #70635 /* ~У меня есть цветок беладонны, который я подобрал на острове оборотней...~ */ GOTO 44
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",2)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(70637,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59553,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
!PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
~ GOTO 46
  IF ~  !PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",3)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_spider","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
AddJournalEntry(59551,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59553,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
PartyHasItem("bdspider")
PartyHasItem("bdjuice")
PartyHasItem("bdbellad")
~ THEN REPLY #70631 /* ~Я могу помочь тебе. Вот, возьми, что тебе нужно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
TakePartyItem("bdspider")
DestroyItem("bdspider")
TakePartyItem("bdjuice")
DestroyItem("bdjuice")
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
IncrementGlobal("bd_neera_items","global",4)
SetGlobal("bd_neera_has_potion","global",1)
SetGlobal("bd_neera_has_juice","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59553,QUEST)
AddJournalEntry(70637,QUEST)
AddJournalEntry(59552,QUEST)
AddJournalEntry(59551,QUEST)
~ GOTO 50
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #36675 /* ~Не сомневаюсь, ты их найдешь, Нира.~ */ GOTO 45
  IF ~  !PartyHasItem("potn39")
!PartyHasItem("bdspider")
!PartyHasItem("bdjuice")
!PartyHasItem("bdbellad")
~ THEN REPLY #36726 /* ~У меня нет ничего из твоего списка, но ты можешь пойти со мной, и вместе мы соберем всё, что тебе нужно, обещаю.~ */ GOTO 45
END

IF ~~ THEN BEGIN 44 // from: 43.5
  SAY #70636 /* ~Мне нужна СВЕЖАЯ беладонна, я не этот высушенный гербарий, собранный сто лет назад.~ */
  IF ~~ THEN REPLY #36675 /* ~Не сомневаюсь, ты их найдешь, Нира.~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 43.17 43.18 44.0
  SAY #36727 /* ~Надеюсь, так и будет, <CHARNAME>. И надеюсь, что СКОРО.~ [BD36727] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 46 // from: 43.3 43.4 43.6 43.7 43.8 43.9 43.10 43.11 43.12 43.13 43.14 43.15 48.0 48.1 51.0
  SAY #36728 /* ~Надеюсь, я не слишком забегаю вперед, но по-моему я люблю тебя.~ [BD36728] */
  IF ~  !Global("bd_neera_has_belladonna","global",1)
!Global("bd_neera_has_feather","global",1)
!Global("bd_neera_has_potion","global",1)
!Global("bd_neera_has_juice","global",1)
!Global("bd_neera_has_spider","global",1)
~ THEN REPLY #36729 /* ~Мы найдем оставшиеся ингредиенты. Обещаю.~ */ GOTO 27
  IF ~~ THEN REPLY #36730 /* ~Так и должно быть, если ты здраво мыслишь.~ */ GOTO 34
END

IF ~~ THEN BEGIN 47 // from:
  SAY #36732 /* ~Вообще-то, я полуэльфийка, дамочка. И в моей голове и так слишком много раздражающих голосов, чтобы там звучал еще и твой.~ [BD36732] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 43.0 47.0
  SAY #36733 /* ~Ты дашь мне зелье, <CHARNAME>?~ [BD36733] */
  IF ~  !PartyHasItem("potn39")
~ THEN REPLY #36734 /* ~Да, сразу, как только достану его.~ */ GOTO 46
  IF ~  PartyHasItem("potn39")
~ THEN REPLY #36735 /* ~Конечно.~ */ DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
AddJournalEntry(59552,QUEST)
~ GOTO 46
  IF ~  PartyHasItem("potn39")
~ THEN REPLY #36736 /* ~Только в обмен на нечто равноценное.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.2
  SAY #36737 /* ~По рукам. Забирай.~ */
  IF ~~ THEN DO ~TakePartyItemNum("potn39",1)
DestroyItem("potn39")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
GiveItemCreate("potn34",Player1,1,0,0)
AddJournalEntry(59552,QUEST)
~ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 43.16 49.0
  SAY #36738 /* ~О, да. Я уже в предвкушении... Наслаждайся моей головой, Адой. Надолго ты в ней не задержишься.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #36739 /* ~Спасибо, <CHARNAME>. Я правда ценю это. Ты даже не представляешь насколько.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 52 // from:
  SAY #36740 /* ~Не забывай, что ты говоришь с девушкой, которая слышит голоса в своей голове.~ [BD36740] */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #36741 /* ~Вообще-то, один голос. Один РАЗДРАЖАЮЩИЙ, НАПРЯГАЮЩИЙ, ВОЗМУТИТЕЛЬНЫЙ ГОЛОС!~ [BD36741] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT1","BD0114",0)
Global("bd_neera_has_spider","global",0)
!HasItem("bdspider",Myself)
~ THEN BEGIN 54 // from:
  SAY #47202 /* ~Хорошо. ДАВАЙТЕ СДЕЛАЕМ ЭТО!~ */
  IF ~~ THEN DO ~SetGlobal("BD_POINT1","BD0114",1)
~ EXIT
END

IF ~  Global("bd_neera_has_potion","global",0)
OR(2)
Global("bd_neera_plot","global",5)
Global("bd_neera_plot","global",11)
PartyHasItem("potn39")
~ THEN BEGIN 55 // from:
  SAY #40079 /* ~ДА, У НАС ЕСТЬ ЗЕЛЬЕ. Я СЛЫШАЛА ТЕБЯ. Прости, <CHARNAME>. Теперь нам просто нужно найти остальные ингредиенты.~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
AddJournalEntry(59552,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
AddJournalEntry(59552,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
AddJournalEntry(59552,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_potion","global",1)
TakePartyItemNum("potn39",1)
DestroyItem("potn39")
AddJournalEntry(59552,QUEST)
~ EXIT
END

IF ~  Global("bd_neera_has_belladonna","global",0)
OR(2)
Global("bd_neera_plot","global",5)
Global("bd_neera_plot","global",11)
PartyHasItem("bdbellad")
~ THEN BEGIN 56 // from:
  SAY #40080 /* ~Белладонна ядовита, <CHARNAME>. Будь осторожнее с ней. Я рада, что мы ее нашли. На один ингредиент меньше.~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
AddJournalEntry(59553,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
AddJournalEntry(59553,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
AddJournalEntry(59553,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_belladonna","global",1)
TakePartyItem("bdbellad")
DestroyItem("bdbellad")
AddJournalEntry(59553,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #37259 /* ~Как холодно. Я имею в виду, очень холодно. Есть снег, есть лед, а следом в этом списке... ты.~ */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 34
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 31
END

IF ~~ THEN BEGIN 58 // from:
  SAY #38682 /* ~О-о-о, нет, <CHARNAME>. Нет, нет, нет. Плохая идея.~ [BD38682] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 36
END

IF ~~ THEN BEGIN 59 // from:
  SAY #38755 /* ~Здесь всё горит...~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #38756 /* ~Это не моя вина.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #39825 /* ~Тьфу. ТЬФУ. ТЬФУ-У-У-У-У-У-У. Держи свои лапы при себе.~ */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 54
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 55
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 56
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 57
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 62 // from:
  SAY #38983 /* ~Полуэльфийка.~ [BD59477] */
  IF ~~ THEN EXTERN ~BDTHRIX~ 131
END

IF ~~ THEN BEGIN 63 // from:
  SAY #39012 /* ~Как холодно. Я имею в виду, очень холодно. Есть снег, есть лед, а следом в этом списке... ты.~ [BD39012] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 64 // from:
  SAY #39081 /* ~Это... именно это... ты это сделал<PRO_HIMHER> случайно или на самом деле ХОЧЕШЬ, чтобы окружающие ненавидели и боялись тебя?~ [BD53269] */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Neera","bd4500",3)
~ EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #39335 /* ~Один путь — наверх.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from:
  SAY #39407 /* ~Мне кажется, меня сейчас стошнит. Это происходит не на самом деле, так ведь? Ты не... на самом деле... и перед всеми!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from:
  SAY #40694 /* ~Ты шутишь. Да? Скажи мне, что ты шутишь.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 125
END

IF ~  Global("bd_NeeraRomance1","GLOBAL",1)
~ THEN BEGIN 68 // from:
  SAY #52922 /* ~Итак, <CHARNAME>... давно не виделись. Ну, не так уж и давно, несколько секунд назад, на самом деле... но... как дела?~ [BD52922] */
  IF ~~ THEN REPLY #52923 /* ~У меня всё... хорошо. Учитывая обстоятельства.~ */ DO ~SetGlobal("bd_NeeraRomance1","GLOBAL",2)
~ GOTO 85
  IF ~~ THEN REPLY #52924 /* ~Помимо сумасшедшей и её армии фанатиков, которые хотят меня убить? Всё в порядке. Как у тебя?~ */ DO ~SetGlobal("bd_NeeraRomance1","GLOBAL",2)
~ GOTO 75
  IF ~~ THEN REPLY #52925 /* ~Почему ты спрашиваешь?~ */ DO ~SetGlobal("bd_NeeraRomance1","GLOBAL",2)
~ GOTO 70
  IF ~~ THEN REPLY #52926 /* ~Будут лучше без обсуждений того, как у меня дела.~ */ DO ~SetGlobal("bd_NeeraRomance1","GLOBAL",2)
SetGlobal("bd_neera_romanceactive","global",3)
~ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.3 70.3 75.3 79.3
  SAY #52927 /* ~Ага, хорошо, ты не хочешь разговаривать. Я поняла. Просто запомни следующее. Независимо от того, с чем тебе придётся столкнуться, тебе не обязательно сталкиваться с этим в одиночку. Если тебе захочется поговорить... я рядом.~ [BD52927] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 68.2 85.0
  SAY #52928 /* ~Просто ты выглядишь как-то... по-другому.~ [BD52928] */
  IF ~~ THEN REPLY #52929 /* ~Если так, то это просто из-за неприятной ситуации. В остальном всё без изменений.~ */ GOTO 71
  IF ~~ THEN REPLY #52930 /* ~Когда некий сумасшедший паладин жаждет твоей смерти, это, как правило, меняет мировоззрение.~ */ GOTO 86
  IF ~~ THEN REPLY #52931 /* ~Обстоятельства меняются. Я нет. Всё, что ты видишь во мне сейчас — результат твоего собственного сверхактивного воображения.~ */ GOTO 71
  IF ~~ THEN REPLY #52932 /* ~Тебе следует сосредоточиться на Каэлар. Или, возможно, на Адое. Что же касается меня, то любые изменения... не имеют значения.~ */ GOTO 69
END

IF ~~ THEN BEGIN 71 // from: 70.0 70.2
  SAY #52933 /* ~Я так не думаю. В тебе что-то есть, я... я не хочу говорить, что мрак, но я только что сказала, так, что уже слишком поздно.~ [BD52933] */
  IF ~~ THEN REPLY #52934 /* ~Я дитя Баала. Мрак у меня в крови.~ */ GOTO 79
  IF ~~ THEN REPLY #52935 /* ~Если у тебя с этим проблемы, Нира, ты можешь идти.~ */ GOTO 73
  IF ~~ THEN REPLY #52936 /* ~Мрачные времена навевают мрачные мысли.~ */ GOTO 72
  IF ~~ THEN REPLY #52937 /* ~Если я сейчас выгляжу мрачнее, чем тогда, когда мы в последний раз виделись, это только потому, что ты теперь смотришь на меня открытыми глазами.~ */ GOTO 74
END

IF ~~ THEN BEGIN 72 // from: 71.2
  SAY #52938 /* ~Только не утони в этих мыслях, хорошо?~ [BD52938] */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 73 // from: 71.1
  SAY #52939 /* ~До тебя действительно не доходит, да? Друзья ПОМОГАЮТ друзьям с их проблемами.~ [BD52939] */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 74 // from: 71.3 77.0
  SAY #52940 /* ~Не уверена, что мне нравится эта новая версия тебя. Или старая. Какая бы из них не говорила со мной сейчас. Я... я перестану разговаривать с вами обоими на некоторое время.~ [BD52940] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from: 68.1
  SAY #52941 /* ~Тебя же всё равно не волнует ответ, не так ли?~ [BD52941] */
  IF ~~ THEN REPLY #52942 /* ~Прости меня, Нира. Я не хотел<PRO_HIMHER> нагрубить. Просто было трудное время.~ */ GOTO 78
  IF ~~ THEN REPLY #52943 /* ~Нет, пожалуйста, скажи мне. Каждая клеточка моего тела полна желанием поговорить о твоих чувствах.~ */ GOTO 76
  IF ~~ THEN REPLY #52944 /* ~Не особенно.~ */ GOTO 77
  IF ~~ THEN REPLY #52945 /* ~Как мы себя чувствуем... несущественно. Не имеет значения. Важно только то, что мы делаем.~ */ GOTO 69
END

IF ~~ THEN BEGIN 76 // from: 75.1
  SAY #52946 /* ~Мне так хотелось тебе рассказать всё о них в мельчайших подробностях только потому, что знаю, что это тебя волнует.~ [BD52946] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 75.2 76.0 78.2
  SAY #52947 /* ~Ты меняешься, <CHARNAME>. Становишься... мрачнее. Или, может быть, это уже давно, а я только сейчас обратила внимание.~ [BD52947] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 78 // from: 75.0
  SAY #52948 /* ~Для большинства. Но тебе, похоже, чаще других достаётся остриём меча.~ [BD52948] */
  IF ~~ THEN REPLY #52949 /* ~Это просто неотъемлемая часть отпрысков Баала.~ */ GOTO 79
  IF ~~ THEN REPLY #52950 /* ~Удача всё же иногда мне улыбается.~ */ GOTO 89
  IF ~~ THEN REPLY #52951 /* ~Моё оружие разит гораздо чаще.~ */ GOTO 77
END

IF ~~ THEN BEGIN 79 // from: 71.0 78.0 86.0
  SAY #52952 /* ~Ты не твой отец, <CHARNAME>. Ты не похож<PRO_HIMHER> на него. Посмотри на всё хорошее, что ты сделал<PRO_HIMHER>.~ [BD52952] */
  IF ~~ THEN REPLY #52953 /* ~Я стараюсь. Правда. Просто иногда это трудно заметить.~ */ GOTO 80
  IF ~~ THEN REPLY #52954 /* ~Ты всегда знала, как подбодрить меня.~ */ GOTO 90
  IF ~~ THEN REPLY #52955 /* ~Представь сколько крови я пролил<PRO_HIMHER>, делая это.~ */ GOTO 80
  IF ~~ THEN REPLY #52956 /* ~Ты ступаешь на опасный путь, Нира. Тебе может не понравится, к чему это приведёт.~ */ GOTO 69
END

IF ~~ THEN BEGIN 80 // from: 79.0 79.2
  SAY #52957 /* ~Ты сделал<PRO_HIMHER> то, что нужно сделать. Как всегда. Ты постоянно несёшь на себе то бремя, которое возлагает на тебя мир. Жаль, но не могу ответить тем же.~ [BD52957] */
  IF ~~ THEN GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0
  SAY #52958 /* ~Кстати, о бремени, этот разговор слишком тяжёлый для меня. Но... если тебе нужно поговорить... я рядом. Хорошо?~ [BD52958] */
  IF ~~ THEN REPLY #52959 /* ~Спасибо, Нира.~ */ GOTO 82
  IF ~~ THEN REPLY #52960 /* ~Буду иметь в виду.~ */ GOTO 83
END

IF ~~ THEN BEGIN 82 // from: 81.0 87.0
  SAY #52961 /* ~В любое время.~ [BD52961] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from: 81.1 87.1
  SAY #52962 /* ~А может, «Спасибо, Нира», а затем «Пожалуйста, <CHARNAME>».~ [BD52962] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #52963 /* ~Просто пошутила. По большей части. Если понадоблюсь, ты знаешь, где найти меня.~ [BD52963] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 85 // from: 68.0
  SAY #52964 /* ~Все? Многое, что нужно учитывать. Можем ли мы просто учитывать БОЛЬШУЮ часть? Или только хорошее?~ [BD52964] */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 86 // from: 70.1
  SAY #52965 /* ~Полагаю, так и есть. К счастью, мне только остаётся полагать. Не знаю, как я бы себя почувствовала, пройдя милю в твоих сапогах. Наверное, побежала бы в противоположном направлении от тебя.~ [BD52965] */
  IF ~~ THEN REPLY #52966 /* ~Мне кажется, что я притягиваю неприятности. Подарок моего отца своему любимому ребёнку.~ */ GOTO 79
  IF ~~ THEN REPLY #52967 /* ~Да, ну, ты чувствительная персона. К сожалению, я — это я.~ */ GOTO 88
END

IF ~~ THEN BEGIN 87 // from: 72.0 73.0 88.0 89.0 90.0
  SAY #52968 /* ~Независимо от того, с чем придётся столкнуться, тебе не обязательно сталкиваться с этим в одиночку. Если тебе нужно поговорить... я рядом. Хорошо?~ [BD52968] */
  IF ~~ THEN REPLY #52969 /* ~Спасибо, Нира.~ */ GOTO 82
  IF ~~ THEN REPLY #52970 /* ~Буду иметь в виду.~ */ GOTO 83
END

IF ~~ THEN BEGIN 88 // from: 86.1
  SAY #52971 /* ~Мне кажется, что, пожалуй, впервые меня обвинили в чувствительности...~ [BD52971] */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 89 // from: 78.1
  SAY #52972 /* ~Да, но у тебя всегда получалось справиться с этим. Независимого от того, что мир бросает на тебя, ты продолжаешь идти. Не знаю, как ты это делаешь. Но есть кое-что, что тебе стоит знать...~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 90 // from: 79.1
  SAY #52973 /* ~Для этого я и здесь! Но серьёзно, <CHARNAME>...~ [BD52973] */
  IF ~~ THEN GOTO 87
END

IF ~  Global("bd_NeeraRomance2","GLOBAL",1)
~ THEN BEGIN 91 // from:
  SAY #52974 /* ~Заткнись, заткнись, заткнись, заткнись, заткнись, заткнись... «вздох»... заткнись.~ [BD52974] */
  IF ~~ THEN REPLY #52975 /* ~Я начинаю беспокоиться за тебя, Нира. Нам нужно вытащить этого дикого мага из твоей головы.~ */ DO ~SetGlobal("bd_NeeraRomance2","GLOBAL",2)
~ GOTO 95
  IF ~~ THEN REPLY #52976 /* ~Я так понимаю, Адой всё ещё тебя беспокоит?~ */ DO ~SetGlobal("bd_NeeraRomance2","GLOBAL",2)
~ GOTO 92
  IF ~~ THEN REPLY #52977 /* ~Я не собираюсь с тобой сейчас разговаривать, что, судя по всему, устроит нас обоих.~ */ DO ~SetGlobal("bd_NeeraRomance2","GLOBAL",2)
~ GOTO 113
END

IF ~~ THEN BEGIN 92 // from: 91.1
  SAY #52978 /* ~Клянусь, он сводит меня с ума, <CHARNAME>. ~ [BD52978] */
  IF ~~ THEN REPLY #52979 /* ~Ты сильная, Нира. Ты справишься. Скоро мы соберём ингредиенты для твоего зелья, и тогда ты освободишься от Адоя.~ */ GOTO 113
  IF ~~ THEN REPLY #52980 /* ~По крайне мере, ты близка к этому.~ */ GOTO 93
  IF ~~ THEN REPLY #52981 /* ~С чего ты взяла?~ */ GOTO 105
END

IF ~~ THEN BEGIN 93 // from: 92.1
  SAY #52982 /* ~ПРОДОЛЖАЙ ГОВОРИТЬ! Я НАЙДУ ТЕБЯ, А КОГДА НАЙДУ, ТЫ ПОЖАЛЕЕШЬ О ТОМ ДНЕ, КОГДА РОДИЛСЯ!~ [BD52982] */
  IF ~~ THEN REPLY #52983 /* ~Помни, что Адой точно такая же жертва в этом, как и ты. Я уверен<PRO_HIMHER>, что он совсем не в восторге от того, что застрял у тебя в голове.~ */ GOTO 114
  IF ~~ THEN REPLY #52984 /* ~Ага, я переступил<PRO_HIMHER> черту, не так ли?~ */ GOTO 96
  IF ~~ THEN REPLY #52985 /* ~Надеюсь, это было адресовано Адою.~ */ GOTO 94
  IF ~~ THEN REPLY #52986 /* ~Выкрикивать угрозы голосу в твоей голове. Конечно. Это, несомненно, поможет.~ */ GOTO 115
END

IF ~~ THEN BEGIN 94 // from: 93.2
  SAY #52987 /* ~Так и есть. Я и так знаю, где тебя найти. Но ещё раз скажи «близка» и Адой увидит то же, что ждёт его...~ [BD52987] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from: 91.0
  SAY #52988 /* ~Ой, ты так считаешь?~ [BD52988] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 93.1 95.0 115.0
  SAY #52989 /* ~Извини. Ты знаешь, что это не тебе...~ [BD52989] */
  IF ~~ THEN REPLY #52990 /* ~Надеюсь, что мой голос в твоей голове не повлияет на тебя так.~ */ GOTO 97
  IF ~~ THEN REPLY #52991 /* ~Знаю. Сейчас каждому из нас нелегко, не так ли?~ */ GOTO 117
  IF ~~ THEN REPLY #52992 /* ~Тем не менее, мы закончили разговор.~ */ GOTO 116
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #52993 /* ~Нет, когда я слышу твой голос, мне становится легче.~ [BD52993] */
  IF ~~ THEN REPLY #52994 /* ~Рад<PRO_HIMHER> слышать это. Я чувствую тоже самое.~ */ GOTO 108
  IF ~~ THEN REPLY #52995 /* ~Пожалуйста, скажи мне, что ты не слышишь моего голоса в своей голове, также как голос Адоя.~ */ GOTO 98
  IF ~~ THEN REPLY #52996 /* ~Так и должно быть.~ */ GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.1 97.2 108.1 108.2
  SAY #52997 /* ~И когда твой замечательный голос говорит что-то подобное, моё желание убивать возвращается.~ [BD52997] */
  IF ~~ THEN REPLY #52998 /* ~Извини. Мне не стоило шутить о твоей ситуации.~ */ GOTO 106
  IF ~~ THEN REPLY #52999 /* ~Замолкаю.~ */ GOTO 99
  IF ~~ THEN REPLY #53000 /* ~Используй его правильно. Сосредоточься на Каэлар и её уничтожении.~ */ GOTO 107
END

IF ~~ THEN BEGIN 99 // from: 98.1
  SAY #53001 /* ~Я не хочу именно этого. Я просто хотела, чтобы ты сказал<PRO_HIMHER> мне... сказал<PRO_HIMHER> бы, что всё будет в порядке.~ [BD53001] */
  IF ~~ THEN REPLY #53002 /* ~Будет намного лучше, чем просто в порядке, Нира. Для тебя, по крайне мере.~ */ GOTO 100
  IF ~~ THEN REPLY #53003 /* ~Всё будет в порядке?..~ */ GOTO 104
  IF ~~ THEN REPLY #53004 /* ~Ты хочешь, чтобы я солгал<PRO_HIMHER> тебе.~ */ GOTO 101
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #53005 /* ~Мне нравится, как это звучит. Я действительно надеюсь, что ты прав<PRO_HIMHER>.~ [BD53005] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 99.2
  SAY #53006 /* ~Я БЫ лгала, но эта идея стёрта в порошок, благодаря тебе. Ты вообще думаешь, прежде чем открыть рот?~ [BD53006] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #53007 /* ~Нет, не отвечай. Хватит с меня твоего голоса.~ [BD53007] */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0 105.0
  SAY #53008 /* ~А ТВОЕГО голоса мне уже хватит до конца жизни, Адой. НЕСКОЛЬКИХ жизней. Длинных таких, тех, которые с праправнуками. Вот сколько у меня твоего голоса.~ [BD53008] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from: 99.1
  SAY #53009 /* ~Проклятье, <CHARNAME>, можно же было хотя бы НЕМНОГО подыграть. Момент упущен.~ [BD53009] */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 92.2 104.0
  SAY #53010 /* ~Не говори больше. С меня хватит твоего голоса.~ [BD53010] */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 106 // from: 98.0
  SAY #53011 /* ~Ничего страшного. В конце концов, когда всё это закончится, я уверена, что оглянусь и посмеюсь.~ [BD53011] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 107 // from: 98.2
  SAY #53012 /* ~Сейчас тяжело сосредоточиться. Я должна поскорее найти остальные ингредиенты этого зелья.~ [BD53012] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from: 97.0
  SAY #53013 /* ~Правда? Мой голос заставляет тебя чувствовать себя хорошо?~ [BD53013] */
  IF ~~ THEN REPLY #53014 /* ~Это так. Очевидно, что сейчас не всё хорошо складывается, но когда ты здесь, то это становится терпимым.~ */ GOTO 109
  IF ~~ THEN REPLY #53015 /* ~Нет. А мой делает.~ */ GOTO 98
  IF ~~ THEN REPLY #53016 /* ~Да. Потому что я знаю, что он, в конце концов, замолкнет, и я наконец-то обрету покой.~ */ GOTO 98
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #53017 /* ~Делать вещи терпимыми... это то, что я делаю. Если бы я только могла избавиться от Адоя, моя жизнь снова стала бы терпимой...~ [BD53017] */
  IF ~~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0
  SAY #53018 /* ~Ах, кого я обманываю? Моя жизнь всегда была просто кошмар. Но она была тихим кошмаром, в моей голове звучали только голоса, которые могли ЗАТКНУТЬСЯ, ЗАТКНУТЬСЯ, ЗАТКНУТЬСЯ, по моему желанию.~ [BD53018] */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 111 // from: 110.0 113.0
  SAY #53019 /* ~Я скучаю по этим голосам. Особенно по той части, где они ЗАМОЛКАЮТ.~ [BD53019] */
  IF ~~ THEN GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0
  SAY #53020 /* ~СЧИТАЙ ЭТО НАМЁКОМ, АДОЙ. Да-а-а...~ [BD53020] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from: 91.2 92.0 114.0 116.0 117.0
  SAY #53021 /* ~Я помню, когда голоса в моей голове могли ЗАТКНУТЬСЯ! ЗАТКНУТЬСЯ! ЗАТКНУТЬ... СЯ! По моему желанию.~ [BD53021] */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 114 // from: 93.0
  SAY #53022 /* ~Я знаю, знаю. Просто... кажется, что он никогда не перестанет говорить!~ [BD53022] */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 115 // from: 93.3
  SAY #53023 /* ~И ТЫ тоже заткнись.~ [BD53023] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 116 // from: 96.2
  SAY #53024 /* ~Ох, не надо так, <CHARNAME>. Просто... мне нелегко, понимаешь?~ [BD53024] */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 117 // from: 96.1
  SAY #53025 /* ~Даже и не близко.~ [BD53025] */
  IF ~~ THEN GOTO 113
END

IF ~  Global("bd_NeeraRomance3","GLOBAL",1)
~ THEN BEGIN 118 // from:
  SAY #53026 /* ~Да, это должно сработать... стоит попробовать, так или иначе...~ [BD53026] */
  IF ~~ THEN DO ~SetGlobal("bd_NeeraRomance3","GLOBAL",2)
~ GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0
  SAY #53027 /* ~Эй, мне нужна помощь.~ [BD53027] */
  IF ~~ THEN REPLY #53028 /* ~Всё в порядке?~ */ GOTO 120
  IF ~~ THEN REPLY #53029 /* ~Правда? Я и не заметил<PRO_HIMHER>... Шучу! Не смотри на меня так.~ */ GOTO 121
  IF ~~ THEN REPLY #53030 /* ~Очевидно. Удачи в поисках.~ */ GOTO 122
END

IF ~~ THEN BEGIN 120 // from: 119.0
  SAY #53031 /* ~Отлично. Я просто... ПЫТАЮСЬ ПОЙМАТЬ МОМЕНТ. ЗАТКНИСЬ.~ [BD53031] */
  IF ~~ THEN GOTO 122
END

IF ~~ THEN BEGIN 121 // from: 119.1
  SAY #53032 /* ~Как смотрю? Я не понимаю, о чём ты... КЛЯНУСЬ БОГАМИ, Я ПЫТАЮСЬ ПОЙМАТЬ МОМЕНТ, ЗАТКНИСЬ... говоришь!~ [BD53032] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 122 // from: 119.2 120.0
  SAY #53033 /* ~Подожди, подожди, подожди, подожди! Подожди. Не оставляй меня. Пожалуйста?~ [BD53033] */
  IF ~~ THEN GOTO 124
END

IF ~~ THEN BEGIN 123 // from: 121.0
  SAY #53034 /* ~Послушай, буду с тобой честна.~ [BD53034] */
  IF ~~ THEN GOTO 124
END

IF ~~ THEN BEGIN 124 // from: 122.0 123.0
  SAY #53035 /* ~Мне надо отвлечь внимание. Чем-нибудь. Как-нибудь. Позарез.~ [BD53035] */
  IF ~~ THEN REPLY #53036 /* ~Насколько позарез?~ */ GOTO 126
  IF ~~ THEN REPLY #53037 /* ~Когда-нибудь пробовала спорт?~ */ GOTO 127
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #53038 /* ~Пыталась поговорить с Минском?~ */ GOTO 125
  IF ~~ THEN REPLY #53039 /* ~В отличие от тебя, я не могу позволить себе сейчас отвлечься.~ */ GOTO 128
  IF ~~ THEN REPLY #53040 /* ~Удачи в поисках. А сейчас, если позволишь, у меня есть важные дела.~ */ GOTO 133
END

IF ~~ THEN BEGIN 125 // from: 124.2
  SAY #53041 /* ~Минск! Да! Идеальное отвлечение. Отличная идея, <CHARNAME>. Благодарю.~ [BD53041] */
  IF ~~ THEN DO ~MoveToObject("Minsc")
~ EXIT
END

IF ~~ THEN BEGIN 126 // from: 124.0
  SAY #53042 /* ~Ух. Совсем позарез. По шкале от одного до десяти, где-то восемь. Сотен. Возможно, восемьсот пятьдесят.~ [BD53042] */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 127 // from: 124.1
  SAY #53043 /* ~Раньше я играла в мяч и мяч.~ [BD53043] */
  IF ~~ THEN REPLY #53044 /* ~«Мяч и мяч»? Это ещё что за спорт такой?~ */ GOTO 130
  IF ~~ THEN REPLY #53045 /* ~Тогда иди, сыграй мяч и мяч, и перестань меня беспокоить.~ */ GOTO 132
  IF ~~ THEN REPLY #53046 /* ~Мне пора.~ */ GOTO 133
END

IF ~~ THEN BEGIN 128 // from: 124.3
  SAY #53047 /* ~Нет, не уходи. Пожалуйста. Пожалуйста, пожалуйста, пожалуйста, пожалуйста, пожалуйста, пожа-а-а-алуйста.~ [BD53047] */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 126.0 128.0 131.0 132.0
  SAY #53048 /* ~Просто поговори со мной. Это всё, что я прошу. Просто дай мне послушать кого-нибудь, кроме... БОГИ, АДОЙ, ЗАТКНИСЬ К ДЬЯВОЛУ ИЛИ Я УБЬЮ ТЕБЯ В ГРУБОЙ МЕТАФОРИЧЕСКОЙ ПОЗЕ... «него».~ [BD53048] */
  IF ~~ THEN REPLY #53049 /* ~О чём ты хочешь поговорить?~ */ GOTO 134
  IF ~~ THEN REPLY #53050 /* ~Я с тобой разговариваю.~ */ GOTO 135
  IF ~~ THEN REPLY #53051 /* ~Я так думаю, что мне уже не нужно подчёркивать, как ты выглядишь, когда разговариваешь с Адоем, да?~ */ GOTO 136
END

IF ~~ THEN BEGIN 130 // from: 127.0
  SAY #53052 /* ~Ты начинаешь с двумя мячами, все встают в круг, далее ты бросаешь первый...~ [BD53052] */
  IF ~~ THEN GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #53053 /* ~На самом деле, забудь. Мяч и мяч была ужасной игрой. Я всегда теряла мячи, но я не могу терять какие-то вещи, МОГУ ЛИ, АДОЙ?~ [BD53053] */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 132 // from: 127.1
  SAY #53054 /* ~Нужна группа, чтобы играть в мяч и мяч, и пару шаров... РАДИ ВСЕХ СВЯТЫХ, ОСТАВЬ МЕНЯ В ПОКОЕ... и я всегда ненавидела эту игру.~ [BD53054] */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 133 // from: 124.4 127.2
  SAY #53055 /* ~Хорошо! Хорошо. Тогда оставь страдать меня. Я уверена, что ты будешь очень счастлив<PRO_HIMHER>, когда мой мозг потечёт через уши, ПОТОМУ ЧТО КТО-ТО НЕ ХОЧЕТ ЗАТКНУТЬСЯ!~ [BD53055] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 134 // from: 129.0
  SAY #53056 /* ~О, ты на самом деле готов<PRO_HIMHER> это сделать? Я думала, что нет. Над этим я ещё не задумывалась.~ [BD53056] */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 135 // from: 129.1
  SAY #53057 /* ~Точно. Ну...~ [BD53057] */
  IF ~~ THEN GOTO 136
END

IF ~~ THEN BEGIN 136 // from: 129.2 135.0
  SAY #53058 /* ~Я колеблюсь, <CHARNAME>.~ [BD53058] */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 137 // from: 134.0
  SAY #53059 /* ~Крестовый поход Каэлар, а? Что насчёт его?~ [BD53059] */
  IF ~~ THEN REPLY #53060 /* ~Если бы я знал<PRO_HIMHER>. Её цели кажутся благородными, но некоторые из её действий продолжают меня пугать.~ */ GOTO 138
  IF ~~ THEN REPLY #53061 /* ~Её уверенность впечатляет. Под этим подразумевается, что она совершенно безумна, как я могу себе представить.~ */ GOTO 139
  IF ~~ THEN REPLY #53062 /* ~Мне уже надоело говорить о Каэлар.~ */ GOTO 140
END

IF ~~ THEN BEGIN 138 // from: 137.0
  SAY #53063 /* ~Однако, нам не обязательно понимать её... Я ТЕБЯ ИГНОРИРУЮ... чтобы победить.~ [BD53063] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 139 // from: 137.1
  SAY #53064 /* ~Это то, что мне нравится в тебе, <CHARNAME>. У тебя всегда найдётся доброе слово, даже для твоих врагов. Её уверенность действительно впечатляет. Ага. У неё есть много уверенности...~ [BD53064] */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 140 // from: 137.2
  SAY #53065 /* ~Хорошо-о-о-о... Это не сработало.~ [BD53065] */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 141 // from: 138.0 139.0
  SAY #53066 /* ~Хорошо. Это не работает.~ [BD53066] */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 142 // from: 136.0 140.0 141.0
  SAY #53067 /* ~Но у меня есть идея. Просто помоги мне здесь...~ */
  IF ~~ THEN REPLY #53068 /* ~Что... ты делаешь?~ */ GOTO 144
  IF ~~ THEN REPLY #53069 /* ~Нира... я забочусь о тебе. Это так. Но я не хочу, чтобы это произошло. Только не так. Мы избавимся от Адоя, я обещаю тебе. Тебе просто нужно продержаться. Ты сможешь это сделать?~ */ GOTO 143
  IF ~~ THEN REPLY #53070 /* ~Я думаю, мне может понравиться эта идея.~ */ GOTO 144
  IF ~~ THEN REPLY #53071 /* ~Я так не думаю. Ты мне нужна, поэтому я балую твою эксцентричность. Но я не интересуюсь тобой в этом смысле.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ GOTO 145
END

IF ~~ THEN BEGIN 143 // from: 142.1
  SAY #53072 /* ~Девушка бросается на тебя, а так ты отвечаешь? Боги! К чему тебе столько, столько, столько БЛАГОРОДНОСТИ?~ [BD53072] */
  IF ~~ THEN GOTO 145
END

IF ~~ THEN BEGIN 144 // from: 142.0 142.2
  SAY #53073 /* ~Ш-ш-ш. Ш-ш-ш-ш-ш-ш-ш.~ [BD53073] */
  IF ~~ THEN GOTO 146
END

IF ~~ THEN BEGIN 145 // from: 142.3 143.0
  SAY #53074 /* ~Проклятье. Ладно. Хорошо. Как хочешь. Поговорим позже.~ [BD53074] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 146 // from: 144.0
  SAY #53075 /* ~М-м-м...~ [BD53075] */
  IF ~~ THEN REPLY #53076 /* ~У твоих губ медовый вкус. Как много ты выпила?~ */ GOTO 147
  IF ~~ THEN REPLY #53077 /* ~Ну, меня это определённо отвлекло. Сработало?~ */ GOTO 148
  IF ~~ THEN REPLY #53078 /* ~Вот это я называю отвлечением...~ */ GOTO 148
END

IF ~~ THEN BEGIN 147 // from: 146.0
  SAY #53079 /* ~Недостаточно. Ничто не может заставить его уйти. НИЧТО.~ [BD53079] */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 148 // from: 146.1 146.2 147.0
  SAY #53080 /* ~Ах. О боги, нет. ОН НАСЛАЖДАЛСЯ. ОН наслаждался этим. Ух. НЕ ХОРОШО, АДОЙ.~ [BD53080] */
  IF ~~ THEN GOTO 149
END

IF ~~ THEN BEGIN 149 // from: 148.0
  SAY #53081 /* ~Спасибо за попытку. Может быть, когда всё это закончится... ты и я, возможно, хорошо сработались бы.~ [BD53081] */
  IF ~~ THEN REPLY #53082 /* ~Конечно, или нет?~ */ GOTO 150
  IF ~~ THEN REPLY #53083 /* ~Тебе просто нужно продержаться, пока мы не избавимся от Адоя. Я знаю, что ты способна на это. Ты одна из самых сильных эльфиек, которых я когда-либо встречал<PRO_HIMHER>. Мы справимся с этим, Нира.~ */ GOTO 151
  IF ~~ THEN REPLY #53084 /* ~Мы закончили? У нас есть дела.~ */ GOTO 152
END

IF ~~ THEN BEGIN 150 // from: 149.0
  SAY #53085 /* ~Конечно. Только не тогда, когда у меня есть третье колесо, которое вращается, вращается и вращается в моей голове. Когда-нибудь, может быть, мы сможем побыть действительно одни. В одиночестве. Это было бы... это было бы здорово.~ [BD53085] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 151 // from: 149.1
  SAY #53086 /* ~Надеюсь, так и будет. И надеюсь, что СКОРО.~ [BD53086] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 152 // from: 149.2
  SAY #53087 /* ~Да! Дела. За работу!~ [BD53087] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_NeeraRomance4","GLOBAL",1)
Global("bd_neera_plot","global",15)
~ THEN BEGIN 153 // from:
  SAY #53113 /* ~Приходишь, убиваешь врага, уходишь, празднуешь. Всё в жизни должно быть таким простым.~ [BD53113] */
  IF ~~ THEN REPLY #53114 /* ~Это невозможно?~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 154
  IF ~~ THEN REPLY #53115 /* ~Похоже на то, что у тебя что-то на уме.~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 155
  IF ~~ THEN REPLY #53116 /* ~Простые удовольствия — самые лучшие. И лучше всего ими наслаждаться в тишине. Понимаешь?~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 157
END

IF ~~ THEN BEGIN 154 // from: 153.0
  SAY #53117 /* ~Не в моём мире. Во всяком случае, не сейчас.~ [BD53117] */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 155 // from: 153.1
  SAY #53118 /* ~Ага. В основном тот парень, от которого я недавно избавилась.~ [BD53118] */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 154.0 155.0
  SAY #53119 /* ~Я просто... ситуация с Адоем меня мучает. Как узнать, что твоё решение — правильное?~ [BD53119] */
  IF ~~ THEN REPLY #53120 /* ~Никак. Просто делай всё возможное и надейся, что этого достаточно.~ */ GOTO 158
  IF ~~ THEN REPLY #53121 /* ~Правильное решение то, которое принято лично тобой.~ */ GOTO 159
  IF ~~ THEN REPLY #53122 /* ~Что сделано, то сделано. Пусть это тебя больше не беспокоит.~ */ GOTO 160
END

IF ~~ THEN BEGIN 157 // from: 153.2
  SAY #53123 /* ~Ага. Понимаю. Забудь, что я что-то говорила.~ [BD53123] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 158 // from: 156.0
  SAY #53124 /* ~Ага. Надежда.~ [BD53124] */
  IF ~~ THEN GOTO 160
END

IF ~~ THEN BEGIN 159 // from: 156.1
  SAY #53125 /* ~Вот как ты это делаешь? Хотелось бы, чтобы у меня была твоя уверенность.~ [BD53125] */
  IF ~~ THEN GOTO 160
END

IF ~~ THEN BEGIN 160 // from: 156.2 158.0 159.0
  SAY #53126 /* ~Когда я оборвала связь с Адоем, на тот момент чувствовала, что это правильное решение. И до сих пор так считаю. Я ненавидела ощущение... беспомощности.~ [BD53126] */
  IF ~~ THEN GOTO 161
END

IF ~~ THEN BEGIN 161 // from: 160.0
  SAY #53127 /* ~Я ничего не могла поделать. Где бы он ни был, он был в ловушке. Единственное, что он мог сделать, это довести меня до безумия.~ [BD53127] */
  IF ~~ THEN REPLY #53128 /* ~Именно. Он почти свёл тебя с ума. Ты сделала то, что должна была сделать.~ */ GOTO 163
  IF ~~ THEN REPLY #53129 /* ~Тебе повезло, что он не довёл тебя дальше.~ */ GOTO 162
  IF ~~ THEN REPLY #53130 /* ~Лучше ты, чем я.~ */ GOTO 164
END

IF ~~ THEN BEGIN 162 // from: 161.1
  SAY #53131 /* ~Знаю. Знаю, что он этого не сделал. Я просто хотела сделать нечто... большее.~ [BD53131] */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 163 // from: 161.0
  SAY #53132 /* ~Я слышала каждую его мысль, но ничего не могла сделать для него.~ [BD53132] */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 164 // from: 161.2
  SAY #53133 /* ~Мда-а. Спасибо.~ [BD53133] */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 165 // from: 162.0 163.0 164.0
  SAY #53134 /* ~Я устала чувствовать себя беспомощной. Я покончила с этим. В следующий раз, я ПОМОГУ. Я найду способ.~ [BD53134] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",2)
~ EXIT
END

IF ~  Global("bd_NeeraRomance4","GLOBAL",1)
~ THEN BEGIN 166 // from:
  SAY #53088 /* ~Ты что-то знаешь, <CHARNAME>? ~ [BD53088] */
  IF ~~ THEN REPLY #53089 /* ~Кое-что. Хотя этого никогда не бывает достаточно.~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 167
  IF ~~ THEN REPLY #53090 /* ~Я много чего знаю. Мудрости мне не занимать.~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 168
  IF ~~ THEN REPLY #53091 /* ~Это не может подождать? Мы, как бы, торопимся.~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 169
  IF ~~ THEN REPLY #53092 /* ~Я знаю более чем достаточно, и у меня в данный момент нет желания добавлять к этому знанию ещё что-то. Если нам нужно поговорить, поговорим тогда, когда Каэлар будет в земле.~ */ DO ~SetGlobal("bd_NeeraRomance4","GLOBAL",2)
~ GOTO 178
END

IF ~~ THEN BEGIN 167 // from: 166.0 169.0
  SAY #53093 /* ~Ты мне нравишься. Благодаря тому, что ты только что сказал<PRO_HIMHER>, я очень рада, что ты рядом.~ [BD53093] */
  IF ~~ THEN GOTO 170
END

IF ~~ THEN BEGIN 168 // from: 166.1
  SAY #53094 /* ~Я хочу сказать что-то серьёзное, поэтому я пропущу последнее мимо ушей. Я очень рада, что ты рядом.~ [BD53094] */
  IF ~~ THEN GOTO 170
END

IF ~~ THEN BEGIN 169 // from: 166.2
  SAY #53095 /* ~Это займёт всего секунду.~ [BD53095] */
  IF ~~ THEN GOTO 167
END

IF ~~ THEN BEGIN 170 // from: 167.0 168.0
  SAY #53096 /* ~Я знаю, что в последнее время со мной было не так легко поладить. Или, знаешь. Не сойти с ума в такой ситуации.~ [BD53096] */
  IF ~~ THEN REPLY #53097 /* ~Это была не твоя вина, Нира. Адой доводил тебя до белого каления , и...~ */ GOTO 171
  IF ~~ THEN REPLY #53098 /* ~Никаких проблем. На данный момент я более или менее невосприимчив<PRO_HIMHER> к безумию.~ */ GOTO 172
  IF ~~ THEN REPLY #53099 /* ~Я уже думал<PRO_HIMHER> о том, чтобы рвануть куда глаза глядят, когда мы повстречались, но теперь я рад<PRO_HIMHER>, что не сделал<PRO_HIMHER> этого.~ */ GOTO 173
END

IF ~~ THEN BEGIN 171 // from: 170.0
  SAY #53100 /* ~Полностью. Ты не представляешь, каково это, когда кто-то мешает тебе ПОСТОЯННО. Он никогда не замолкает.~ [BD53100] */
  IF ~~ THEN GOTO 174
END

IF ~~ THEN BEGIN 172 // from: 170.1
  SAY #53101 /* ~Тем не менее, от этого не веселее. Мне-то уж точно.~ [BD53101] */
  IF ~~ THEN GOTO 174
END

IF ~~ THEN BEGIN 173 // from: 170.2
  SAY #53102 /* ~Я бы не стала винить тебя в этом, если бы ты бросил<PRO_HIMHER> меня.~ [BD53102] */
  IF ~~ THEN GOTO 174
END

IF ~~ THEN BEGIN 174 // from: 171.0 172.0 173.0
  SAY #53103 /* ~Однако, ты со мной. Так что спасибо. Ты лучше всех.~ [BD53103] */
  IF ~~ THEN REPLY #53104 /* ~Это самое меньшее, что я могу сделать для моего любимого необузданного мага.~ */ GOTO 175
  IF ~~ THEN REPLY #53105 /* ~Ты же знаешь, я сделаю всё ради тебя, Нира.~ */ GOTO 176
  IF ~~ THEN REPLY #53106 /* ~Возможно, не на первом месте, но думаю где-то в пятёрке лидеров.~ */ GOTO 177
  IF ~~ THEN REPLY #53107 /* ~Ты хочешь обсудить что-то другое, кроме очевидного?~ */ GOTO 179
END

IF ~~ THEN BEGIN 175 // from: 174.0
  SAY #53108 /* ~Я не знаю, скольких необузданных магов ты встречал<PRO_HIMHER>, поэтому это так себе комплимент. Тем не менее, я рада его слышать.~ [BD53108] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 176 // from: 174.1
  SAY #53109 /* ~Я знаю.~ [BD53109] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 177 // from: 174.2
  SAY #53110 /* ~Да ещё и скромняга в придачу!~ [BD53110] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 178 // from: 166.3
  SAY #53111 /* ~Знаешь, я собиралась сказать что-то приятное о тебе, но в ретроспективе я рада, что не сделала этого.~ [BD53111] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 179 // from: 174.3
  SAY #53112 /* ~Нет. Я уже и так сожалею о том, что сказала лишнее.~ [BD53112] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~  Global("bd_NeeraRomance5","GLOBAL",1)
~ THEN BEGIN 180 // from:
  SAY #53135 /* ~Мы никогда больше не сможем быть в безопасности, не так ли?~ [BD53135] */
  IF ~~ THEN REPLY #53136 /* ~Скорее всего нет.~ */ DO ~SetGlobal("bd_NeeraRomance5","GLOBAL",2)
~ GOTO 181
  IF ~~ THEN REPLY #53137 /* ~Почему ты хочешь быть в безопасности? Это же скукотища.~ */ DO ~SetGlobal("bd_NeeraRomance5","GLOBAL",2)
~ GOTO 182
  IF ~~ THEN REPLY #53138 /* ~С чего это ты вдруг?~ */ DO ~SetGlobal("bd_NeeraRomance5","GLOBAL",2)
~ GOTO 183
  IF ~~ THEN REPLY #53139 /* ~Нытьё про это точно не сделает жизнь безопаснее.~ */ DO ~SetGlobal("bd_NeeraRomance5","GLOBAL",2)
~ GOTO 184
END

IF ~~ THEN BEGIN 181 // from: 180.0 182.0 183.0
  SAY #53140 /* ~Я думала, что однажды... в один солнечный, прекрасный день... смогу пройтись минут пятнадцать, не беспокоясь о том, чтобы быть убитой.~ [BD53140] */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 182 // from: 180.1
  SAY #53141 /* ~Может и скукотища, но всё же она безопасна.~ [BD53141] */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 183 // from: 180.2
  SAY #53142 /* ~В основном, чувство страха смерти.~ [BD53142] */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 184 // from: 180.3
  SAY #53143 /* ~Хорошо, я поняла. Продолжим.~ [BD53143] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 185 // from: 181.0
  SAY #53144 /* ~Это глупо, я знаю.~ [BD53144] */
  IF ~~ THEN REPLY #53145 /* ~Желание быть в безопасности не глупо. Это нормально.~ */ GOTO 186
  IF ~~ THEN REPLY #53146 /* ~Ты необузданный маг. Опасность — твоя неотъемлемая часть.~ */ GOTO 187
  IF ~~ THEN REPLY #53147 /* ~Не имеет значения, где ты. Всегда есть опасность. Всегда. Никогда не думай иначе.~ */ GOTO 188
END

IF ~~ THEN BEGIN 186 // from: 185.0
  SAY #53148 /* ~Да, но, останься я собой и мир таким, какой он есть... Вокруг всегда будет что-то опасное, страшное и убийственное.~ [BD53148] */
  IF ~~ THEN GOTO 190
END

IF ~~ THEN BEGIN 187 // from: 185.1
  SAY #53149 /* ~Верно. Я такая, какая есть, и опасность всегда рядом со мной.~ [BD53149] */
  IF ~~ THEN GOTO 190
END

IF ~~ THEN BEGIN 188 // from: 185.2
  SAY #53150 /* ~Я обманывала себя. Но больше так не будет.~ [BD53150] */
  IF ~~ THEN GOTO 189
END

IF ~~ THEN BEGIN 189 // from: 188.0
  SAY #53151 /* ~Спасибо, <CHARNAME>. За дело.~ [BD53151] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 190 // from: 186.0 187.0
  SAY #53152 /* ~И это не остановит меня, больше нет. Больше никогда. За дело.~ [BD53152] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_NeeraRomance6","GLOBAL",1)
~ THEN BEGIN 191 // from:
  SAY #53153 /* ~Никогда не думала, что буду так счастлива увидеть нормальный, не извергающий лаву подвал.~ [BD53153] */
  IF ~~ THEN DO ~SetGlobal("bd_NeeraRomance6","GLOBAL",2)
~ GOTO 192
END

IF ~~ THEN BEGIN 192 // from: 191.0
  SAY #53154 /* ~Не то, чтобы у меня были сомнения, что мы снова увидим нормальный, не извергающий лаву подвал, заметь. Мы ХОРОШИ. Даже слишком.~ [BD53154] */
  IF ~~ THEN REPLY #53155 /* ~Ты была очень хороша.~ */ GOTO 194
  IF ~~ THEN REPLY #53156 /* ~Я в порядке. Ты... ты была великолепна, Нира. Без тебя ничего бы не вышло. Внешность, великая мудрость, и... что-то ещё, что начинается на «в». Волшебство. У тебя всё это есть.~ */ GOTO 195
  IF ~~ THEN REPLY #53157 /* ~Это была достойная попытка.~ */ GOTO 196
  IF ~~ THEN REPLY #53158 /* ~Недостаточно быть просто хорошим. Нужно великим или вообще ничего.~ */ GOTO 193
END

IF ~~ THEN BEGIN 193 // from: 192.3
  SAY #53159 /* ~Мы только что убили дьявола и вышли из одного Девяти Кругов Ада. По-моему, это было довольно круто. Но никто другой этого не сделал, так что замолкаю.~ [BD53159] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 194 // from: 192.0
  SAY #53160 /* ~Ох, я только начала.~ [BD53160] */
  IF ~~ THEN GOTO 202
END

IF ~~ THEN BEGIN 195 // from: 192.1
  SAY #53161 /* ~Ты сладкоголосый дем... на самом деле, я видела сладкоголосого демона пару часов назад. У него не выходило так хорошо, как у тебя.~ */
  IF ~~ THEN GOTO 202
END

IF ~~ THEN BEGIN 196 // from: 192.2
  SAY #53162 /* ~Достойная, да? Может я заставлю тебя достойно краснеть?~ [BD53162] */
  IF ~~ THEN GOTO 197
END

IF ~~ THEN BEGIN 197 // from: 196.0
  SAY #53163 /* ~...на самом деле, забудь. Я не думаю, что толпа оценит твою красноту, как это сделала бы я.~ [BD53163] */
  IF ~~ THEN REPLY #53164 /* ~Я бы точно не оценил<PRO_HIMHER>.~ */ GOTO 199
  IF ~~ THEN REPLY #53165 /* ~Ты умная женщина, Нира.~ */ GOTO 200
  IF ~~ THEN REPLY #53166 /* ~Ну, не знаю. По-моему красный мне идёт.~ */ GOTO 201
  IF ~~ THEN REPLY #53167 /* ~Что, так трудно быть серьёзной хотя бы один раз в своей жизни?~ */ GOTO 198
END

IF ~~ THEN BEGIN 198 // from: 197.3
  SAY #53168 /* ~Ну, изви-и-ини меня. Мы только что убили дьявола и вышли из одного Девяти Кругов Ада. Не знаю, как ты, но Я собираюсь это отпраздновать.~ [BD53168] */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 199 // from: 197.0
  SAY #53169 /* ~Сохраню эту возможность для другого раза.~ [BD53169] */
  IF ~~ THEN GOTO 202
END

IF ~~ THEN BEGIN 200 // from: 197.1
  SAY #53170 /* ~Ты это только что понял<PRO_HIMHER>? Позор тебе, <CHARNAME>. Позо-о-ор. На твоё счастье, я сегодня добрая.~ [BD53170] */
  IF ~~ THEN GOTO 202
END

IF ~~ THEN BEGIN 201 // from: 197.2
  SAY #53171 /* ~Держу пари, что так и есть. Уверена, что ты будешь выглядеть ОЧЕНЬ привлекательно в розовом нижнем белье. И ещё лучше без него.~ [BD53171] */
  IF ~~ THEN GOTO 202
END

IF ~~ THEN BEGIN 202 // from: 194.0 195.0 199.0 200.0 201.0
  SAY #53172 /* ~Иди сюда, иди уже.~ [BD53172] */
  IF ~~ THEN REPLY #53173 /* ~Как скажешь, о всемогущая.~ */ GOTO 210
  IF ~~ THEN REPLY #53174 /* ~Если ты настаиваешь.~ */ GOTO 210
  IF ~~ THEN REPLY #53175 /* ~Нира... мы здесь не одни...~ */ GOTO 211
  IF ~~ THEN REPLY #53176 /* ~Я не могу, Нира. Я не испытываю к тебе таких чувств.~ */ GOTO 203
END

IF ~~ THEN BEGIN 203 // from: 202.3
  SAY #53177 /* ~...ох, я думала... Ну, полагаю, не имеет значения то, что я думала.~ [BD53177] */
  IF ~~ THEN REPLY #53178 /* ~Прости, Нира. Я не хотел<PRO_HIMHER> тебя напрасно обнадёживать.~ */ GOTO 204
  IF ~~ THEN REPLY #53179 /* ~Отнюдь. По большому счёту, это мало что значит, что думают другие.~ */ GOTO 205
END

IF ~~ THEN BEGIN 204 // from: 203.0
  SAY #53180 /* ~Нет, нет. Тебе не нужно извиняться. Я та, которая... прости, неправильно всё поняла, наверное.~ [BD53180] */
  IF ~~ THEN GOTO 206
END

IF ~~ THEN BEGIN 205 // from: 203.1
  SAY #53181 /* ~Понимаю. Думаю, я просто... прости меня.~ [BD53181] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 206 // from: 204.0
  SAY #53182 /* ~Друзья?~ [BD53182] */
  IF ~~ THEN REPLY #53183 /* ~Навсегда.~ */ GOTO 207
  IF ~~ THEN REPLY #53184 /* ~Ну, да, надеюсь на это.~ */ GOTO 208
  IF ~~ THEN REPLY #53185 /* ~Союзники.~ */ GOTO 209
END

IF ~~ THEN BEGIN 207 // from: 206.0
  SAY #53186 /* ~Мне этого достаточно.~ [BD53186] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 208 // from: 206.1
  SAY #53187 /* ~Ну, не скажу, что я не разочарована, но если это то, чего ты хочешь... если это ВСЁ, чего ты хочешь... этим придётся довольствоваться.~ [BD53187] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 209 // from: 206.2
  SAY #53188 /* ~Если такова твоя воля, я думаю, мне придётся жить с этим. Спокойной ночи, <CHARNAME>.~ [BD53188] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 210 // from: 202.0 202.1
  SAY #53189 /* ~М-м-м...~ [BD53189] */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 211 // from: 202.2
  SAY #53190 /* ~И что?~ [BD53190] */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 212 // from: 210.0 211.0
  SAY #53191 /* ~Ты мне нравишься, <CHARNAME>. Мне кажется, что ты мне очень нравишься.~ [BD53191] */
  IF ~~ THEN REPLY #53192 /* ~Ты нравишься мне, Нира. Немного больше, чем очень.~ */ GOTO 213
  IF ~~ THEN REPLY #53193 /* ~Ты действительно так думаешь?~ */ GOTO 214
  IF ~~ THEN REPLY #53194 /* ~Разве можно тебя в этом винить?~ */ GOTO 216
  IF ~~ THEN REPLY #53195 /* ~Ясно. Это... мило.~ */ GOTO 215
END

IF ~~ THEN BEGIN 213 // from: 212.0
  SAY #53196 /* ~Хорошо.~ [BD53196] */
  IF ~~ THEN GOTO 216
END

IF ~~ THEN BEGIN 214 // from: 212.1
  SAY #53197 /* ~Спорим на твою милую маленькую задницу.~ [BD53197] */
  IF ~~ THEN GOTO 216
END

IF ~~ THEN BEGIN 215 // from: 212.3
  SAY #53198 /* ~Я рада, что ты так думаешь.~ [BD53198] */
  IF ~~ THEN GOTO 216
END

IF ~~ THEN BEGIN 216 // from: 212.2 213.0 214.0 215.0
  SAY #53199 /* ~Когда это закончится... когда всё будет сделано... может быть, мы смогли бы сходить куда-нибудь туда, где... немного тише. Более уединённое место.~ [BD53199] */
  IF ~~ THEN REPLY #53200 /* ~Было бы неплохо. Мне бы это очень понравилось.~ */ GOTO 217
  IF ~~ THEN REPLY #53201 /* ~Ух-х... да, пожалуйста?~ */ GOTO 218
  IF ~~ THEN REPLY #53202 /* ~Мы обсудим это позже. А теперь давай сосредоточимся на праздновании нашей победы.~ */ GOTO 219
END

IF ~~ THEN BEGIN 217 // from: 216.0
  SAY #53203 /* ~Отлично. А теперь... куда делась эта тележка с медовухой?~ [BD53203] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 218 // from: 216.1
  SAY #53204 /* ~Боги, <CHARNAME>! Нельзя ли быть очаровательнее?~ [BD53204] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 219 // from: 198.0 216.2
  SAY #53205 /* ~Ву-уху-у! Праздник! Я хочу немного баранины. У КОГО ЕСТЬ БАРАНИНА?~ [BD53205] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_neera_edwin","locals",1)
~ THEN BEGIN 220 // from:
  SAY #53274 /* ~Можно тебя на минутку, <CHARNAME>? С глазу на глаз?~ [BD53274] */
  IF ~~ THEN REPLY #53275 /* ~Конечно, Нира. Чем я могу тебе помочь?~ */ GOTO 226
  IF ~  GlobalLT("BD_NEERA_VS_EDWIN","locals",3)
~ THEN REPLY #53276 /* ~Сейчас не время, Нира.~ */ DO ~SetGlobal("bd_neera_edwin","locals",5)
RealSetGlobalTimer("bd_edneera_delay","global",1000)
IncrementGlobal("BD_NEERA_VS_EDWIN","locals",1)
~ GOTO 221
  IF ~  !GlobalLT("BD_NEERA_VS_EDWIN","locals",3)
~ THEN REPLY #53276 /* ~Сейчас не время, Нира.~ */ GOTO 222
END

IF ~~ THEN BEGIN 221 // from: 220.1
  SAY #53277 /* ~Хорошо. Но мы должны поговорить об этом в ближайшее время.~ [BD53277] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 222 // from: 220.2
  SAY #53278 /* ~Ты прав<PRO_HIMHER>, время уже давно прошло. Нам нужно поговорить о Красном Волшебнике. СЕЙЧАС ЖЕ.~ [BD53278] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 95
END

IF ~~ THEN BEGIN 223 // from:
  SAY #53280 /* ~Я больше не могу быть рядом с Эдди Странным. Он мне не нравится, я ему не доверяю, и от его парфюма у меня текут глаза.~ [BD53280] */
  IF ~~ THEN REPLY #53281 /* ~Ясно.~ */ EXTERN ~BDEDWINJ~ 96
  IF ~~ THEN REPLY #53282 /* ~Он пахнет ужасно. Но он может быть полезен.~ */ GOTO 224
  IF ~~ THEN REPLY #53283 /* ~Честно говоря, я тоже ему не до конца доверяю. Я как бы рассчитываю, что ты прикроешь мне спину.~ */ GOTO 229
  IF ~~ THEN REPLY #53284 /* ~Ты выдвигаешь мне ультиматум, Нира?~ */ GOTO 227
END

IF ~~ THEN BEGIN 224 // from: 223.1
  SAY #53285 /* ~Вероятно, он думает о тебе тоже самое. Как ты думаешь, что произойдёт, когда он перестанет так думать?~ [BD53285] */
  IF ~~ THEN REPLY #53286 /* ~Эдвин? Ты можешь утешить нашего друга?~ */ EXTERN ~BDEDWINJ~ 96
  IF ~~ THEN REPLY #53287 /* ~Хм-м. Хорошая мысль.~ */ EXTERN ~BDEDWINJ~ 96
  IF ~~ THEN REPLY #53288 /* ~Думаю, тогда я буду рад<PRO_HIMHER>, что ты прикроешь мне спину.~ */ GOTO 229
  IF ~~ THEN REPLY #53289 /* ~Мы перейдем через этот мост, когда доберемся до него, и, постараемся сжечь его после переправы. До тех пор Эдвин остается со мной.~ */ GOTO 228
  IF ~~ THEN REPLY #53290 /* ~Ничего хорошего. Прости, Эдвин. Здесь наши пути расходятся.~ */ EXTERN ~BDEDWINJ~ 97
END

IF ~~ THEN BEGIN 225 // from:
  SAY #53297 /* ~Спасибо тебе, <CHARNAME>. Я буду спать спокойнее, когда его нет рядом.~ [BD53297] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_edwin","locals",3)
ActionOverride("EDWIN",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("EDWIN",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 226 // from: 220.0
  SAY #53298 /* ~Я по поводу Красного Волшебника. Я не знаю, как ещё это сказать: он должен уйти.~ [BD53298] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 95
END

IF ~~ THEN BEGIN 227 // from: 223.3
  SAY #53299 /* ~Никакого необузданного мага не ожидает смерть от старости. Но я не хочу умирать от ножа в спине.~ [BD53299] */
  IF ~~ THEN REPLY #53300 /* ~Значит, это ты или он, да? Ладно. Я выбираю его.~ */ EXTERN ~BDEDWINJ~ 99
  IF ~~ THEN REPLY #53301 /* ~Как и я. Вот почему ты мне нужна.~ */ GOTO 229
  IF ~~ THEN REPLY #53302 /* ~Извини, Эдвин. Это ты или Нира, и я могу ей полностью доверять.~ */ EXTERN ~BDEDWINJ~ 97
END

IF ~~ THEN BEGIN 228 // from: 224.3
  SAY #53304 /* ~Ну что ж, я полагаю, пришло время прощаться. Прощай, <CHARNAME>. И прикрывай свою спину. Мне кажется, что ты действительно не понимаешь, кто стоит за ней.~ [BD53304] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_edwin","locals",3)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 229 // from: 223.2 224.2 227.1
  SAY #53305 /* ~Ох. Ох, это было круто. Очень круто. Всех букв О не хватит, чтобы сказать, какой ты лооооовкий.~ [BD53305] */
  IF ~~ THEN GOTO 230
END

IF ~~ THEN BEGIN 230 // from: 229.0
  SAY #53306 /* ~Хорошо, <CHARNAME>. Ты обнимаешь бородатую гадюку на своей груди, но пока ты знаешь, что делаешь это, я думаю, что могу это тоже пережить.~ [BD53306] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_edwin","locals",2)
~ EXIT
END

IF ~  Global("bd_neera_edwin","locals",4)
~ THEN BEGIN 231 // from:
  SAY #53280 /* ~Я больше не могу быть рядом с Эдди Странным. Он мне не нравится, я ему не доверяю, и от его парфюма у меня текут глаза.~ [BD53280] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_edwin","locals",3)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~  AreaCheck("BD5100")
Global("SDD321","GLOBAL",0)
Global("bd_neera_plot","global",20)
~ THEN BEGIN 232 // from:
  SAY #56633 /* ~Ааа! ЗАТКНИСЬ, ЗАТКНИСЬ, ЗАТКНИСЬ!~ [BD56633] */
  IF ~~ THEN REPLY #56642 /* ~Прошу прощения...?~ */ DO ~SetGlobal("SDD321","GLOBAL",2)
~ GOTO 233
  IF ~~ THEN REPLY #56643 /* ~Я уверен, что Адой чувствует себя так же, в ловушке всех этих твоих мыслей.~ */ DO ~SetGlobal("SDD321","GLOBAL",2)
~ GOTO 236
  IF ~~ THEN REPLY #56644 /* ~Будет ли для меня какая-то польза, если я скажу, что это ты кричишь во всё горло, а не я?~ */ DO ~SetGlobal("SDD321","GLOBAL",2)
~ GOTO 236
END

IF ~~ THEN BEGIN 233 // from: 232.0
  SAY #56634 /* ~Нет, извини. Это я не тебе. Это Адою.~ [BD56634] */
  IF ~~ THEN GOTO 234
END

IF ~~ THEN BEGIN 234 // from: 233.0 236.0
  SAY #56635 /* ~Чем ближе мы подходим к плану Фуги, тем громче он становится.~ [BD56635] */
  IF ~~ THEN REPLY #56646 /* ~Мы должны освободить его. Но мы до сих пор не знаем, где находится эта гора Непенф.~ */ GOTO 239
  IF ~~ THEN REPLY #56648 /* ~Мы приближаемся к плану Фуги? Я думал, что он на горе.~ */ GOTO 235
  IF ~~ THEN REPLY #56651 /* ~Я думал, что ты заставила его замолчать.~ */ GOTO 237
END

IF ~~ THEN BEGIN 235 // from: 234.1
  SAY #56636 /* ~Это то, что он сказал... мне так кажется, это то, что он так сказал. Надо смотреть в оба.~ [BD56636] */
  IF ~~ THEN UNSOLVED_JOURNAL #59562 /* ~Зов Дикого Мага

Я должен найти портал в План Фуги.

Я должен найти План Фуги, чтобы дух дикого мага Адоя перестал отвлекать Ниру. Нира чувствует, что «гора» Непенф очень близко, где-то в этих пещерах.~ */ EXIT
END

IF ~~ THEN BEGIN 236 // from: 232.1 232.2
  SAY #56637 /* ~Прости. Прости. Ты прав. Это Адой снова меня раздражает.~ [BD56637] */
  IF ~~ THEN GOTO 234
END

IF ~~ THEN BEGIN 237 // from: 234.2
  SAY #56638 /* ~Может быть, не замолчать, а успокоиться. Обычно, он похож на... журчащий ручеёк или на что-то не слишком раздражающее. Теперь журчащий ручеёк стал, как огромный водопад, который падает вниз.~ [BD56638] */
  IF ~~ THEN GOTO 238
END

IF ~~ THEN BEGIN 238 // from: 237.0
  SAY #56640 /* ~Нам нужно вытащить его из плана Фуги. Это единственный способ остановить его болтовню. Надо внимательно следить за горой.~ [BD56640] */
  IF ~~ THEN UNSOLVED_JOURNAL #59562 /* ~Зов Дикого Мага

Я должен найти портал в План Фуги.

Я должен найти План Фуги, чтобы дух дикого мага Адоя перестал отвлекать Ниру. Нира чувствует, что «гора» Непенф очень близко, где-то в этих пещерах.~ */ EXIT
END

IF ~~ THEN BEGIN 239 // from: 234.0
  SAY #56641 /* ~Она не далеко отсюда, это всё, что я могу тебе сказать.~ [BD56641] */
  IF ~~ THEN UNSOLVED_JOURNAL #59562 /* ~Зов Дикого Мага

Я должен найти портал в План Фуги.

Я должен найти План Фуги, чтобы дух дикого мага Адоя перестал отвлекать Ниру. Нира чувствует, что «гора» Непенф очень близко, где-то в этих пещерах.~ */ EXIT
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN EXTERN ~BDMINSCJ~ 117
END

IF ~  AreaCheck("BD5300")
Global("SDD321","GLOBAL",3)
~ THEN BEGIN 240 // from:
  SAY #56665 /* ~Это он? Это портал на план Фуги? Это не гора... ооо, это ФОНТАН. Теперь всё стало намного понятнее. Ну, не совсем всё, но хоть что-то.~ [BD56665] */
  IF ~~ THEN DO ~SetGlobal("SDD321","GLOBAL",4)
~ GOTO 241
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN DO ~SetGlobal("SDD321","GLOBAL",4)
~ EXTERN ~BDMINSCJ~ 118
END

IF ~~ THEN BEGIN 241 // from: 240.0
  SAY #56668 /* ~Мне нужно подойти ближе, и тогда Адой сможет выбраться из моей головы и вернуться в реальный мир. Я так считаю. Надеюсь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD321","GLOBAL",6)
~ THEN BEGIN 242 // from:
  SAY #56712 /* ~Адой! Но ты... ты...~ [BD56712] */
  IF ~~ THEN GOTO 243
END

IF ~~ THEN BEGIN 243 // from: 242.0
  SAY #56713 /* ~Я не знаю, как это сказать, но ты... ну... дух. Ты немного мертв. На самом деле, более чем немного. «Полностью» было бы более точным.~ [BD56713] */
  IF ~~ THEN DO ~SetGlobal("SDD321","GLOBAL",8)
~ EXTERN ~BDADOY~ 0
END

IF ~~ THEN BEGIN 244 // from:
  SAY #56715 /* ~То есть, независимо от того, что бы мы не сделали, мы бы не смогли спасти тебя? И ты об этом знал? Ты на протяжении этих недель, сводил меня с ума и БЕЗ КАКОЙ-ЛИБО ПРИЧИНЫ?!~ [BD56715] */
  IF ~~ THEN REPLY #56716 /* ~Давай не будем спешить с выводами о нём, Нира. Послушаем, что он скажет.~ */ EXTERN ~BDADOY~ 1
  IF ~~ THEN REPLY #56717 /* ~Тебе предстоит на многое ответить, Адой.~ */ EXTERN ~BDADOY~ 2
  IF ~~ THEN REPLY #56718 /* ~Честно говоря, в прошлом мы поступали более бессмысленно по куда меньшим причинам.~ */ GOTO 245
  IF ~~ THEN REPLY #56719 /* ~Что сделано, то сделано. Адой больше не будет преследовать тебя. Пойдём отсюда.~ */ EXTERN ~BDADOY~ 3
END

IF ~~ THEN BEGIN 245 // from: 244.2
  SAY #56720 /* ~Заткнись, хвастун! Не хочу даже слышать об этом.~ [BD56720] */
  IF ~~ THEN GOTO 247
END

IF ~~ THEN BEGIN 246 // from:
  SAY #56722 /* ~НЕПРИЛИЧНО - ЭТО ПРО ТВОЁ ЛИЦО.~ [BD56722] */
  IF ~~ THEN EXTERN ~BDADOY~ 4
END

IF ~~ THEN BEGIN 247 // from: 245.0
  SAY #56725 /* ~Я не могу в это поверить, Адой! Ахх! Если бы ты был ещё жив, я бы убила тебя сама!~ [BD56725] */
  IF ~~ THEN EXTERN ~BDADOY~ 4
END

IF ~~ THEN BEGIN 248 // from:
  SAY #56729 /* ~...Что?~ [BD56729] */
  IF ~~ THEN EXTERN ~BDADOY~ 5
END

IF ~~ THEN BEGIN 249 // from:
  SAY #56732 /* ~Что...? Как ты можешь вообще думать об этом? Почему твой разум всё ещё не погубил тебя?~ */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 105
END

IF ~~ THEN BEGIN 250 // from:
  SAY #56735 /* ~Кажется меня сейчас стошнит.~ [BD56735] */
  IF ~~ THEN EXTERN ~BDADOY~ 6
END

IF ~~ THEN BEGIN 251 // from:
  SAY #56742 /* ~Секунду. Что делает их такими опасными? Раньше я уже сталкивался с Красными Волшебниками, ты знаешь.~ [BD56742] */
  IF ~~ THEN EXTERN ~BDADOY~ 7
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 106
END

IF ~~ THEN BEGIN 252 // from:
  SAY #56745 /* ~Похоже, что этот совет мне пригодится.~ [BD56745] */
  IF ~~ THEN EXTERN ~BDADOY~ 10
END

IF ~~ THEN BEGIN 253 // from:
  SAY #56752 /* ~Я сделаю это.~ [BD56752] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut322",TRUE)
~ EXIT
END

IF ~  Global("SDD321","GLOBAL",8)
~ THEN BEGIN 254 // from:
  SAY #56753 /* ~Что ж, это было... Я понятия не имею что это было.~ [BD56753] */
  IF ~~ THEN REPLY #56754 /* ~Ты в порядке, Нира?~ */ DO ~SetGlobal("SDD321","GLOBAL",10)
~ GOTO 255
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #56755 /* ~Быть замученным до смерти Красными волшебниками. Не самая приятная перспектива.~ */ DO ~SetGlobal("SDD321","GLOBAL",10)
~ GOTO 257
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #56755 /* ~Быть замученным до смерти Красными волшебниками. Не самая приятная перспектива.~ */ DO ~SetGlobal("SDD321","GLOBAL",10)
~ EXTERN ~BDEDWINJ~ 107
  IF ~~ THEN REPLY #56756 /* ~Пойдем. У нас еще много дел.~ */ DO ~SetGlobal("SDD321","GLOBAL",10)
~ GOTO 260
END

IF ~~ THEN BEGIN 255 // from: 254.0
  SAY #56757 /* ~Я в порядке. Проблема в том, что этот мир проклят. С другой стороны, мне больше не приходится с кем то делить голову. Ну, как то так.~ [BD56757] */
  IF ~~ THEN GOTO 258
END

IF ~~ THEN BEGIN 256 // from:
  SAY #56758 /* ~ Принесен в жертву интересам Тэйских магов. Болезненная смерть, но, может быть, его жертва не была напрасной.~ [BD56758] */
  IF ~~ THEN GOTO 258
END

IF ~~ THEN BEGIN 257 // from: 254.1
  SAY #56759 /* ~Это ужасно. Я даже думать не хочу об этом.~ */
  IF ~~ THEN GOTO 258
END

IF ~~ THEN BEGIN 258 // from: 255.0 256.0 257.0
  SAY #56760 /* ~Но если Адой был прав, и Красные Волшебники действительно придут... Мне лучше к этому приготовиться.~ [BD56760] */
  IF ~~ THEN REPLY #56761 /* ~Если ты уйдешь, я пойму... Я буду скучать по тебе.~ */ GOTO 259
  IF ~~ THEN REPLY #56762 /* ~Подожди, ты бросаешь меня именно сейчас? СЕЙЧАС?~ */ GOTO 259
  IF ~  !IsValidForPartyDialogue("edwin")
~ THEN REPLY #56763 /* ~Ни один Красный Волшебник не может быть большей угрозой чем Каэлар. Скоро я раздавлю её, и для этого мне понадобится помощь, будь готова.~ */ GOTO 259
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN REPLY #56763 /* ~Ни один Красный Волшебник не может быть большей угрозой чем Каэлар. Скоро я раздавлю её, и для этого мне понадобится помощь, будь готова.~ */ EXTERN ~BDEDWINJ~ 108
END

IF ~~ THEN BEGIN 259 // from: 258.0 258.1 258.2
  SAY #56764 /* ~Ты спас меня в Бриджфорте. Ты решил мои проблемы с Адоем. Я не покину тебя, пока мы не поставим Каэлар на место. Пойдем же. Ещё куча дел, требующих нашего вмешательства.~ [BD56764] */
  IF ~~ THEN DO ~AddexperienceParty(18000)
~ SOLVED_JOURNAL #59563 /* ~Зов Дикого Мага

Дух Адоя покинул разум Ниры.

Я помог Нире освободить дух Адоя. Теперь она стала спокойнее и сосредоточеннее, чем когда-либо раньше. К сожалению, Адой сообщил, что Красные Волшебники охотятся на Ниру, а также на других диких магов. Нире придётся рано или поздно разбираться с этой проблемой.~ */ EXIT
END

IF ~~ THEN BEGIN 260 // from: 254.3
  SAY #56765 /* ~Если то, что сказал Адой правда, и Красные Волшебники на самом деле придут, мне нужно быть к этому готовой. Но... ты спас меня в Бриджфорте, помог мне с Адоем. Каэлар заинтересована тобой, и я не могу уйти пока мы с ней не разберёмся. Ну так чего же мы ждем? Пошли, у нас еще куча дел!~ */
  IF ~~ THEN DO ~AddexperienceParty(18000)
~ SOLVED_JOURNAL #59563 /* ~Зов Дикого Мага

Дух Адоя покинул разум Ниры.

Я помог Нире освободить дух Адоя. Теперь она стала спокойнее и сосредоточеннее, чем когда-либо раньше. К сожалению, Адой сообщил, что Красные Волшебники охотятся на Ниру, а также на других диких магов. Нире придётся рано или поздно разбираться с этой проблемой.~ */ EXIT
END

IF ~  Global("bd_neera_has_spider","global",0)
Global("bd_neera_plot","global",5)
Global("bd_spider_talk","locals",0)
AreaCheck("bd2000")
IsValidForPartyDialogue("voghiln")
~ THEN BEGIN 261 // from:
  SAY #36033 /* ~Восемь, восемь. Один, два, три, четыре раз по два будет восемь... Проклятье! Неужели и правда так сложно найти семиногого паука?~ [BD36033] */
  IF ~  Global("bd_voghiln_spider","global",0)
!PartyHasItem("bdspider")
~ THEN REPLY #36034 /* ~Семиногий паук? Не думаю, что такие мне когда-либо попадались.~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ EXTERN ~BDVOGHIJ~ 136
  IF ~  Global("bd_voghiln_spider","global",1)
!PartyHasItem("bdspider")
~ THEN REPLY #65536 /* ~Вогильн, ты, кажется, говорил, что видел паука с семью ногами?~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ EXTERN ~BDVOGHIJ~ 135
  IF ~~ THEN REPLY #36035 /* ~Если тебе нужен семиногий паук, то ищи пятилапую муху.~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 262
  IF ~~ THEN REPLY #36036 /* ~А зачем он тебе, собственно, нужен?~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 263
END

IF ~~ THEN BEGIN 262 // from: 261.2
  SAY #36037 /* ~Ха-ха. Забавно.~ [BD36037] */
  IF ~~ THEN GOTO 263
END

IF ~~ THEN BEGIN 263 // from: 261.3 262.0
  SAY #36038 /* ~Я должна избавиться от Адоя. Ну ладно, не избавиться от него... ДА, Адой, я хотела сказать... не избавиться от него, а вытащить его из этой передряги. И из МОЕЙ ГОЛОВЫ.~ [BD36038] */
  IF ~  Global("bd_voghiln_spider","global",0)
!PartyHasItem("bdspider")
~ THEN REPLY #36039 /* ~Значит, говоришь, семиногий паук.~ */ GOTO 264
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36070 /* ~Похоже, Тимора улыбнулась тебе, Нира. У меня, вообще-то, уже есть нога семиногого паука. Вот, возьми.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 277
  IF ~  Global("bd_voghiln_spider","global",1)
!PartyHasItem("bdspider")
~ THEN REPLY #66662 /* ~Я припоминаю нашего друга скальда, который упомянул семиногого паука. Ты встречался с таким существом, Вогильн?~ */ EXTERN ~BDVOGHIJ~ 136
  IF ~  Global("bd_voghiln_spider","global",0)
~ THEN REPLY #36040 /* ~Мы должны найти способ заткнуть этого балабола, пока он не сделал тебя безумной. Ну, э-э-э... безумнее. В общем... ты и так слегка, ну, ты поняла.~ */ EXTERN ~BDVOGHIJ~ 141
  IF ~  Global("bd_voghiln_spider","global",0)
~ THEN REPLY #36041 /* ~А ты уверена, что он реален? Я про голос в твоей голове.~ */ GOTO 267
END

IF ~~ THEN BEGIN 264 // from: 263.0
  SAY #36042 /* ~Ну, когда я получу от него всё, что мне нужно, он станет шестиногим.~ [BD36042] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 135
END

IF ~~ THEN BEGIN 265 // from:
  SAY #36044 /* ~Ты не знаешь, где я могу найти семиногого паука?~ [BD36044] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 136
END

IF ~~ THEN BEGIN 266 // from:
  SAY #36054 /* ~Я полуэльфийка.~ [BD36054] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 140
END

IF ~~ THEN BEGIN 267 // from: 263.4
  SAY #36057 /* ~Реальный ли он? Разумеется он... ДА, Я ОБЪЯСНЯЮ... Конечно, он настоящий!~ [BD36057] */
  IF ~~ THEN GOTO 268
END

IF ~~ THEN BEGIN 268 // from: 267.0
  SAY #36058 /* ~Он очень реальный! Он СЛИШКОМ реальный! И он НЕЗАТЫКАЕМЫЙ!~ [BD36058] */
  IF ~~ THEN GOTO 269
END

IF ~~ THEN BEGIN 269 // from: 268.0
  SAY #36059 /* ~Мне нужна помощь, <CHARNAME>! Мне нужна нога семиногого паука!~ [BD36059] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 135
END

IF ~~ THEN BEGIN 270 // from:
  SAY #36061 /* ~Ага, здорово, действуй, только пускай он сначала нарисует нам карту к логову семиногого паука?~ [BD36061] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 143
END

IF ~  Global("bd_neera_has_spider","global",0)
Global("bd_neera_plot","global",5)
Global("bd_spider_talk","locals",0)
AreaCheck("bd2000")
!IsValidForPartyDialogue("voghiln")
~ THEN BEGIN 271 // from:
  SAY #36033 /* ~Восемь, восемь. Один, два, три, четыре раз по два будет восемь... Проклятье! Неужели и правда так сложно найти семиногого паука?~ [BD36033] */
  IF ~  !PartyHasItem("bdspider")
~ THEN REPLY #36034 /* ~Семиногий паук? Не думаю, что такие мне когда-либо попадались.~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 273
  IF ~~ THEN REPLY #36035 /* ~Если тебе нужен семиногий паук, то ищи пятилапую муху.~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 272
  IF ~  !PartyHasItem("bdspider")
Global("bd_pc_saw_spider","global",1)
~ THEN REPLY #36063 /* ~Не могу поверить, что говорю это, но я, кажется, знаю, где вы сможете его найти. Недалеко отсюда мне попалось логово гигантских пауков. У одного было семь ног.~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 275
  IF ~~ THEN REPLY #36036 /* ~А зачем он тебе, собственно, нужен?~ */ DO ~SetGlobal("bd_spider_talk","locals",1)
~ GOTO 273
END

IF ~~ THEN BEGIN 272 // from: 271.1
  SAY #36037 /* ~Ха-ха. Забавно.~ [BD36037] */
  IF ~~ THEN GOTO 273
END

IF ~~ THEN BEGIN 273 // from: 271.0 271.3 272.0
  SAY #36064 /* ~Я должна изгнать Адоя. Ну хорошо, хорошо, не изгнать... ДА, Адой, я как раз собиралась сказать... не изгнать, а освободить, где бы он там ни был. И, заодно, из МОЕЙ ГОЛОВЫ.~ [BD36064] */
  IF ~~ THEN REPLY #36065 /* ~Значит, семиногий паук, говоришь.~ */ GOTO 274
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36070 /* ~Похоже, Тимора улыбнулась тебе, Нира. У меня, вообще-то, уже есть нога семиногого паука. Вот, возьми.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 277
  IF ~~ THEN REPLY #36066 /* ~Мы должны найти способ заткнуть этого балабола, пока он не сделал тебя безумной. В смысле, безумнее. Ну... ты уже слегка... в общем, ты поняла меня.~ */ GOTO 276
  IF ~~ THEN REPLY #36067 /* ~Ты уверена, что он реальный? Ну, голос в твоей голове.~ */ GOTO 279
END

IF ~~ THEN BEGIN 274 // from: 273.0
  SAY #36068 /* ~Когда я получу от него то, что мне нужно, он станет шестиногим.~ [BD36068] */
  IF ~~ THEN REPLY #36069 /* ~Мне такие еще не встречались, но буду поглядывать по сторонам.~ */ GOTO 278
  IF ~  PartyHasItem("bdspider")
~ THEN REPLY #36070 /* ~Похоже, Тимора улыбнулась тебе, Нира. У меня, вообще-то, уже есть нога семиногого паука. Вот, возьми.~ */ DO ~TakePartyItem("bdspider")
DestroyItem("bdspider")
IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
AddJournalEntry(59551,QUEST)
~ GOTO 277
  IF ~  !PartyHasItem("bdspider")
Global("bd_pc_saw_spider","global",1)
~ THEN REPLY #36071 /* ~Я с трудом верю, что говорю это, но я, кажется, знаю где его найти. Мне попалось логово гигантских пауков недалеко отсюда. У одного было семь ног.~ */ GOTO 275
END

IF ~~ THEN BEGIN 275 // from: 271.2 274.2
  SAY #36072 /* ~Мне нужно отправиться туда. ПРЯМО СЕЙЧАС. Возьмешь меня с собой, ну пожа-а-алуйста?~ [BD36072] */
  IF ~~ THEN DO ~SetGlobal("bd_reveal_spider_lair","global",1)
AddJournalEntry(59548,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 276 // from: 273.2
  SAY #36074 /* ~Я знаю. И ты понятия не имеешь, как грустно мне принимать это... АДОЙ, ЕСЛИ ТЫ НЕ ПРЕКРАТИШЬ СВОЕ НЫТЬЕ, Я КЛЯНУСЬ, СОБСТВЕННОРУЧНО ЗАШИБУ СЕБЯ КАМНЕМ! Прости, прости. Но да. Мне нужна помощь. Правда.~ [BD36074] */
  IF ~~ THEN DO ~AddJournalEntry(59549,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 277 // from: 25.2 43.2 263.1 273.1 274.1
  SAY #36076 /* ~Это... Это же КРУТО. Спасибо, спасибо тебе большое, <CHARNAME>! О, да. Она идеально подойдет.~ [BD36076] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 278 // from: 274.0
  SAY #36078 /* ~Я знаю, это было рискованно. Спасибо, <CHARNAME>.~ [BD36078] */
  IF ~~ THEN DO ~AddJournalEntry(59549,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 279 // from: 273.3
  SAY #36079 /* ~Он очень настоящий! Он СЛИШКОМ настоящий! И он НЕЗАТЫКАЕМЫЙ! Прости, прости. Но да. Мне нужна помощь. Правда.~ [BD36079] */
  IF ~~ THEN DO ~AddJournalEntry(59549,QUEST)
~ EXIT
END

IF ~  Global("bd_neera_has_spider","global",0)
OR(2)
Global("bd_neera_plot","global",5)
Global("bd_neera_plot","global",11)
PartyHasItem("bdspider")
~ THEN BEGIN 280 // from:
  SAY #36084 /* ~Ага. О, да. Она идеально подойдет. Спасибо тебе большое, <CHARNAME>. Теперь я не рехнусь окончательно, а изгоню... в смысле освобожу Адоя.~ [BD36084] */
  IF ~~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
AddJournalEntry(59551,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",1)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
AddJournalEntry(59551,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
AddJournalEntry(59551,QUEST)
~ EXIT
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~IncrementGlobal("bd_neera_items","global",1)
SetGlobal("bd_neera_has_spider","global",1)
TakePartyItem("bdspider")
DestroyItem("bdspider")
AddJournalEntry(59551,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 281 // from:
  SAY #51279 /* ~Ты доверяешь мне это? Спасибо!~ */
  IF ~~ THEN EXTERN ~BDTRISTI~ 15
END

IF ~  Global("bd_neera_plot","global",10)
GlobalGT("bd_neera_items","global",4)
~ THEN BEGIN 282 // from:
  SAY #36087 /* ~Отлично! Это всё, что мне нужно! СДЕЛАЕМ ЭТО! Само собой, когда это будет удобно тебе, <CHARNAME>. Но, ох. Поскорее. Как можно скорее. Желательно прямо сейчас.~ [BD36087] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",11)
~ GOTO 283
END

IF ~~ THEN BEGIN 283 // from: 282.0
  SAY #36089 /* ~Как только ты подготовишься, я сварю это богами забытое зелье и, наконец, заткну этого богами забытого мага в своей богами забытой голове! ДА, Я СЛЫШАЛА ЭТО!~ [BD36089] */
  IF ~~ THEN GOTO 284
END

IF ~~ THEN BEGIN 284 // from: 283.0
  SAY #36090 /* ~Дыши глубже, Нира. Ладно. Если с тобой всё в порядке, <CHARNAME>, то и со мной тоже. Я в порядке. Порядок.~ [BD36090] */
  IF ~~ THEN DO ~AddJournalEntry(59554,QUEST)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",11)
GlobalGT("bd_neera_items","global",4)
~ THEN BEGIN 285 // from:
  SAY #36091 /* ~Я, ну просто очень, очень готова закончить это, наконец. Иди спать, <CHARNAME>. Это займет немного времени.~ [BD36091] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",12)
RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",12)
~ THEN BEGIN 286 // from:
  SAY #36092 /* ~ГОТОВО. Ха-ха! Готово! Впечатляюще, не находишь? Хорошо... пока ничего не происходит...~ [BD36092] */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
SetGlobal("bd_neera_plot","global",13)
SmallWait(10)
SetSequence(SEQ_READY)
SmallWait(5)
CreateVisualEffectObject("sphealin",Myself)
SmallWait(50)
ReallyForceSpellRES("bdwynan",Myself)
SmallWait(35)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",13)
GlobalGT("bd_neera_items","global",4)
~ THEN BEGIN 287 // from:
  SAY #36094 /* ~Да. Да. ДА! Тишина. Блаженная, восхитительная тишина! Я уже не верила, что услышу ее снова. Или не услышу. Ты слышишь тишину?~ [BD36094] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
~ GOTO 288
END

IF ~~ THEN BEGIN 288 // from: 287.0
  SAY #36095 /* ~Адой еще там, я всё еще его ощущаю, но с этим я как-нибудь смирюсь. Думаю, я бы могла даже... я точно бы смогла. Но должна ли я?~ [BD36095] */
  IF ~~ THEN REPLY #36096 /* ~Успокойся. Используй слова.~ */ GOTO 290
  IF ~~ THEN REPLY #36097 /* ~Ты можешь нам объяснить, о чём, мать твою, ты сейчас говоришь? Да. Ты определенно должна сделать это.~ */ GOTO 291
  IF ~~ THEN REPLY #36098 /* ~Сделай то, что собираешься, но только поскорее. Мы итак потеряли кучу времени, разбираясь с твоим воображаемым другом.~ */ GOTO 289
END

IF ~~ THEN BEGIN 289 // from: 288.2
  SAY #36099 /* ~Хорошо. Я поняла. Прекратить говорить об Адое. Готово. Мой рот на замке. Вперед!~ [BD36099] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 290 // from: 288.0
  SAY #36100 /* ~Точно. Слова. Хорошо.~ [BD36100] */
  IF ~~ THEN GOTO 292
END

IF ~~ THEN BEGIN 291 // from: 288.1
  SAY #36101 /* ~Пф-ф-ф, не беги, задрав штаны. Спокойнее!~ [BD36101] */
  IF ~~ THEN GOTO 292
END

IF ~~ THEN BEGIN 292 // from: 290.0 291.0
  SAY #36102 /* ~Зелье помогло мне сосредоточиться. По крайней мере, я так думаю. В любом случае, я могу контролировать нашу связь. Это главное.~ [BD36102] */
  IF ~~ THEN GOTO 293
END

IF ~~ THEN BEGIN 293 // from: 292.0
  SAY #36103 /* ~Я могу... ну, вроде как, делать его громче или тише. Если в этом есть необходимость.~ [BD36103] */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 294 // from: 293.0
  SAY #36104 /* ~ДУМАЮ, что смогу убрать эту связь полностью, если захочу. Просто... оборвать ее. Но не уверена, что следует это сделать.~ [BD36104] */
  IF ~~ THEN REPLY #36105 /* ~Серьезно? Почему?~ */ GOTO 296
  IF ~~ THEN REPLY #36106 /* ~А какая альтернатива?~ */ GOTO 297
  IF ~~ THEN REPLY #36107 /* ~Это твоя голова, Нира. Решай сама, как с ней поступить.~ */ GOTO 295
END

IF ~~ THEN BEGIN 295 // from: 294.2
  SAY #36108 /* ~Я понимаю. Правда. Но...~ [BD36108] */
  IF ~~ THEN GOTO 296
END

IF ~~ THEN BEGIN 296 // from: 294.0 295.0
  SAY #36109 /* ~Он в ловушке... где-то. По-моему он в беде. Если я оборву эту связь, то что случится с ним?~ [BD36109] */
  IF ~~ THEN REPLY #36110 /* ~Если он в беде, мы должны попытаться спасти его.~ */ GOTO 298
  IF ~~ THEN REPLY #36111 /* ~Почему тебя это заботит?~ */ GOTO 299
  IF ~~ THEN REPLY #36112 /* ~Какая разница, ведь это не вредит тебе?~ */ GOTO 300
END

IF ~~ THEN BEGIN 297 // from: 294.1
  SAY #36113 /* ~Ох, я не до конца в этом уверена.~ [BD36113] */
  IF ~~ THEN GOTO 298
END

IF ~~ THEN BEGIN 298 // from: 296.0 297.0 299.1 299.2
  SAY #36114 /* ~Хорошо, я поговорю с ним.~ [BD36114] */
  IF ~~ THEN REPLY #36115 /* ~Не торопись.~ */ DO ~SetGlobal("bd_neera_plot","global",19)
StartCutSceneMode()
FadeToColor([10.0],0)
Wait(3)
FadeFromColor([10.0],0)
StartDialogNoSet(Player1)
~ EXIT
  IF ~~ THEN REPLY #36116 /* ~Ну ладно, это должно быть забавно. И под этим словом я подразумеваю его полную противоположность.~ */ GOTO 302
  IF ~~ THEN REPLY #36117 /* ~Только давай быстрее. У нас много дел.~ */ DO ~SetGlobal("bd_neera_plot","global",19)
StartCutSceneMode()
FadeToColor([10.0],0)
Wait(3)
FadeFromColor([10.0],0)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 299 // from: 296.1
  SAY #36118 /* ~После всего, что он заставил меня пережить, разумеется я *хочу*, чтобы он страдал, но... он по прежнему дикий маг. Я же не могу просто бросить его?~ [BD36118] */
  IF ~~ THEN REPLY #36119 /* ~Я бы бросил.~ */ GOTO 300
  IF ~~ THEN REPLY #36120 /* ~Правильный ответ «нет»?~ */ GOTO 298
  IF ~~ THEN REPLY #36121 /* ~Ты уже знаешь ответ на этот вопрос.~ */ GOTO 298
END

IF ~~ THEN BEGIN 300 // from: 296.2 299.0
  SAY #36122 /* ~Похоже, это верное решение. Как бы там ни было... он сам в это влез, значит пускай сам и ВЫБИРАЕТСЯ. Это займет пару секунд...~ [BD36122] */
  IF ~~ THEN GOTO 301
END

IF ~~ THEN BEGIN 301 // from: 300.0
  SAY #36124 /* ~СВОБО-О-ОДА-А-А! Больше никакого Адоя, никаких головных болей... Хочу расцеловать тебя!~ [BD36124] */
  IF ~  OR(2)
Global("bd_neera_romanceactive","global",1)
Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #36125 /* ~Мне нравится эта мысль...~ */ GOTO 307
  IF ~  !Global("bd_neera_romanceactive","global",1)
!Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #36125 /* ~Мне нравится эта мысль...~ */ GOTO 313
  IF ~~ THEN REPLY #36126 /* ~Как ты думаешь, что будет с Адоем?~ */ GOTO 314
  IF ~~ THEN REPLY #36127 /* ~Тогда пошли.~ */ GOTO 315
END

IF ~~ THEN BEGIN 302 // from: 298.1
  SAY #36128 /* ~Эй, по крайней мере тебе не приходилось его выслушивать. Дай мне пару секунд. Это не займет много времени...~ [BD36128] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",19)
StartCutSceneMode()
FadeToColor([10.0],0)
Wait(3)
FadeFromColor([10.0],0)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",19)
~ THEN BEGIN 303 // from:
  SAY #36129 /* ~...Меня НЕ ВОЛНУЕТ позорно это или нет, просто СКАЖИ МНЕ ГДЕ ТЫ.~ [BD36129] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",20)
~ GOTO 304
END

IF ~~ THEN BEGIN 304 // from: 303.0
  SAY #36130 /* ~Ох, надеюсь что ты шутишь... Как, во имя всех кругов ада, ты попал туда?~ [BD36130] */
  IF ~~ THEN GOTO 305
END

IF ~~ THEN BEGIN 305 // from: 304.0
  SAY #36131 /* ~Да, я поняла, что ты не на одном из кругов ада. Это была... послушай меня... хватит молоть своим невидимым языком. ПОЖАЛУЙСТА. Ох, это же... Всё, разговор окончен. А вот и могу. ПОКА.~ [BD36131] */
  IF ~~ THEN GOTO 306
END

IF ~~ THEN BEGIN 306 // from: 305.0
  SAY #36133 /* ~План Фуги. Э-э-э. Ладно. *Похоже* он в ловушке на плане Фуги.~ [BD36133] */
  IF ~  CheckStatLT(Player1,15,INT)
~ THEN REPLY #36134 /* ~План Фуги?~ */ GOTO 316
  IF ~  CheckStatGT(Player1,14,INT)
~ THEN REPLY #36135 /* ~А это разве не то место, куда попадают души умерших?~ */ GOTO 317
  IF ~~ THEN REPLY #36136 /* ~Как он там оказался?~ */ GOTO 318
  IF ~~ THEN REPLY #36137 /* ~И как же мы вернем его назад?~ */ GOTO 319
END

IF ~~ THEN BEGIN 307 // from: 301.0
  SAY #36138 /* ~В моей голове уже слишком много мыслей. Сейчас время действовать. Подойди поближе...~ [BD36138] */
  IF ~~ THEN DO ~FadeFromColor([10.0],0)
~ GOTO 308
END

IF ~~ THEN BEGIN 308 // from: 307.0
  SAY #36139 /* ~М-м-м. Не плохо. Я бы оценила это в шесть баллов из десяти. Неплохой результат.~ [BD36139] */
  IF ~~ THEN REPLY #36140 /* ~Полагаю, мне нужно продолжить практиковаться, не так ли?~ */ GOTO 309
  IF ~~ THEN REPLY #36141 /* ~В следующий раз буду стараться сильнее.~ */ GOTO 309
END

IF ~~ THEN BEGIN 309 // from: 308.0 308.1
  SAY #36142 /* ~...Ох, ладно... Ох, эй! Нам нужно. Эм-м-м. Идти. Да.~ [BD36142] */
  IF ~~ THEN GOTO 311
  IF ~  NumInPartyGT(2)
~ THEN GOTO 310
END

IF ~~ THEN BEGIN 310 // from: 309.1
  SAY #36143 /* ~Остальные пялятся.~ [BD36143] */
  IF ~~ THEN GOTO 311
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 208
END

IF ~~ THEN BEGIN 311 // from: 309.0 310.0
  SAY #36144 /* ~Вперед!~ [BD36144] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 312 // from:
  SAY #36148 /* ~Много дел. Да. Вперед!~ [BD36148] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 313 // from: 301.1
  SAY #36149 /* ~А-а-а. Да, думаю, это мысль. Мы... должны продолжать в этом духе. Вперед!~ [BD36149] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 314 // from: 301.2
  SAY #36150 /* ~Не знаю, не важно. Он причинил мне достаточно страданий. Вперед!~ [BD36150] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 315 // from: 301.3
  SAY #36151 /* ~Это мне подходит! Вперед!~ [BD36151] */
  IF ~~ THEN DO ~AddJournalEntry(59555,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 316 // from: 306.0
  SAY #36152 /* ~Это место, куда души попадают после смерти физического тела. Не самое лучшее место для посещения. Не думаю, что у тебя будет возможность выжить там, даже если у Адоя это получилось.~ [BD36152] */
  IF ~~ THEN GOTO 319
END

IF ~~ THEN BEGIN 317 // from: 306.1
  SAY #36153 /* ~Ага. Я понятия не имею, как он туда залез.~ [BD36153] */
  IF ~~ THEN GOTO 318
END

IF ~~ THEN BEGIN 318 // from: 306.2 317.0
  SAY #36155 /* ~Моя магия в прошлом и не такое вытворяла... Полагаю, что такой результат тоже возможен.~ [BD36155] */
  IF ~~ THEN GOTO 319
END

IF ~~ THEN BEGIN 319 // from: 306.3 316.0 318.0
  SAY #36156 /* ~Он сказал, что где-то есть некая гора, которая может помочь ему освободиться. Да, я думаю, он сказал гора. Просто, он был взволнован. В любом случае, если я сумею найти Гору Непент, я смогу вернуть его на Материальный План.~ [BD36156] */
  IF ~~ THEN REPLY #36157 /* ~Итак, с чего мы начнем?~ */ GOTO 321
  IF ~~ THEN REPLY #36158 /* ~И зачем нам это делать?..~ */ GOTO 320
  IF ~~ THEN REPLY #36159 /* ~Гора Непент. Мне не доводилось о ней слышать.~ */ GOTO 322
  IF ~~ THEN REPLY #36160 /* ~Ты же понимаешь, что это отвлекает нас от основной задачи? Если мы сможем помочь Адою — хорошо, но остановить Каэлар — важнее.~ */ GOTO 323
END

IF ~~ THEN BEGIN 320 // from: 319.1
  SAY #36161 /* ~Затем, что если бы меня затянуло в некий лимб, а другой необузданный маг знал бы об этом, то, я надеюсь, он бы постарался вытащить меня оттуда.~ [BD36161] */
  IF ~~ THEN GOTO 321
END

IF ~~ THEN BEGIN 321 // from: 319.0 320.0
  SAY #36162 /* ~Адой сообщит, когда мы будем рядом. Ориентировочно это к северу отсюда, так что нам по пути... я думаю. Скоро мы это выясним.~ [BD36162] */
  IF ~~ THEN DO ~AddJournalEntry(59556,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 322 // from: 319.2
  SAY #36163 /* ~Ага. Я тоже. Адой сообщит, когда мы будем рядом. Ориентировочно это к северу отсюда, так что нам по пути... я думаю. Скоро мы это выясним.~ [BD36163] */
  IF ~~ THEN DO ~AddJournalEntry(59556,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 323 // from: 319.3
  SAY #36164 /* ~Понимаю. Адой сообщит, когда мы будем рядом. Ориентировочно это к северу отсюда, так что нам по пути... я думаю. Скоро мы это выясним.~ [BD36164] */
  IF ~~ THEN DO ~AddJournalEntry(59556,QUEST)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",10)
GlobalLT("bd_neera_items","global",5)
~ THEN BEGIN 324 // from:
  SAY #40082 /* ~Нет. Нет. Нет. НЕТ. Э-э. Нет, нет, нет, нет, нет, нет, НЕТ. ХВАТИТ!~ [BD40082] */
  IF ~~ THEN REPLY #40083 /* ~Нира? С тобой всё в порядке?~ */ DO ~SetGlobal("bd_neera_plot","global",11)
~ GOTO 325
  IF ~~ THEN REPLY #40084 /* ~Адой?~ */ DO ~SetGlobal("bd_neera_plot","global",11)
~ GOTO 326
  IF ~~ THEN REPLY #40085 /* ~Ты бредишь? Что с тобой происходит?~ */ DO ~SetGlobal("bd_neera_plot","global",11)
~ GOTO 326
END

IF ~~ THEN BEGIN 325 // from: 324.0
  SAY #40086 /* ~Это зависит от того, что ты подразумеваешь под  «всё в порядке» — постой, нет, не всё, и я не в порядке. Я совсем не в порядке!~ [BD40086] */
  IF ~~ THEN GOTO 326
END

IF ~~ THEN BEGIN 326 // from: 324.1 324.2 325.0
  SAY #40088 /* ~Я больше не могу это терпеть, <CHARNAME>. Если я пробуду еще один день с Адоем, который жужжит у меня в голове, то я... Я не знаю, что я сделаю, но явно не что-то хорошее. Я хочу, чтобы он исчез, сейчас же!~ [BD40088] */
  IF ~~ THEN REPLY #40089 /* ~Что я могу сделать? У меня нет всех ингредиентов, которые нужны для твоего зелья.~ */ GOTO 327
  IF ~~ THEN REPLY #40090 /* ~Ты можешь сделать зелье из того, что у тебя есть?~ */ GOTO 330
  IF ~~ THEN REPLY #40091 /* ~Я могу тебя вырубить. Это остановит его болтовню в твоей голове, а ты прекратишь нести чушь.~ */ GOTO 328
END

IF ~~ THEN BEGIN 327 // from: 326.0
  SAY #40092 /* ~Мне всё равно. В следующий раз, когда мы будем отдыхать, я сделаю зелье с тем, что у меня есть. Нужно же предпринять хоть ЧТО-ТО.~ [BD40092] */
  IF ~~ THEN DO ~AddJournalEntry(59557,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 328 // from: 326.2
  SAY #40096 /* ~Вот именно — это НЕ остановит его болтовню. Даже когда я сплю или бес сознания, он всё еще ворчит в моей голове! ДА, Я СКАЗАЛА ВОРЧИТ. ПОТОМУ ЧТО ТЫ ВОРЧУН. ВОРЧЛИВЕЕ НЕ БЫВАЕТ.~ [BD40096] */
  IF ~~ THEN GOTO 329
END

IF ~~ THEN BEGIN 329 // from: 328.0 330.0
  SAY #40098 /* ~Мне всё равно, сколько у меня ингредиентов для зелья. Я сделаю его в следующий раз, когда мы остановимся, чтобы отдохнуть. Нужно же предпринять хоть ЧТО-ТО.~ [BD40098] */
  IF ~~ THEN DO ~AddJournalEntry(59557,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 330 // from: 326.1
  SAY #40103 /* ~Это рискованно, но это риск, на который я должна пойти.~ [BD40103] */
  IF ~~ THEN GOTO 329
END

IF ~  Global("bd_neera_plot","global",11)
GlobalLT("bd_neera_items","global",5)
~ THEN BEGIN 331 // from:
  SAY #40110 /* ~Я обстоятельно подготовилась к тому, чтобы это закончилось. Иди спать, <CHARNAME>. На изготовление зелья уйдет время.~ [BD40110] */
  IF ~~ THEN REPLY #40111 /* ~Ты уверена, что хочешь сделать это, Нира? Может мы еще найдем другие ингредиенты для зелья...~ */ DO ~SetGlobal("bd_neera_plot","global",12)
~ GOTO 332
  IF ~~ THEN REPLY #40112 /* ~Сделать его сейчас — плохая идея. Не могла бы ты еще немного подождать?~ */ DO ~SetGlobal("bd_neera_plot","global",12)
~ GOTO 334
  IF ~~ THEN REPLY #40113 /* ~Ты настроена решительно, не так ли? Это глупо, но глупость бывает забавной. Действуй, я не стану останавливать тебя.~ */ DO ~SetGlobal("bd_neera_plot","global",12)
~ GOTO 335
END

IF ~~ THEN BEGIN 332 // from: 331.0
  SAY #40114 /* ~Это происходит... ДА, ТАК И ЕСТЬ. ТЫ НЕ МОЖЕШЬ ОСТАНОВИТЬ МЕНЯ.~ [BD40114] */
  IF ~~ THEN GOTO 333
END

IF ~~ THEN BEGIN 333 // from: 332.0 334.0
  SAY #40115 /* ~Разве ты не видишь? Я не могу больше это терпеть! Не могу. Не буду. Иди спать. Поговорим об этом через несколько часов.~ [BD40115] */
  IF ~~ THEN DO ~RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 334 // from: 331.1
  SAY #40116 /* ~Даже если зелье убьет меня — это куда лучше, чем жужжание Адоя в моей голове. ВСЁ ВЕРНО, Я ЛУЧШЕ УМРУ, ЧЕМ БУДУ СЛУШАТЬ ТЕБЯ... Мне НАПЛЕВАТЬ на твои чувства!~ [BD40116] */
  IF ~~ THEN GOTO 333
END

IF ~~ THEN BEGIN 335 // from: 331.2
  SAY #40117 /* ~Хорошо, спасибо за поддержку. А сейчас иди спать, мне нужно работать.~ [BD40117] */
  IF ~~ THEN DO ~RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",13)
GlobalLT("bd_neera_items","global",5)
~ THEN BEGIN 336 // from:
  SAY #47414 /* ~Да. ДА! Тишина, замечательная, удивительная, СЛАВНАЯ тишина! Это работает! Но... что-то не так. Адой пропал, но... что происходит со мной...?~ [BD47414] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_neera_plot","global",14)
SmallWait(5)
ReallyForceSpellRES("bdconfus",Myself)
SmallWait(15)
SetSequence(SEQ_READY)
SmallWait(5)
StartDialogNoSet(Player1)
~ EXIT
  IF ~  Global("bd_neera_items","global",3)
~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_neera_plot","global",14)
SmallWait(5)
ReallyForceSpellRES("bdconfus",Myself)
SmallWait(15)
ReallyForceSpellRES("bdneera2",Myself)
SmallWait(15)
SetSequence(SEQ_READY)
SmallWait(5)
StartDialogNoSet(Player1)
~ EXIT
  IF ~  Global("bd_neera_items","global",2)
~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_neera_plot","global",14)
SmallWait(5)
ReallyForceSpellRES("bdconfus",Myself)
SmallWait(15)
ReallyForceSpellRES("bdneera2",Myself)
SmallWait(15)
SetSequence(SEQ_READY)
ReallyForceSpellRES("bdneera2",Myself)
SmallWait(15)
SetSequence(SEQ_READY)
SmallWait(5)
StartDialogNoSet(Player1)
~ EXIT
  IF ~  GlobalLT("bd_neera_items","global",2)
~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_neera_plot","global",14)
SmallWait(5)
ReallyForceSpellRES("bdconfus",Myself)
SmallWait(15)
ReallyForceSpellRES("bdneera2",Myself)
SmallWait(15)
SetSequence(SEQ_READY)
ReallyForceSpellRES("bdneera2",Myself)
SmallWait(15)
ReallyForceSpellRES("bdneera3",Myself)
SetGlobalTimer("bd_neera_boom_timer","global",TWO_ROUNDS)
SetGlobal("bd_neera_boom","global",1)
SmallWait(15)
SetSequence(SEQ_READY)
SmallWait(5)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",14)
GlobalGT("bd_neera_items","global",2)
~ THEN BEGIN 337 // from:
  SAY #47415 /* ~Что ж. Это не идеально. Но лучше это, чем кто-то ещё бесконечно бормочущий в моей голове.~ [BD47415] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
AddJournalEntry(59558,QUEST_DONE)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",14)
Global("bd_neera_items","global",2)
~ THEN BEGIN 338 // from:
  SAY #47416 /* ~О, боги... Что я наделала?~ [BD47416] */
  IF ~~ THEN REPLY #47417 /* ~Всё не так плохо, Нира. Ты с этим справишься. Я позабочусь об этом.~ */ DO ~SetGlobal("bd_neera_plot","global",15)
~ GOTO 339
  IF ~~ THEN REPLY #47418 /* ~Ты знала, что пьёшь зелье, в котором есть недостаток, и теперь за это приходиться расплачиваться.~ */ DO ~SetGlobal("bd_neera_plot","global",15)
~ GOTO 340
END

IF ~~ THEN BEGIN 339 // from: 338.0 341.0
  SAY #47419 /* ~С-спасибо, <CHARNAME>. Я не знаю, что бы я делала без тебя...~ [BD47419] */
  IF ~~ THEN DO ~AddJournalEntry(59558,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 340 // from: 338.1
  SAY #47421 /* ~Разве твоя мать никогда не говорила тебе, что если ты не можешь сказать ничего приятного о... нет. Мне так кажется, что она не говорила, не так ли? Извини, <CHARNAME>.~ [BD47421] */
  IF ~~ THEN GOTO 341
END

IF ~~ THEN BEGIN 341 // from: 340.0
  SAY #47422 /* ~Просто... я знала, что принимать зелье было рискованно, но я никогда не ожидала... этого. Я думаю, что... мне нужно побыть одной в данный момент.~ [BD47422] */
  IF ~~ THEN REPLY #47423 /* ~Нет. Тебе нужно быть с друзьями в данный момент. Я не позволю столкнуться с этим в одиночку.~ */ GOTO 339
  IF ~~ THEN REPLY #47424 /* ~Я понимаю. Но тебе не нужно проходить через это в одиночку. Если передумаешь, возвращайся в лагерь. Я в скором времени сам туда приду.~ */ GOTO 342
  IF ~~ THEN REPLY #47425 /* ~Прояви силу воли, девочка. Ты сделала ошибку - расплачивайся. Не заставляй МЕНЯ страдать из-за этого тоже.~ */ GOTO 343
END

IF ~~ THEN BEGIN 342 // from: 341.1
  SAY #47426 /* ~Так и сделаю. Прощай, <CHARNAME>. Пока, по крайней мере.~ [BD47426] */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
AddJournalEntry(59558,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 343 // from: 341.2
  SAY #47427 /* ~Ты всегда стараешься ради меня, не так ли? Отлично. Я останусь с тобой. Но не думай, что я буду рада этому.~ [BD47427] */
  IF ~~ THEN DO ~AddJournalEntry(59558,QUEST_DONE)
~ EXIT
END

IF ~  Global("bd_neera_plot","global",14)
GlobalLT("bd_neera_items","global",2)
~ THEN BEGIN 344 // from:
  SAY #47428 /* ~<CHARNAME>... мне кажется, что тебе стоит бежать сейчас.~ [BD47428] */
  IF ~~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
AddJournalEntry(59559,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("glint")
~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
AddJournalEntry(59559,QUEST_DONE)
~ EXTERN ~BDGLINTJ~ 209
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
AddJournalEntry(59559,QUEST_DONE)
~ EXTERN ~BDDYNAHJ~ 88
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN DO ~SetGlobal("bd_neera_plot","global",15)
AddJournalEntry(59559,QUEST_DONE)
~ EXTERN ~BDCORWIJ~ 121
END

IF ~~ THEN BEGIN 345 // from:
  SAY #58551 /* ~Ты мог бы назвать её «Пятьдесят оттенков того, что взбрело мне в голову».~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 15
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 112
END
