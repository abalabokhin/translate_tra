// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJEGG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJEGG~

IF ~~ THEN BEGIN 0 // from:
  SAY #65946 /* ~Большая часть припасов уничтожена, герой. Освободительный поход найдет в этих стенах очень мало пользы.~ */
  IF ~~ THEN EXTERN ~BDBFORT2~ 0
END

IF ~  Global("bd_jegg_forge","bd2100",0)
IsValidForPartyDialogue("mkhiin")
Global("bd_jegg_reacts_to_mkhiin","global",0)
OR(2)
Global("bd_205_stakeout","global",0)
GlobalGT("bd_205_stakeout","global",4)
~ THEN BEGIN 1 // from:
  SAY #43694 /* ~Проклятье! Гоблин!~ [BD43694] */
  IF ~  NumTimesTalkedToGT(0)
~ THEN REPLY #43695 /* ~Успокойся. М'Кхиин со мной.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 2
  IF ~  NumTimesTalkedTo(0)
~ THEN REPLY #43695 /* ~Успокойся. М'Кхиин со мной.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 3
  IF ~  NumTimesTalkedTo(0)
~ THEN REPLY #43696 /* ~Всё в порядке, всё в порядке. Она со мной. Я <CHARNAME>. Не враг.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 4
  IF ~  NumTimesTalkedTo(0)
~ THEN REPLY #43697 /* ~Тебе не нужно опасаться гоблина.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43698 /* ~Учитывая обстоятельства, я думаю, я достаточно спокоен, большое спасибо.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.3
  SAY #43699 /* ~Ну, тогда всё в порядке. Или было бы, если бы я знал, кто ты, мать твою.~ */
  IF ~  Global("bd_bridgefort_plot","global",5)
Global("bd_jegg_plot","global",0)
~ THEN REPLY #65992 /* ~Меня зовут <CHARNAME>. Кхалид послал меня поговорить с тобой о запасах форта.~ */ DO ~SetGlobal("bd_jegg_plot","global",1)
~ GOTO 16
  IF ~~ THEN REPLY #43700 /* ~Прости. Я <CHARNAME>. Я здесь, чтобы помочь.~ */ EXTERN ~BDMKHIIJ~ 6
  IF ~  !Race(Player1,DWARF)
Global("bd_205_know_jegg","locals",0)
~ THEN REPLY #43701 /* ~Я <CHARNAME>. А ты?..~ */ DO ~SetGlobal("bd_205_know_jegg","locals",1)
~ GOTO 11
  IF ~  Race(Player1,DWARF)
Global("bd_205_know_jegg","locals",0)
~ THEN REPLY #43701 /* ~Я <CHARNAME>. А ты?..~ */ DO ~SetGlobal("bd_205_know_jegg","locals",1)
~ GOTO 12
  IF ~~ THEN REPLY #43702 /* ~Расслабься. Я <CHARNAME>, и я на твоей стороне.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.4
  SAY #43704 /* ~Друзья приходят с гоблином и хотят помочь? Так я тебе и поверила. Что тебе нужно от меня?~ */
  IF ~  Global("bd_bridgefort_plot","global",5)
Global("bd_jegg_plot","global",0)
~ THEN REPLY #65993 /* ~Кхалид послал меня поговорить с тобой о запасах форта.~ */ DO ~SetGlobal("bd_jegg_plot","global",1)
~ GOTO 16
  IF ~~ THEN REPLY #43706 /* ~Ты кузнец форта, верно? Я хочу посмотреть, какое оружие и доспехи у тебя есть.~ */ GOTO 13
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #65994 /* ~Можно ли использовать эти осколки камня от валуна, пробившего крышу, для изготовления оружия?~ */ GOTO 43
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #65995 /* ~У меня есть эта драконья чешуя. Ты можешь из неё что-нибудь сделать?~ */ GOTO 58
  IF ~  PartyHasItem("bdmisc66")
~ THEN REPLY #70006 /* ~Я надеялся, что ты сможешь сделать что-нибудь из этого панциря жука-носорога.~ */ GOTO 61
  IF ~~ THEN REPLY #43707 /* ~Мне ничего от тебя не надо.~ */ GOTO 10
END

IF ~  Global("bd_jegg_forge","bd2100",0)
GlobalLT("BD_SDD200","GLOBAL",4)
OR(2)
!IsValidForPartyDialogue("mkhiin")
Global("bd_jegg_reacts_to_mkhiin","global",1)
OR(2)
Global("bd_205_stakeout","global",0)
Global("bd_205_forge_destroyed","global",1)
~ THEN BEGIN 5 // from: 2.0
  SAY #43709 /* ~Что тебе нужно?~ [BD43709] */
  IF ~  Global("bd_bridgefort_plot","global",5)
Global("bd_jegg_plot","global",0)
~ THEN REPLY #65996 /* ~Кхалид послал меня поговорить с тобой о запасах форта.~ */ DO ~SetGlobal("bd_jegg_plot","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 16
  IF ~  !Race(Player1,DWARF)
Global("bd_205_know_jegg","locals",0)
~ THEN REPLY #43711 /* ~Я <CHARNAME>. А ты?..~ */ DO ~SetGlobal("bd_205_know_jegg","locals",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 11
  IF ~  Race(Player1,DWARF)
Global("bd_205_know_jegg","locals",0)
~ THEN REPLY #43711 /* ~Я <CHARNAME>. А ты?..~ */ DO ~SetGlobal("bd_205_know_jegg","locals",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 12
  IF ~  False()
GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 60
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 54
  IF ~  False()
GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 53
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 54
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #65994 /* ~Можно ли использовать эти осколки камня от валуна, пробившего крышу, для изготовления оружия?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 43
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #65995 /* ~У меня есть эта драконья чешуя. Ты можешь из неё что-нибудь сделать?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 58
  IF ~  PartyHasItem("bdmisc66")
~ THEN REPLY #70439 /* ~Хочу, чтобы ты сделал что-нибудь полезное из этого панциря жука-носорога, если ты конечно умеешь.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 61
  IF ~~ THEN REPLY #43712 /* ~Ты кузнец форта, верно? Я хочу посмотреть, какое оружие и доспехи у тебя есть.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 13
  IF ~~ THEN REPLY #43713 /* ~Мне от тебя ничего не нужно.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 11.1
  SAY #46517 /* ~Значит, ты хочешь узнать о Меттроуне.~ */
  IF ~~ THEN REPLY #46518 /* ~Ты веришь, что он совершил кражу.~ */ GOTO 7
  IF ~~ THEN REPLY #46519 /* ~Ты видел, как он взял ветчину?~ */ GOTO 7
  IF ~~ THEN REPLY #46520 /* ~Он настаивает на своей невиновности. Ты видел, как он взял ветчину?~ */ GOTO 7
  IF ~~ THEN REPLY #46521 /* ~Я достаточно его знаю.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #46526 /* ~Я не видела, что он взял её, но я бы видела, если бы кто-то другой это сделал. Я всё время работала в кузнице, он был прямо за углом. Я слышала, как он храпел какое-то время, но я подумала, что ему нужно поспать, и если кто-нибудь придет, я здесь, верно?~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #46528 /* ~Больше никто не приходил. Но мешки с зерном были разорваны, а ветчина пропала. Если бы Мэттроун этого не делал, тот, кто это сделал, должен был быть невидим или ниже, чем я, чтобы проскользнуть мимо меня, пока я была в кузнице.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #46529 /* ~Теперь, если вы меня извините, я продолжу свою работу.~ */
  IF ~~ THEN REPLY #46531 /* ~Какое оружие и броня у вас в наличии?~ */ GOTO 13
  IF ~~ THEN REPLY #46532 /* ~Я верю, что мы закончили.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 4.5 5.11 6.3 9.1 14.8
  SAY #43714 /* ~Тогда отвали. У меня есть дела. ~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2 5.1
  SAY #43715 /* ~Нет времени. Говори, что нужно, или проваливай.~ */
  IF ~~ THEN REPLY #43716 /* ~Хочу знать с кем разговариваю.~ */ GOTO 12
  IF ~  Global("bd_209_status","global",1)
~ THEN REPLY #46535 /* ~Я хотел бы поговорить с вами о какой-то украденной едой.~ */ GOTO 6
  IF ~~ THEN REPLY #43718 /* ~Отлично. Позволь посмотреть, какое оружие у тебя есть.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 3.3 5.2 11.0
  SAY #43719 /* ~Меня зовут Хиллкарвер, Джегг Хиллкарвер. МИССИС Джегг Хиллкарвер я была до тех пор, пока освободители не попытались взять форт.~ [BD43719] */
  IF ~~ THEN REPLY #43721 /* ~Твой муж умер, сражаясь за благородное дело. Соболезную твоей утрате.~ */ GOTO 14
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #65994 /* ~Можно ли использовать эти осколки камня от валуна, пробившего крышу, для изготовления оружия?~ */ GOTO 43
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #65995 /* ~У меня есть эта драконья чешуя. Ты можешь из неё что-нибудь сделать?~ */ GOTO 58
  IF ~  PartyHasItem("bdmisc66")
~ THEN REPLY #70440 /* ~Можешь сделать что-нибудь полезное из этого панциря жука-носорога ?~ */ GOTO 61
  IF ~  False()
GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 60
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 54
  IF ~  False()
GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 53
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 54
  IF ~  Global("bd_jegg_discount","global",0)
~ THEN REPLY #43722 /* ~Простите, что вторгаюсь в ваше горе, госпожа Хиллкарвер. Я тоже сражаюсь за Бриджфорт... и хочу посмотреть, какое у вас есть оружие и доспехи?~ */ DO ~SetGlobal("bd_jegg_discount","global",1)
ChangeStoreMarkup("bdjegg01",30,130)
ChangeStoreMarkup("bdjegg02",30,130)
~ GOTO 13
  IF ~  Global("bd_jegg_discount","global",1)
~ THEN REPLY #43722 /* ~Простите, что вторгаюсь в ваше горе, госпожа Хиллкарвер. Я тоже сражаюсь за Бриджфорт... и хочу посмотреть, какое у вас есть оружие и доспехи?~ */ GOTO 13
  IF ~~ THEN REPLY #43723 /* ~Каэлар заплатит за то, что она сделала тебе и твоему мужу. Обещаю. А теперь покажи мне свои товары.~ */ GOTO 13
  IF ~~ THEN REPLY #43725 /* ~Ради победы нужно чем-то жертвовать. Оставлю тебя наедине с твоим горем.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 4.1 5.10 9.0 11.2 12.8 12.9 12.10 14.7
  SAY #43727 /* ~Вот, смотри, но не трогай товар, пока я не коснусь золота. Понятно?~ */
  IF ~~ THEN DO ~StartStore("bdjegg01",LastTalkedToBy)
~ EXIT
  IF ~  Global("bd_205_forge_destroyed","global",1)
~ THEN DO ~StartStore("bdjegg02",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #43728 /* ~Я тоже. Но сейчас с этим ничего не поделаешь. Чем тебе помочь?~ */
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #65994 /* ~Можно ли использовать эти осколки камня от валуна, пробившего крышу, для изготовления оружия?~ */ GOTO 43
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #65995 /* ~У меня есть эта драконья чешуя. Ты можешь из неё что-нибудь сделать?~ */ GOTO 58
  IF ~  False()
GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 60
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 54
  IF ~  False()
GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 53
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 54
  IF ~~ THEN REPLY #43730 /* ~Я прошу лишь не терять надежды. Каэлар ответит передо мной, клянусь.~ */ GOTO 15
  IF ~~ THEN REPLY #43731 /* ~Я взгляну, какое оружие и доспехи у тебя есть.~ */ GOTO 13
  IF ~~ THEN REPLY #43732 /* ~Мне от тебя ничего не нужно.~ */ GOTO 10
END

IF ~~ THEN BEGIN 15 // from: 12.11 14.6
  SAY #43733 /* ~Да, хорошо. Так и сделай. А пока я продолжу колотить руду.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 3.0 4.0 5.0 49.0
  SAY #65998 /* ~Да. У нас тут много еды, а также всякого рода вещей: одеяла, масло для ламп и всё такое. Я понимаю, почему освободители хотят прибрать это всё к рукам. Это позволит им отправить больше солдат на поле боя.~ */
  IF ~~ THEN REPLY #65999 /* ~Поэтому, если мы сдадимся освободителям и дадим им то, что они хотят, будет больше солдат противника в Замке Драконьего Копья.~ */ GOTO 17
  IF ~~ THEN REPLY #66000 /* ~Я бы предпочёл не сражаться с большим количеством солдат противника. Я бы, конечно, предпочёл сражаться с меньшим количеством, насколько это возможно.~ */ GOTO 17
  IF ~~ THEN REPLY #66001 /* ~Это объясняет, почему освободители стремятся захватить этот форт.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1 16.2
  SAY #66002 /* ~Да. Если освободители войдут сюда, нам лучше уничтожить припасы, чем оставить их им.~ */
  IF ~~ THEN REPLY #66003 /* ~Мы можем это сделать? Если я договорюсь о капитуляции, ты сможешь уничтожить припасы вовремя?~ */ GOTO 18
  IF ~~ THEN REPLY #66004 /* ~Коварный план. Мне это нравится.~ */ GOTO 18
  IF ~~ THEN REPLY #66005 /* ~Я не позволю освободителям войти сюда.~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1 19.0
  SAY #66006 /* ~Если ты устроишь так, что освободители нас отпустят, я позабочусь о том, чтобы основные запасы были уничтожены. Мы оставим несколько ящиков для вида, но они будут разочарованы своей добычей.~ [BD66006] */
  IF ~~ THEN REPLY #66007 /* ~Спасибо, ты дала мне повод для раздумий.~ */ GOTO 20
  IF ~~ THEN REPLY #66008 /* ~Мне нравится мысль о разочарованных освободителях. Благодарю.~ */ GOTO 20
  IF ~~ THEN REPLY #66009 /* ~Я не планирую сдаваться, но я запомню твои слова.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #66010 /* ~Я это понимаю. Я просто говорю ЕСЛИ.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 20 // from: 18.0 18.1 18.2
  SAY #66014 /* ~Тогда иди. У меня много работы.~ */
  IF ~~ THEN DO ~AddJournalEntry(66016,QUEST)
Face(NE)
~ EXIT
  IF ~  GlobalLT("bd_wynan_plot","global",2)
~ THEN DO ~AddJournalEntry(66015,QUEST)
Face(NE)
~ EXIT
END

IF ~  Global("bd_205_stakeout","global",1)
~ THEN BEGIN 21 // from:
  SAY #46537 /* ~Это он? Это убийца?~ */
  IF ~  Dead("bdwynan")
~ THEN REPLY #46538 /* ~Пожалуйста, говори потише. Шпион будет раскрыт, но мы должны дать им шанс...~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ad",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
~ THEN REPLY #46538 /* ~Пожалуйста, говори потише. Шпион будет раскрыт, но мы должны дать им шанс...~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ae",FALSE)
~ EXIT
  IF ~  Dead("bdwynan")
CheckStatGT(Player1,9,CHR)
~ THEN REPLY #46539 /* ~Ради любви к Богам, тихо!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ad",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
CheckStatGT(Player1,9,CHR)
~ THEN REPLY #46539 /* ~Ради любви к Богам, тихо!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ae",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,10,CHR)
~ THEN REPLY #46539 /* ~Ради любви к Богам, тихо!~ */ GOTO 22
  IF ~  Dead("bdwynan")
CheckStatGT(Player1,11,CHR)
~ THEN REPLY #46540 /* ~Замолчи, идиотка!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ad",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
CheckStatGT(Player1,11,CHR)
~ THEN REPLY #46540 /* ~Замолчи, идиотка!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205ae",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #46540 /* ~Замолчи, идиотка!~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.4 21.7
  SAY #46541 /* ~Нет. У тебя толковый язык! Это самая умная вещь услышанная от тебя!~ */
  IF ~~ THEN EXTERN ~BDBFORT~ 0
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46546 /* ~Да, это я.~ */
  IF ~~ THEN EXTERN ~BDBFORT~ 1
END

IF ~~ THEN BEGIN 24 // from:
  SAY #46552 /* ~Хорошо, Роарк. <CHARNAME> здесь получил <PRO_HISHER> голову я был в некотором роде в опасности. Ерунда и прочее.~ */
  IF ~~ THEN EXTERN ~BDROARK~ 4
END

IF ~~ THEN BEGIN 25 // from:
  SAY #46554 /* ~Не суетись надо мной, мужик! Вернитесь на стены и держите кровавый Освободительный поход!~ */
  IF ~~ THEN DO ~ActionOverride("bdroark",EscapeArea())
ActionOverride("bdbfort",EscapeArea())
ActionOverride("bdbfort3",EscapeArea())
ActionOverride("khalid",EscapeArea())
MoveToPoint([1533.625])
Face(NE)
~ EXIT
END

IF ~  Global("bd_205_stakeout","global",2)
~ THEN BEGIN 26 // from:
  SAY #46556 /* ~Да, со мной все в порядке. Сделай свой ход, асассин.~ */
  IF ~  Dead("bdwynan")
~ THEN REPLY #46557 /* ~Пожалуйста, Госпожа Хиллкарвер -вы собираетесь отдать игру.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205bd",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
~ THEN REPLY #46557 /* ~Пожалуйста, Госпожа Хиллкарвер -вы собираетесь отдать игру.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205be",FALSE)
~ EXIT
  IF ~  Dead("bdwynan")
CheckStatGT(Player1,9,CHR)
~ THEN REPLY #46558 /* ~Ты можешь, ради всей Преисподней, заткнуться?!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205bd",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
CheckStatGT(Player1,9,CHR)
~ THEN REPLY #46558 /* ~Ты можешь, ради всей Преисподней, заткнуться?!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205be",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,10,CHR)
~ THEN REPLY #46558 /* ~Ты можешь, ради всей Преисподней, заткнуться?!~ */ GOTO 27
  IF ~  Dead("bdwynan")
CheckStatGT(Player1,11,CHR)
~ THEN REPLY #46559 /* ~Прикуси свой дурацкий язык или, я клянусь, я его отрежу!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205bd",FALSE)
~ EXIT
  IF ~  !Dead("bdwynan")
CheckStatGT(Player1,11,CHR)
~ THEN REPLY #46559 /* ~Прикуси свой дурацкий язык или, я клянусь, я его отрежу!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205be",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #46559 /* ~Прикуси свой дурацкий язык или, я клянусь, я его отрежу!~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.4 26.7
  SAY #46560 /* ~Хо, противоречишь мне? Кому ты нужен?~ */
  IF ~~ THEN EXTERN ~BDBFORT3~ 0
END

IF ~~ THEN BEGIN 28 // from:
  SAY #46565 /* ~Я тут. И я покончила с этой чертовой ерундой.~ */
  IF ~~ THEN EXTERN ~BDBFORT3~ 1
END

IF ~  Global("bd_205_stakeout","global",3)
~ THEN BEGIN 29 // from:
  SAY #43769 /* ~Нет, нет, я не поверю, что Кхалид — злодей...~ */
  IF ~~ THEN REPLY #43770 /* ~Я не верю, что это он. Сиди тихо и жди. Шпион появится, я в этом уверен.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205cc",FALSE)
~ EXIT
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #43771 /* ~Не могла бы ты заткнуть свой проклятый рот?~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205cc",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #43771 /* ~Не могла бы ты заткнуть свой проклятый рот?~ */ GOTO 30
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #43772 /* ~Молчи, глупая корова! Ты нас выдашь.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205cc",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #43772 /* ~Молчи, глупая корова! Ты нас выдашь.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.2 29.4
  SAY #43773 /* ~Выражайся культурно, ты, банный лист, или оторву тебе язык!~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 22
END

IF ~~ THEN BEGIN 31 // from:
  SAY #43775 /* ~Ничего не случилось! Этот ком в горле заставил меня нервничать из-за какой-то глупости об убийце.~ */
  IF ~~ THEN REPLY #43776 /* ~Тебе не о чем беспокоиться, Кхалид. Уверяю тебя.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #43777 /* ~Ну, это была пустая трата хорошего зелья невидимости.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
  IF ~~ THEN REPLY #43779 /* ~Ничего. С ней ничего не случилось.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205r",FALSE)
~ EXIT
END

IF ~  Global("bd_205_stakeout","global",4)
~ THEN BEGIN 32 // from:
  SAY #43782 /* ~Это он! Он шпион, я это знаю!~ */
  IF ~~ THEN REPLY #43783 /* ~Возможно. Просто... помолчи немного. Давай проследим, что он будет делать.~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205dc",FALSE)
~ EXIT
  IF ~  CheckStatGT(Player1,9,CHR)
~ THEN REPLY #43784 /* ~Ты плохо справляешься с этим, ты в курсе?~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205dc",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,10,CHR)
~ THEN REPLY #43784 /* ~Ты плохо справляешься с этим, ты в курсе?~ */ GOTO 33
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #43785 /* ~Оставь свои причуды и прекрати шевелить губами, или я вырежу их с твоего лица!~ */ DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdc205dc",FALSE)
~ EXIT
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #43785 /* ~Оставь свои причуды и прекрати шевелить губами, или я вырежу их с твоего лица!~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.2 32.4
  SAY #43786 /* ~Довольно! Меня не волнует убийца... Но я больше не потерплю нападок!~ */
  IF ~~ THEN EXTERN ~BDROARK~ 5
END

IF ~~ THEN BEGIN 34 // from:
  SAY #43788 /* ~Это я, Джегг Хиллкарвер.~ */
  IF ~~ THEN EXTERN ~BDROARK~ 6
END

IF ~~ THEN BEGIN 35 // from:
  SAY #43796 /* ~Да, именно, так я и говорила. Забудьте эту утомительную балаболку. Чем я могу быть полезна?~ */
  IF ~~ THEN EXTERN ~BDROARK~ 9
END

IF ~~ THEN BEGIN 36 // from:
  SAY #43797 /* ~Ах-х-х, забудьте эту утомительной балаболку. Чем я могу быть полезна?~ */
  IF ~~ THEN EXTERN ~BDROARK~ 9
END

IF ~~ THEN BEGIN 37 // from:
  SAY #43803 /* ~Так и должно быть. Отвали, у меня есть очень важные дела.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #43804 /* ~Лучше, чем твоя попытка. А теперь отвали, у меня дела.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 39 // from:
  SAY #43805 /* ~Проклятая расточительность — вот, что это было. Убирайся, у меня дела.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~  Global("bd_205_stakeout","global",6)
Dead("bdroark")
Global("bd_205_status","global",3)
~ THEN BEGIN 40 // from:
  SAY #43809 /* ~Должна признать, <CHARNAME>, у меня были сомнения на твой счет.  Но ты сумел<PRO_HIMHER> спасти мне жизнь. Я всегда буду благодарна за это.~ */
  IF ~~ THEN DO ~SetGlobal("bd_205_status","global",4)
~ GOTO 41
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN DO ~SetGlobal("bd_205_status","global",4)
~ GOTO 49
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #43810 /* ~Если когда-нибудь я смогу что-нибудь для тебя сделать, просто скажи.~ */
  IF ~  !Global("bd_205_forge_destroyed","global",1)
~ THEN REPLY #43811 /* ~Щедрое предложение. Надеюсь, мне никогда не придется им воспользоваться, но я буду иметь это в виду.~ */ GOTO 42
  IF ~  !Global("bd_205_forge_destroyed","global",1)
PartyHasItem("bdmisc16")
~ THEN REPLY #43812 /* ~Вообще-то, есть кое-что, с чем ты можешь помочь. Я собрал<PRO_HIMHER> эти осколки из зачарованного камня, которым освободители ударили по нам. У них явно магические свойства... можно ли их соединить с каким-то оружием?~ */ GOTO 43
  IF ~~ THEN REPLY #43813 /* ~Может быть, ты можешь сделать для меня кое-что. Давай посмотрим на твой товар, хорошо?~ */ GOTO 46
  IF ~~ THEN REPLY #43814 /* ~Рад<PRO_HIMHER> спасти твою жизнь. Скоро увидимся, я уверен<PRO_HIMHER>.~ */ GOTO 48
  IF ~~ THEN REPLY #43815 /* ~Пусть <DAYNIGHTALL> сегодня вспомнится тебе, когда мы встретимся вновь.~ */ GOTO 47
END

IF ~~ THEN BEGIN 42 // from: 41.0 45.0 47.0 49.13 55.1 56.0
  SAY #43816 /* ~Извини, но из-за всего этого бардака, я сильно отстаю от графика. Береги себя и помни, что я сказала... если что-то нужно, заходи.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 4.2 5.7 12.1 14.0 41.1 49.7 50.1
  SAY #43817 /* ~О, боги, это волнующе, правда? На какое оружие ты рассчитываешь?~ */
  IF ~~ THEN REPLY #43818 /* ~Что ты можешь предложить мне из мечей?~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",1)
~ GOTO 44
  IF ~~ THEN REPLY #66017 /* ~Как насчёт молота?~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",4)
~ GOTO 44
  IF ~~ THEN REPLY #43820 /* ~Стрелы хорошо послужат мне.~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",2)
~ GOTO 44
  IF ~~ THEN REPLY #66018 /* ~Похоже, из них получатся прекрасные снаряды для пращи.~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",3)
~ GOTO 44
  IF ~~ THEN REPLY #43819 /* ~Вообще-то, я думаю, придержу их у себя чуть подольше.~ */ GOTO 45
END

IF ~~ THEN BEGIN 44 // from: 43.0 43.1 43.2 43.3
  SAY #66019 /* ~Твоё орускоро будет готово.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
TakePartyItem("bdmisc16")
DestroyItem("bdmisc16")
SetGlobalTimer("bd_205_forge_voidstones_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_voidstones","global",1)
StartCutSceneEx("bdcutjeg",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.4 68.1 68.2
  SAY #43821 /* ~Как пожелаешь. Чем меньше мне возиться с проклятыми вещами, тем лучше.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 46 // from: 41.2
  SAY #43822 /* ~Ох, ты хочешь сразу воспользоваться услугой? Не могу жаловаться, я сама предложила... Вот, выбирай.~ */
  IF ~~ THEN DO ~StartStore("bdjegg01",LastTalkedToBy)
~ EXIT
  IF ~  Global("bd_205_forge_destroyed","global",1)
~ THEN DO ~StartStore("bdjegg02",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 41.4
  SAY #43823 /* ~Ага, ага. Сделаю. Я же согласилась, не так ли?~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 48 // from: 41.3
  SAY #43824 /* ~Прощай.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~  Global("bd_jegg_forge","bd2100",0)
!GlobalLT("BD_SDD200","GLOBAL",4)
OR(2)
!IsValidForPartyDialogue("mkhiin")
Global("bd_jegg_reacts_to_mkhiin","global",1)
~ THEN BEGIN 49 // from: 40.1
  SAY #43825 /* ~Привет, я слышала, что благодаря тебе мы не погибли. Полагаю, я обязана тебе за это. Могу ли я что-нибудь сделать для тебя? Оружие нужно? Доспехи?~ */
  IF ~  Global("bd_bridgefort_plot","global",5)
Global("bd_jegg_plot","global",0)
~ THEN REPLY #65996 /* ~Кхалид послал меня поговорить с тобой о запасах форта.~ */ DO ~SetGlobal("bd_jegg_plot","global",1)
SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 16
  IF ~  False()
GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 53
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #67123 /* ~Моё оружие из камня пустоты уже готово?~ */ GOTO 54
  IF ~  False()
GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #67124 /* ~Доспехи М'Кхиин уже готовы?~ */ GOTO 54
  IF ~  False()
!GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #67124 /* ~Доспехи М'Кхиин уже готовы?~ */ GOTO 53
  IF ~  BeenInParty("mkhiin")
!IsValidForPartyDialogue("mkhiin")
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43827 /* ~Ты могла бы сделать для М'Кхиин набор доспехов? У меня не получается найти комплект, который подошел бы ей.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 50
  IF ~  IsValidForPartyDialogue("mkhiin")
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43827 /* ~Ты могла бы сделать для М'Кхиин набор доспехов? У меня не получается найти комплект, который подошел бы ей.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ EXTERN ~BDMKHIIJ~ 7
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #43828 /* ~Вообще-то, есть кое-что, с чем ты можешь помочь. Недавно я собрал<PRO_HIMHER> эти осколки из зачарованного камня. У них явно магические свойства... можно ли их соединить с каким-то оружием?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 43
  IF ~  False()
GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 60
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #65997 /* ~Ты уже закончила работу с драконьей чешуёй?~ */ GOTO 54
  IF ~  PartyHasItem("bdmisc66")
~ THEN REPLY #70441 /* ~Умеешь ли ты делать что-нибудь из панциря жука-носорога?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 61
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #70442 /* ~Что ты можешь сделать из этой драконьей чешуи?~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 58
  IF ~~ THEN REPLY #43829 /* ~Позволь взглянуть на твой товар.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 51
  IF ~~ THEN REPLY #43826 /* ~Щедрое предложение. Буду иметь в виду.~ */ DO ~SetGlobal("bd_pc_met_jegg","global",1)
~ GOTO 42
END

IF ~~ THEN BEGIN 50 // from: 49.5
  SAY #43833 /* ~Займусь этим немедленно.~ */
  IF ~~ THEN REPLY #43834 /* ~Большое спасибо, миссис Хиллкарвер. Я пожалуй пойду.~ */ DO ~SetGlobalTimer("bd_205_mkhiin_armor_timer","global",EIGHT_HOURS)
SetGlobal("bd_205_mkhiin_armor","global",1)
~ GOTO 52
  IF ~  False()
PartyHasItem("bdmisc16")
~ THEN REPLY #66020 /* ~Я также собрал эти каменные осколки. Они явно обладают магическими свойствами. Мне интересно, сможешь ли ты вковать их в какое-нибудь оружие?~ */ GOTO 43
  IF ~  False()
PartyHasItem("BDSCALEG")
~ THEN REPLY #66021 /* ~У меня ещё есть чешуя дракона. Я подумал, можешь ли ты из неё что-нибудь сделать?~ */ GOTO 58
  IF ~  False()
~ THEN REPLY #43835 /* ~С М'Кхиин разобрались. Посмотрим, что у тебя еще есть в наличии.~ */ DO ~SetGlobalTimer("bd_205_mkhiin_armor_timer","global",EIGHT_HOURS)
SetGlobal("bd_205_mkhiin_armor","global",1)
~ GOTO 51
  IF ~  !IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #43836 /* ~Забудь о гоблине. Давай посмотрим, что ещё у тебя есть.~ */ GOTO 51
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #43836 /* ~Забудь о гоблине. Давай посмотрим, что ещё у тебя есть.~ */ EXTERN ~BDMKHIIJ~ 8
END

IF ~~ THEN BEGIN 51 // from: 49.12 50.3 50.4 55.0
  SAY #43838 /* ~Вооружение и доспехи, выкованные в настоящей кузнице дворфов!~ */
  IF ~~ THEN DO ~StartStore("bdjegg01",LastTalkedToBy)
~ EXIT
  IF ~  Global("bd_205_forge_destroyed","global",1)
~ THEN DO ~StartStore("bdjegg02",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 50.0 58.0 58.1 61.0 61.1
  SAY #43839 /* ~А теперь дай мне несколько часов. После этого у меня будет что-то для тебя.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutjeg",TRUE)
~ EXIT
END

IF ~  Global("bd_jegg_forge","bd2100",1)
Global("bd_205_forge_voidstones","global",1)
~ THEN BEGIN 53 // from: 5.5 12.6 14.4 49.1 49.4 63.7 64.2
  SAY #43877 /* ~Ага! Сломала три молота во время работы, но в итоге закончила. Вот.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDBULL02",LastTalkedToBy,80,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 55
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",1)
~ THEN DO ~GiveItemCreate("BDSW1H06",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 55
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",2)
~ THEN DO ~GiveItemCreate("BDAROW02",LastTalkedToBy,80,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 55
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",4)
~ THEN DO ~GiveItemCreate("BDHAMM02",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 5.4 5.6 12.5 12.7 14.3 14.5 49.2 49.3 49.9
  SAY #66022 /* ~Мне нужно больше времени на работу. Приходи попозже, и не убейся за это время.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.0 53.1 53.2 53.3
  SAY #43878 /* ~Надеюсь, пригодится. Я могу еще чем-то помочь?~ */
  IF ~~ THEN REPLY #43880 /* ~Я хочу взглянуть на товары, которые есть у тебя в наличии, если можно.~ */ GOTO 51
  IF ~~ THEN REPLY #43881 /* ~Этого пока достаточно.~ */ GOTO 42
END

IF ~  Global("bd_jegg_forge","bd2100",1)
Global("bd_205_mkhiin_armor","global",1)
~ THEN BEGIN 56 // from: 63.6 76.0
  SAY #43882 /* ~Да, да, да! Доспехи для гоблина готовы. Вот, посмотри.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdchan01",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_mkhiin_armor","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66030,INFO)
~ GOTO 42
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN DO ~GiveItemCreate("bdchan01",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_mkhiin_armor","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66030,INFO)
~ EXTERN ~BDMKHIIJ~ 9
END

IF ~~ THEN BEGIN 57 // from:
  SAY #43884 /* ~Лучше меч снаружи, чем внутри. Ты привыкнешь к этому.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 10
END

IF ~~ THEN BEGIN 58 // from: 4.3 5.8 12.2 14.1 49.11 50.2 85.9
  SAY #66023 /* ~Это отличная чешуя, без сомнения. Какой предмет ты хочешь? Может быть, щит или доспехи?~ */
  IF ~~ THEN REPLY #66024 /* ~Мне нужен щит.~ */ DO ~TakePartyItem("BDSCALEG")
DestroyItem("BDSCALEG")
SetGlobalTimer("bd_205_forge_dragonscale_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_dragonscale","global",1)
SetGlobal("bd_205_forge_dragonscale_item","global",1)
~ GOTO 52
  IF ~~ THEN REPLY #66025 /* ~Доспехи из чешуи дракона.~ */ DO ~TakePartyItem("BDSCALEG")
DestroyItem("BDSCALEG")
SetGlobalTimer("bd_205_forge_dragonscale_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_dragonscale","global",1)
SetGlobal("bd_205_forge_dragonscale_item","global",2)
~ GOTO 52
  IF ~~ THEN REPLY #66026 /* ~Я пока оставлю себе чешую.~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.2 61.2
  SAY #66027 /* ~Ну экипируйся сам.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_jegg_forge","bd2100",1)
Global("bd_205_forge_dragonscale","global",1)
~ THEN BEGIN 60 // from: 5.3 12.4 14.2 49.8
  SAY #66028 /* ~Он готов, и более тонкой работы я ещё не делала. Возьми его, и пусть он защитит тебя во время твоих путешествий.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDLEAT05",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_dragonscale","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66034,INFO)
~ EXIT
  IF ~  Global("bd_205_forge_dragonscale_item","global",1)
~ THEN DO ~GiveItemCreate("BDSHLD05",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_dragonscale","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66034,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 61 // from: 4.4 5.9 12.3 49.10 85.11
  SAY #70007 /* ~Я могла бы сделать что-нибудь с этим. Щит, например. Или какой-нибудь пластинчатый доспех. Что бы ты предпочел?~ */
  IF ~~ THEN REPLY #70008 /* ~Я хотел бы щит.~ */ DO ~TakePartyItem("BDMISC66")
DestroyItem("BDMISC66")
SetGlobalTimer("bd_205_forge_carapace_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_carapace","global",1)
SetGlobal("bd_205_forge_carapace_item","global",1)
~ GOTO 52
  IF ~~ THEN REPLY #70009 /* ~Сделай броню.~ */ DO ~TakePartyItem("BDMISC66")
DestroyItem("BDMISC66")
SetGlobalTimer("bd_205_forge_carapace_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_carapace","global",1)
SetGlobal("bd_205_forge_carapace_item","global",2)
~ GOTO 52
  IF ~~ THEN REPLY #70010 /* ~Я подумаю. Пока придержу этот панцирь.~ */ GOTO 59
END

IF ~  Global("bd_jegg_forge","bd2100",1)
Global("bd_205_forge_carapace","global",1)
~ THEN BEGIN 62 // from:
  SAY #70011 /* ~Вот, пожалуйста. Вышло не очень красиво, но панцирь очень легкий и прочный. Пусть это поможет тебе в твоём путешествии.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDPLAT04",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_carapace","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
~ EXIT
  IF ~  Global("bd_205_forge_carapace_item","global",1)
~ THEN DO ~GiveItemCreate("BDSHLD04",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_carapace","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
~ EXIT
END

IF ~  Global("bd_205_status","global",4)
~ THEN BEGIN 63 // from:
  SAY #43840 /* ~Как дела, <CHARNAME>? ~ */
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43841 /* ~Хорошо, госпожа Хиллкарвер. А у вас?~ */ GOTO 64
  IF ~  !Global("bd_205_forge_destroyed","global",1)
GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #43841 /* ~Хорошо, госпожа Хиллкарвер. А у вас?~ */ GOTO 65
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_mkhiin_armor","global",2)
InParty("mhkhiin")
~ THEN REPLY #43841 /* ~Хорошо, госпожа Хиллкарвер. А у вас?~ */ GOTO 76
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43842 /* ~Вы знаете как, Джегг. Мне не на что жаловаться. Но я сделаю это, просто поддерживать себя в форме. А как у вас <DAYNIGHTALL>?~ */ GOTO 64
  IF ~  !Global("bd_205_forge_destroyed","global",1)
GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #43842 /* ~Вы знаете как, Джегг. Мне не на что жаловаться. Но я сделаю это, просто поддерживать себя в форме. А как у вас <DAYNIGHTALL>?~ */ GOTO 65
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_mkhiin_armor","global",2)
~ THEN REPLY #43842 /* ~Вы знаете как, Джегг. Мне не на что жаловаться. Но я сделаю это, просто поддерживать себя в форме. А как у вас <DAYNIGHTALL>?~ */ GOTO 76
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_mkhiin_armor","global",2)
~ THEN REPLY #43843 /* ~Довольно хорошо, хотя было бы лучше, если бы доспехи М'Кхиин были закончены.~ */ GOTO 56
  IF ~  !Global("bd_205_forge_destroyed","global",1)
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #43844 /* ~Освободители пытаются взять меня измором, но я держусь. Тебе удалось сделать что-нибудь из тех чёрных камней, что я тебе отдал<PRO_HIMHER>?~ */ GOTO 53
  IF ~~ THEN REPLY #43845 /* ~Нет времени болтать, Джегг. Позволь мне посмотреть, что у тебя есть в наличии из оружия.~ */ GOTO 66
  IF ~~ THEN REPLY #43846 /* ~Не так хорошо, как было до того, как ты заговорила со мной.~ */ GOTO 72
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.3
  SAY #43847 /* ~Могло быть и лучше, могло быть и значительно хуже.~ */
  IF ~~ THEN REPLY #43848 /* ~Хорошо держать дела в перспективе.~ */ GOTO 67
  IF ~~ THEN REPLY #43849 /* ~Мне знакомо это чувство. Можно мне посмотреть, какое оружие у тебя есть в наличии?~ */ GOTO 66
  IF ~~ THEN REPLY #43850 /* ~Твои слова да богам в уши. Тебе удалось сделать что-нибудь из тех чёрных камней, что я тебе отдал<PRO_HIMHER>?~ */ GOTO 53
  IF ~~ THEN REPLY #43851 /* ~Конечно, так и будет, когда всё это закончится. Не стану тебя больше отвлекать.~ */ GOTO 70
END

IF ~~ THEN BEGIN 65 // from: 63.1 63.4
  SAY #43852 /* ~Я пашу как рабыня над доспехами для твоего гоблина. Они ещё не готовы, но прогресс есть.~ */
  IF ~~ THEN REPLY #43853 /* ~Не буду тебе мешать.~ */ GOTO 70
  IF ~  !InParty("Mkhiin")
~ THEN REPLY #43854 /* ~Не стоит утруждаться. М'Кхиин больше не сопровождает меня.~ */ GOTO 75
  IF ~~ THEN REPLY #43855 /* ~Всё ясно. Можно мне посмотреть, что ещё у тебя есть в наличии?~ */ GOTO 66
  IF ~~ THEN REPLY #43856 /* ~Сделай как можно скорее. Я зайду к тебе попозже.~ */ GOTO 70
END

IF ~~ THEN BEGIN 66 // from: 63.8 64.1 65.2 69.1
  SAY #43857 /* ~Конечно, конечно. Вот, смотри.~ */
  IF ~~ THEN DO ~StartStore("bdjegg01",LastTalkedToBy)
~ EXIT
  IF ~  Global("bd_205_forge_destroyed","global",1)
~ THEN DO ~StartStore("bdjegg02",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 64.0
  SAY #43858 /* ~Я могу что-то для тебя сделать?~ */
  IF ~~ THEN REPLY #43859 /* ~Нет, нет. Я просто решил<PRO_HIMHER> зайти, убедиться, что с тобой всё хорошо после той истории с Роарком.~ */ GOTO 71
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #43860 /* ~Я просто хотел<PRO_HIMHER>, чтобы ты мне кое с чем помогла. Не так давно мне достались эти осколки камня. У них явно есть магические свойства... Ты не могла бы соединить их с каким-то оружием?~ */ GOTO 68
  IF ~~ THEN REPLY #43861 /* ~Хотелось бы, чтобы смогли, миледи.~ */ GOTO 73
  IF ~~ THEN REPLY #43862 /* ~Мне от тебя ничего не нужно, ни сейчас, ни потом.~ */ GOTO 72
END

IF ~~ THEN BEGIN 68 // from: 67.1
  SAY #43863 /* ~О, боги... Это... тревожно, не так ли? Оставь их мне... Я посмотрю, что смогу сделать с ними.~ */
  IF ~~ THEN REPLY #43864 /* ~Спасибо.~ */ DO ~TakePartyItem("bdmisc16")
DestroyItem("bdmisc16")
SetGlobal("bd_205_forge_voidstones","global",1)
AddJournalEntry(66031,QUEST)
~ GOTO 69
  IF ~~ THEN REPLY #43865 /* ~Вообще-то, я, пожалуй, придержу их у себя чуть подольше.~ */ GOTO 45
  IF ~~ THEN REPLY #43866 /* ~Оставить их с тобой? Я так не думаю.~ */ GOTO 45
END

IF ~~ THEN BEGIN 69 // from: 68.0 75.0
  SAY #43867 /* ~Я могу тебе помочь чем-то еще?~ */
  IF ~~ THEN REPLY #43868 /* ~Нет, я думаю, это всё. Я вернусь позже.~ */ GOTO 70
  IF ~~ THEN REPLY #43869 /* ~Я хочу взглянуть на то, какие предметы у тебя есть в наличии, если можно.~ */ GOTO 66
  IF ~~ THEN REPLY #43870 /* ~Этого пока достаточно. Всего хорошего.~ */ GOTO 73
END

IF ~~ THEN BEGIN 70 // from: 64.3 65.0 65.3 69.0
  SAY #43871 /* ~Ага. Так и сделай. До скорой встречи.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 67.0
  SAY #43872 /* ~Что ж, я рада это слышать. Как я уже говорила, бывало и лучше, но было бы еще хуже, если бы не ты. Всего хорошего, <CHARNAME>. Мы ещё с тобой поговорим, я уверена.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 63.9 67.3
  SAY #43873 /* ~Тогда оставлю тебя заниматься своим делом.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 73 // from: 67.2 69.2
  SAY #43875 /* ~Тогда оставлю тебя заниматься своим делом.~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #43876 /* ~<CHARNAME>, я ценю это и всё остальное, но я не придворная дама. Зови меня Джегг. Береги себя, слышишь?~ */
  IF ~~ THEN DO ~Face(NE)
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 65.1
  SAY #43886 /* ~Ох, да? Правильный выбор, расстаться с ней. Гоблинам нельзя доверять.~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 76 // from: 63.2 63.5
  SAY #43887 /* ~Я рада, что ты здесь, <CHARNAME>. У меня есть кое-что для тебя...~ */
  IF ~~ THEN GOTO 56
END

IF ~  Global("bd_jegg_forge","bd3000",0)
IsValidForPartyDialogue("mkhiin")
Global("bd_jegg_reacts_to_mkhiin","global",0)
~ THEN BEGIN 77 // from:
  SAY #43694 /* ~Проклятье! Гоблин!~ [BD43694] */
  IF ~  OR(2)
Global("bd_pc_met_jegg","global",1)
NumTimesTalkedToGT(0)
~ THEN REPLY #70455 /* ~Успокойся. М'Кхиин со мной.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
~ GOTO 81
  IF ~  Global("bd_pc_met_jegg","global",0)
NumTimesTalkedTo(0)
~ THEN REPLY #70455 /* ~Успокойся. М'Кхиин со мной.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
~ GOTO 80
  IF ~  Global("bd_pc_met_jegg","global",0)
NumTimesTalkedTo(0)
~ THEN REPLY #70456 /* ~Не бойся, кузнец - гоблин со мной. Я <CHARNAME>.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
~ GOTO 80
  IF ~  Global("bd_pc_met_jegg","global",0)
NumTimesTalkedTo(0)
~ THEN REPLY #43697 /* ~Тебе не нужно опасаться гоблина.~ */ DO ~SetGlobal("bd_jegg_reacts_to_mkhiin","global",1)
~ GOTO 79
END

IF ~~ THEN BEGIN 78 // from: 79.0 80.0 81.0 82.0 84.0
  SAY #66987 /* ~Я думаю, что нам нужны все силы, которые мы можем собрать, чтобы положить конец Каэлар и ее последователям.~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 79 // from: 77.3
  SAY #66988 /* ~Нечего бояться от гоблина, да? А как насчёт тебя? Я слышала, что произошло на Мосту Боарескир...~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 80 // from: 77.1 77.2
  SAY #66989 /* ~Я была в Бриджфорте. Я видела, что ты там сделал, и что случилось, когда ты пересёк Боарескир. У тебя ещё в друзьях гоблин!~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 81 // from: 77.0
  SAY #66990 /* ~После того, что произошло на Мосту Боарескир, я не нахожу, что это настолько комфортно, так как было не так давно.~ */
  IF ~~ THEN GOTO 78
END

IF ~  Global("bd_jegg_forge","bd3000",0)
Global("bd_pc_met_jegg","global",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 82 // from:
  SAY #66991 /* ~Ты же герой Врат Балдура, верно? Я была в Бриджфорте и слышала о том, что произошло на Мосту Боарескир. Я не знаю о тебе...~ */
  IF ~~ THEN GOTO 78
END

IF ~  Global("bd_jegg_forge","bd3000",0)
Global("bd_pc_met_jegg","global",1)
NumTimesTalkedTo(0)
~ THEN BEGIN 83 // from:
  SAY #66992 /* ~<CHARNAME>. Похоже, то, что было сделано в Бриджфорте, ничуть не хуже служит тебе.~ */
  IF ~~ THEN REPLY #66993 /* ~Рад снова тебя увидеть, Джегг.~ */ GOTO 84
  IF ~~ THEN REPLY #66994 /* ~Да... «Похоже».~ */ GOTO 85
  IF ~~ THEN REPLY #66995 /* ~Мне мало пользы от добрых слов, кузнец. Мне нужно твоё мастерство.~ */ GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #66996 /* ~Я не уверена, что рада видеть тебя снова. Я слышала, что произошло на Мосту Боарескир.~ */
  IF ~~ THEN GOTO 78
END

IF ~  Global("bd_jegg_forge","bd3000",0)
~ THEN BEGIN 85 // from: 78.0 83.1 83.2
  SAY #70454 /* ~Что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #66997 /* ~Посмотрим, какое оружие и доспехи у тебя в наличии.~ */ GOTO 93
  IF ~  False()
GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #66998 /* ~Ты работала над бронёй для М'кхиин. Она закончена?~ */ GOTO 90
  IF ~  False()
!GlobalTimerExpired("bd_205_mhkiin_armor_timer","global")
Global("bd_205_mkhiin_armor","global",1)
~ THEN REPLY #66998 /* ~Ты работала над бронёй для М'кхиин. Она закончена?~ */ GOTO 91
  IF ~  False()
GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #66999 /* ~Я приносил тебе несколько камней для работы. Тебе удалось что-нибудь с ними сделать?~ */ GOTO 90
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_voidstones_timer","global")
Global("bd_205_forge_voidstones","global",1)
~ THEN REPLY #66999 /* ~Я приносил тебе несколько камней для работы. Тебе удалось что-нибудь с ними сделать?~ */ GOTO 91
  IF ~  IsValidForPartyDialogue("mkhiin")
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43827 /* ~Ты могла бы сделать для М'Кхиин набор доспехов? У меня не получается найти комплект, который подошел бы ей.~ */ EXTERN ~BDMKHIIJ~ 3
  IF ~  BeenInParty("MKHIIN")
!IsValidForPartyDialogue("mkhiin")
Global("bd_205_mkhiin_armor","global",0)
~ THEN REPLY #43827 /* ~Ты могла бы сделать для М'Кхиин набор доспехов? У меня не получается найти комплект, который подошел бы ей.~ */ GOTO 94
  IF ~  False()
GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #67000 /* ~Ты собиралась сделать что-нибудь из драконьей чешуи. Ты это сделала?~ */ GOTO 90
  IF ~  False()
!GlobalTimerExpired("bd_205_forge_dragonscale_timer","global")
Global("bd_205_forge_dragonscale","global",1)
~ THEN REPLY #67000 /* ~Ты собиралась сделать что-нибудь из драконьей чешуи. Ты это сделала?~ */ GOTO 91
  IF ~  PartyHasItem("BDSCALEG")
~ THEN REPLY #65995 /* ~У меня есть эта драконья чешуя. Ты можешь из неё что-нибудь сделать?~ */ GOTO 58
  IF ~  PartyHasItem("bdmisc16")
~ THEN REPLY #67001 /* ~Можешь ли ты превратить эти камни, которые я заполучил во время атаки на Бриджфорт, во что-то полезное?~ */ GOTO 86
  IF ~  PartyHasItem("bdmisc66")
~ THEN REPLY #70006 /* ~Я надеялся, что ты сможешь сделать что-нибудь из этого панциря жука-носорога.~ */ GOTO 61
  IF ~~ THEN REPLY #43713 /* ~Мне от тебя ничего не нужно.~ */ GOTO 92
END

IF ~~ THEN BEGIN 86 // from: 85.10
  SAY #67002 /* ~Да... Это... это немного напрягает, да? Да, думаю, я смогу что-нибудь с ними сделать. Какое оружие ты предпочитаешь?~ */
  IF ~~ THEN REPLY #67003 /* ~Не могла бы ты изготовить хороший меч?~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",1)
~ GOTO 87
  IF ~~ THEN REPLY #67004 /* ~Как насчет боевого молота?~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",4)
~ GOTO 87
  IF ~~ THEN REPLY #67005 /* ~Острые стрелы неплохо послужили бы мне.~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",2)
~ GOTO 87
  IF ~~ THEN REPLY #67006 /* ~Похоже, из них можно сделать отличные снаряды для пращи.~ */ DO ~SetGlobal("bd_205_forge_voidstones_item","global",3)
~ GOTO 87
  IF ~~ THEN REPLY #67007 /* ~Вообще-то, я буду висеть на немного дольше.~ */ GOTO 88
END

IF ~~ THEN BEGIN 87 // from: 86.0 86.1 86.2 86.3
  SAY #67008 /* ~Я сделаю тебе оружие.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
TakePartyItem("bdmisc16")
DestroyItem("bdmisc16")
SetGlobalTimer("bd_205_forge_voidstones_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_voidstones","global",1)
StartCutSceneEx("bdcutjeg",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 88 // from: 86.4
  SAY #67009 /* ~Меня это устраивает. Чем меньше времени мне придется проводить с проклятыми делами, тем счастливее я буду.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 89 // from:
  SAY #67010 /* ~Позволь мне взглянуть... Да, да. Я попробую что-то сделать с ними. Приходи ко мне через три дня.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
TakePartyItem("BDSCALEG")
DestroyItem("BDSCALEG")
SetGlobalTimer("bd_205_forge_dragonscale_timer","global",ONE_DAY)
SetGlobal("bd_205_forge_dragonscale","global",1)
StartCutSceneEx("bdcutjeg",TRUE)
~ EXIT
END

IF ~  Global("bd_jegg_forge","bd3000",1)
~ THEN BEGIN 90 // from: 85.1 85.3 85.7
  SAY #67011 /* ~О. Я думаю, ты будешь очень доволен результатом.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDBULL02",LastTalkedToBy,80,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",1)
~ THEN DO ~GiveItemCreate("BDSW1H06",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",2)
~ THEN DO ~GiveItemCreate("BDAROW02",LastTalkedToBy,80,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_voidstones","global",1)
Global("bd_205_forge_voidstones_item","global",4)
~ THEN DO ~GiveItemCreate("BDHAMM02",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_voidstones","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66032,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_dragonscale","global",1)
Global("bd_205_forge_dragonscale_item","global",1)
~ THEN DO ~GiveItemCreate("BDSHLD05",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_dragonscale","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66034,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_dragonscale","global",1)
Global("bd_205_forge_dragonscale_item","global",2)
~ THEN DO ~GiveItemCreate("BDLEAT05",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_dragonscale","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66034,INFO)
~ GOTO 92
  IF ~  Global("bd_205_forge_carapace","global",1)
Global("bd_205_forge_carapace_item","global",1)
~ THEN DO ~GiveItemCreate("BDSHLD04",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_carapace","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
~ GOTO 92
  IF ~  Global("bd_205_forge_carapace","global",1)
Global("bd_205_forge_carapace_item","global",2)
~ THEN DO ~GiveItemCreate("BDPLAT04",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_forge_carapace","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
~ GOTO 92
  IF ~  Global("bd_205_mkhiin_armor","global",1)
~ THEN DO ~GiveItemCreate("bdchan01",LastTalkedToBy,0,0,0)
SetGlobal("bd_205_mkhiin_armor","global",2)
SetGlobal("bd_jegg_forge","myarea",0)
AddJournalEntry(66030,INFO)
~ GOTO 92
END

IF ~~ THEN BEGIN 91 // from: 85.2 85.4 85.8
  SAY #67012 /* ~Я начала работу с осколками, которые я получила. Это займет некоторое время. Приходи позднее.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 85.12 88.0 90.0 90.1 90.2 90.3 90.4 90.5 90.6 90.7 90.8 91.0
  SAY #67013 /* ~Моя работа зовет меня. Выше топоры, верно?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 93 // from: 85.0
  SAY #67014 /* ~Вот, что у меня есть... С тем, что у меня есть, не стыдно идти в бой, во всяком случае.~ */
  IF ~~ THEN DO ~StartStore("bdjegg01",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 94 // from: 85.6
  SAY #67016 /* ~Ты хочешь, чтобы я сделал доспехи... для гоблина. Потом тебе понадобится двуручный меч для собаки. Ладно, я посмотрю, что можно сделать.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
SetGlobalTimer("bd_205_mkhiin_armor_timer","global",EIGHT_HOURS)
SetGlobal("bd_205_mkhiin_armor","global",1)
StartCutSceneEx("bdcutjeg",TRUE)
~ EXIT
END
