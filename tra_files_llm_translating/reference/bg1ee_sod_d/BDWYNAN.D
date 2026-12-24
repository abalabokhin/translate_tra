// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWYNAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWYNAN~

IF ~  GlobalLT("bd_wynan_plot","global",2)
AreaCheck("bd2100")
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 0 // from:
  SAY #43408 /* ~Уходи! Я занят.~ [BD43408] */
  IF ~~ THEN REPLY #43409 /* ~Ты Винан Хесс, не так ли? Кхалид велел мне обсудить с тобой оборону форта.~ */ DO ~SetGlobal("bd_wynan_plot","global",2)
~ GOTO 1
  IF ~~ THEN REPLY #43407 /* ~Прошу прощения. Никого не хотел<PRO_HIMHER> обидеть.~ */ DO ~SetGlobal("bd_wynan_plot","global",1)
~ GOTO 3
  IF ~~ THEN REPLY #43411 /* ~Я понимаю. Смотреть в угол, тоже очень важная работа.~ */ DO ~SetGlobal("bd_wynan_plot","global",1)
~ GOTO 3
  IF ~~ THEN REPLY #43412 /* ~Следи за языком, старик.~ */ DO ~SetGlobal("bd_wynan_plot","global",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43410 /* ~Ах, отлично. Оборона, значит?.. Она несильна. Несколько воинов, немного наемников и стражников. Большая часть — путешественники, оказавшиеся в ловушке, после того, как крестовый поход пересек Извилистую Реку.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43413 /* ~У меня есть обереги, которые защищают нас от осадного оружия освободителей. Они... погоди. Другой волшебник атакует меня. Я должен сосредоточиться. Мне нужно...~ [BD43413] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
AddJournalEntry(61738,QUEST)
AddJournalEntry(43431,QUEST)
ReallyForceSpellPointRES("SPBD001",[1003.941])
SetGlobal("BD_HARLEM_SHAKE","BD2100",1)
DisplayString(Myself,43415)
~ EXIT
  IF ~  GlobalGT("bd_jegg_plot","global",0)
~ THEN DO ~SetCutSceneLite(TRUE)
AddJournalEntry(67430,QUEST)
AddJournalEntry(43431,QUEST)
ReallyForceSpellPointRES("SPBD001",[1003.941])
SetGlobal("BD_HARLEM_SHAKE","BD2100",1)
DisplayString(Myself,43415)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 0.2 0.3
  SAY #43414 /* ~Я работаю над оберегами, которые уберегают нас от осадного оружия, и для этого мне нужно сосредоточиться. Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #43420 /* ~И я делал это сколько мог. Знаешь, у освободительного похода тоже есть маги. Я не мог поддерживать обереги красной-крови... ты справился бы не лучше!~ [BD43420] */
  IF ~  CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #43421 /* ~Прости меня... Мне не следовало тебя отвлекать.~ */ GOTO 5
  IF ~  !CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #43421 /* ~Прости меня... Мне не следовало тебя отвлекать.~ */ GOTO 6
  IF ~  CheckStatGT(LastTalkedToBy,9,CHR)
~ THEN REPLY #43430 /* ~Мне сказали разыскать тебя. Меня следовало предупредить о критическом характере твоей работы.~ */ GOTO 5
  IF ~  !CheckStatGT(LastTalkedToBy,9,CHR)
~ THEN REPLY #43430 /* ~Мне сказали разыскать тебя. Меня следовало предупредить о критическом характере твоей работы.~ */ GOTO 6
  IF ~  CheckStatGT(LastTalkedToBy,16,CHR)
~ THEN REPLY #43422 /* ~Мне рассказывали, что это происходит с каждым магом один или два раза в жизни.~ */ GOTO 5
  IF ~  !CheckStatGT(LastTalkedToBy,16,CHR)
~ THEN REPLY #43422 /* ~Мне рассказывали, что это происходит с каждым магом один или два раза в жизни.~ */ GOTO 6
  IF ~~ THEN REPLY #43423 /* ~Что сделано, то сделано. Сейчас у нас заботы поважнее.~ */ EXTERN ~BDBF1~ 1
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.2 4.4
  SAY #43427 /* ~Честно говоря, я, скорей всего, не смог бы долго удерживать щит. Чем дольше этот беспорядок длится, тем слабее я становлюсь.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.3 4.5 5.0
  SAY #43424 /* ~Теперь ничего не поделаешь.~ */
  IF ~~ THEN REPLY #43425 /* ~Я плохо себя чувствую. Что-то странное происходит.~ */ EXTERN ~BDBF1~ 1
  IF ~  IsValidForPartyDialogue("EDWIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #43426 /* ~Это нападение еще не закончилось. Камень излучает отрицательное энергетическое поле, истощая силы всех вокруг него.~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  !IsValidForPartyDialogue("EDWIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #43426 /* ~Это нападение еще не закончилось. Камень излучает отрицательное энергетическое поле, истощая силы всех вокруг него.~ */ EXTERN ~BDBF2~ 2
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43428 /* ~Можно что-то сделать с этим гигантским светящимся камнем?~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43428 /* ~Можно что-то сделать с этим гигантским светящимся камнем?~ */ EXTERN ~BDBF1~ 1
  IF ~~ THEN REPLY #43429 /* ~Я не вижу смысла стоять здесь в ожидании следующей атаки освободительного похода. Я пойду.~ */ EXTERN ~BDBF1~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43434 /* ~Это камень... его окружает противоестественная магическая аура.~ */
  IF ~  IsValidForPartyDialogue("EDWIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #43435 /* ~Он излучает отрицательное энергетическое поле, истощая силы всех вокруг него.~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  !IsValidForPartyDialogue("EDWIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #43435 /* ~Он излучает отрицательное энергетическое поле, истощая силы всех вокруг него.~ */ EXTERN ~BDBF2~ 2
  IF ~~ THEN REPLY #43436 /* ~Да, я чувствую, как он ослабляет меня, даже когда мы разговариваем. Как нам это остановить?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43437 /* ~Эдвин? У тебя есть какие-нибудь идеи?~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #43438 /* ~Баэлот, думаю, это по твоей части.~ */ EXTERN ~BDBAELOJ~ 16
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #43439 /* ~Динахейр, сможешь ли ты пролить свет на то, что здесь происходит?~ */ EXTERN ~BDDYNAHJ~ 91
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43440 /* ~Что тебя навело на эту мысль? Светящиеся символы?~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43440 /* ~Что тебя навело на эту мысль? Светящиеся символы?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43441 /* ~С каждой секундой я чувствую, как он высасывает энергию из моего тела. Нужно уходить.~ */ EXTERN ~BDEDWINJ~ 30
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43441 /* ~С каждой секундой я чувствую, как он высасывает энергию из моего тела. Нужно уходить.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2 7.7 7.9
  SAY #43455 /* ~Отрицательная энергия, содержащаяся в камне, распостранится, ослабив всех тех, кого еще не убила наповал за стенами Бриджфорта. Если бы у меня был оригинальный свиток заклинателя, я бы смог приостановить действие заклинания.~ [BD43455] */
  IF ~~ THEN EXTERN ~BDBF2~ 3
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 74
END

IF ~~ THEN BEGIN 9 // from:
  SAY #43464 /* ~Найди свиток и возвращайся ко мне как можно скорее.~ [BD43464] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",1)
AddJournalEntry(49451,QUEST)
~ EXIT
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",1)
AddJournalEntry(49452,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #43463 /* ~Дай посмотреть... да, это он. Мы пострадали, но благодаря этому свитку, ущерб можно минимизировать. Дай мне время, чтобы подготовиться, а потом приходи снова.~ [BD43463] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",1)
SetGlobalTimer("bd_sdd200_speak_again_delay","locals",TEN_ROUNDS)
~ EXIT
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",1)
SetGlobalTimer("bd_sdd200_speak_again_delay","locals",TEN_ROUNDS)
~ EXIT
END

IF ~  Global("BD2100GL","GLOBAL",2)
Global("BD_SDD200","GLOBAL",1)
!PartyHasItem("BDSCRL02")
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 11 // from:
  SAY #43475 /* ~Ты еще здесь? Тебе нужно заполучить свиток освободителей.~ [BD43475] */
  IF ~~ THEN REPLY #43476 /* ~Уверяю, скоро я этим займусь.~ */ GOTO 13
  IF ~~ THEN REPLY #43479 /* ~Так я и сделаю, когда сочту нужным.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #43495 /* ~Люди умирают, бесполезная балда! Если ты не собираешься отправляться туда и достать свиток, то, по крайне мере, отойди от меня. Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #43496 /* ~Ну, давай уже. Может у тебя есть время на болтовню, но у меня его нет. Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD200","GLOBAL",1)
PartyHasItem("BDSCRL02")
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 14 // from:
  SAY #43597 /* ~Свиток у тебя?~ [BD43597] */
  IF ~~ THEN REPLY #43598 /* ~Да.~ */ GOTO 15
  IF ~~ THEN REPLY #43599 /* ~Вот.~ */ GOTO 17
  IF ~~ THEN REPLY #43600 /* ~На сколько он ценен для тебя? ~ */ GOTO 18
  IF ~  IsValidForPartyDialogue("Baeloth")
~ THEN REPLY #43601 /* ~Да. Баэлот, будешь так добр, нейтрализовать эффекты камня?~ */ EXTERN ~BDBAELOJ~ 7
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN REPLY #43602 /* ~Да, а так же тот, кто знает, как использовать его. Эдвин?~ */ EXTERN ~BDEDWINJ~ 26
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #43603 /* ~Да. Динахейр, будь любезна покончить с этой темной магией раз и навсегда.~ */ EXTERN ~BDDYNAHJ~ 69
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #43604 /* ~Тогда давай его сюда, если ты не знаешь, что с ним делать.~ */
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #43605 /* ~Я думаю, что знаю.~ */ GOTO 16
  IF ~~ THEN REPLY #43606 /* ~Вот.~ */ GOTO 17
  IF ~~ THEN REPLY #43607 /* ~Не так быстро. Сначала нам нужно обговорить, сколько стоит этот свиток.~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #43608 /* ~Тогда действуй. Мы уже достаточно настрадались.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",3)
SetGlobal("BD2100GL","GLOBAL",3)
SetGlobal("bd_sdd200_player","bd2100",1)
StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutgl2",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1 15.1 18.0 19.0
  SAY #43609 /* ~Хорошо. Отойди.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",3)
SetGlobal("BD2100GL","GLOBAL",3)
SetGlobal("bd_sdd200_wynan","bd2100",1)
StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutgl1",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 14.2 15.2
  SAY #43611 /* ~Больше, чем твоя алчная душа, мерзав<PRO_MALEFEMALE>. Давай его сюда.~ */
  IF ~~ THEN REPLY #43612 /* ~Вот, держи.~ */ GOTO 17
  IF ~~ THEN REPLY #43613 /* ~Вопрос в том, сколько стоят ВАШИ жизни.~ */ GOTO 19
  IF ~~ THEN REPLY #43614 /* ~Вы ослаблены из-за воздействия зачарованного камня. У меня огромное терпение, но не беспредельное.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #43615 /* ~Ты рискнешь нашими жизнями ради наживы?~ */
  IF ~~ THEN REPLY #43616 /* ~Нет, конечно нет. Вот, держи.~ */ GOTO 17
  IF ~~ THEN REPLY #43617 /* ~Это вклад, а не нажива. Мы говорим о жизни народа.~ */ GOTO 20
  IF ~~ THEN REPLY #43618 /* ~Я пожертвую кем угодно, если это будет выгодно.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 18.2 19.1 19.2
  SAY #43622 /* ~Я не позволю, чтобы спасите<PRO_SONDAUGHTER> Врат Балдура погубил<PRO_HIMHER> Бриджфорт. Убейте <PRO_HISHER! Заберите свиток любой ценой!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",9)
ChangeSpecifics(Myself,ALLIES_NEUTRAL)
Enemy()
~ EXIT
END

IF ~  Global("BD_SDD200","GLOBAL",3)
~ THEN BEGIN 21 // from:
  SAY #43610 /* ~Сделано.~ */
  IF ~  !IsValidForPartyDialogue("Edwin")
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",4)
~ GOTO 22
  IF ~  IsValidForPartyDialogue("Edwin")
Global("bd_sdd200_edwin","bd2100",1)
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",4)
~ EXTERN ~BDEDWINJ~ 28
  IF ~  IsValidForPartyDialogue("Edwin")
!Global("bd_sdd200_edwin","bd2100",1)
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",4)
~ EXTERN ~BDEDWINJ~ 27
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #43625 /* ~Что это?..~ [BD43625] */
  IF ~~ THEN GOTO 23
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 29
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #43628 /* ~Тёмный призрак!~ [BD43628] */
  IF ~~ THEN DO ~AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
AddJournalEntry(61739,QUEST_DONE)
~ EXIT
END

IF ~  Global("BD_SDD200","GLOBAL",1)
!GlobalLT("bd_plot","global",250)
~ THEN BEGIN 24 // from:
  SAY #43632 /* ~Отличная работа, спасит<PRO_SONDAUGHTER>. Благодаря твоей отвлекающей атаке на освободителей, я смог найти копию свитка и деактивировать зачарованный камень. Теперь мы все в безопасности.~ */
  IF ~~ THEN EXIT
  IF ~  GlobalLT("BD_SDD200","GLOBAL",4)
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",4)
SetGlobal("BD2100GL","GLOBAL",3)
AddJournalEntry(43520,QUEST_DONE)
~ EXIT
  IF ~  AreaCheck("bd2000")
~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",4)
SetGlobal("BD2100GL","GLOBAL",3)
AddJournalEntry(43520,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~  GlobalGT("BD_SDD200","GLOBAL",2)
Dead("bdwraith")
~ THEN BEGIN 25 // from:
  SAY #43629 /* ~Ты сделал<PRO_HIMHER> правильный выбор, <CHARNAME>. За это я благодарен.~ [BD43629] */
  IF ~~ THEN REPLY #43630 /* ~Это было честью, сэр. Мы все в одной лодке.~ */ GOTO 26
  IF ~~ THEN REPLY #43631 /* ~Пустяки. Ну, не совсем так, по правде говоря, но близко. Иногда приходиться идти на жертвы.~ */ GOTO 26
  IF ~  False()
GlobalGT("BD_SDD205_LETTER","LOCALS",0)
~ THEN REPLY #43632 /* ~Отличная работа, спасит<PRO_SONDAUGHTER>. Благодаря твоей отвлекающей атаке на освободителей, я смог найти копию свитка и деактивировать зачарованный камень. Теперь мы все в безопасности.~ */ GOTO 27
  IF ~~ THEN REPLY #43633 /* ~Каэлар хочет, чтобы этот форт пал. Мне же хотелось увидеть, как он выстоит, только чтобы досадить ей. Мне не нужна ничья благодарность.~ */ GOTO 31
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1
  SAY #43634 /* ~Твоя правда. Я должен продолжать укреплять нашу магическую защиту. Прощай, пока наши пути снова не пересекутся.~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[2200.945])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.2
  SAY #43635 /* ~Да? Ах да, свиток. Я собирался поговорить с Джегг об этом. Тут говорится: «Убей кузнеца, если он еще не мёртв. Используй растворитель, чтобы уничтожить кузницу. -Х».~ */
  IF ~~ THEN REPLY #43636 /* ~Джегг?~ */ DO ~SetGlobal("BD_SDD308_INTRO","LOCALS",1)
~ UNSOLVED_JOURNAL #49439 /* ~Предупредить кузнеца Бриджфорта, что Освободительный поход собирается её убить.~ */ GOTO 28
  IF ~~ THEN REPLY #43637 /* ~Значит агент освободителей находится в стенах Бриджфорта. Очень тревожно. Я думаю, нам лучше оставить это между нами... мы же не хотим, чтобы этот шпион знал, что мы у него на хвосте. Я поговорю с кузнецом.~ */ DO ~SetGlobal("BD_SDD308_INTRO","LOCALS",1)
~ UNSOLVED_JOURNAL #49439 /* ~Предупредить кузнеца Бриджфорта, что Освободительный поход собирается её убить.~ */ GOTO 29
  IF ~~ THEN REPLY #43638 /* ~Интересно. Спасибо тебе за информацию, мастер Хесс.~ */ DO ~SetGlobal("BD_SDD308_INTRO","LOCALS",1)
~ UNSOLVED_JOURNAL #49439 /* ~Предупредить кузнеца Бриджфорта, что Освободительный поход собирается её убить.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #43639 /* ~Джегг Хиллкарвер. Она работала кузнецом форта после того, как её мужа убили освободители. Ты, должно быть, видел<PRO_HIMHER> её кузницу... она прямо напротив моих покоев.~ */
  IF ~~ THEN REPLY #43640 /* ~Да, видел<PRO_HIMHER>. На данный момент, нам лучше оставить это между нами... мы же не хотим, чтобы этот агент освободителей понял, что мы знаем о нём. Я пойду поговорю с Джегг.~ */ GOTO 29
  IF ~~ THEN REPLY #43641 /* ~Сообщение перехватил некто по имени Роарк... оно не достигло намеченной цели. Возможно, госпожа Хиллкарвер в безопасности... но я думаю, что лучше предупредить её об угрозе.~ */ GOTO 29
  IF ~~ THEN REPLY #43642 /* ~Освободители хотят уничтожить кузнеца, да? Интересный поворот.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 27.1 28.0 28.1 30.0 30.1 30.2
  SAY #43643 /* ~Мне неприятны такого рода махинации, так что занимайся этим сам. Прощай.~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[2200.945])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 27.2 28.2
  SAY #43644 /* ~Пожалуй, не так интересно. Сообщение было перехвачено Роарком, не так ли? Значит шпион никогда его не получал. Всё в порядке.~ */
  IF ~~ THEN REPLY #43645 /* ~Тем не менее, я думаю, что лучше поговорить с кузнецом.~ */ GOTO 29
  IF ~~ THEN REPLY #43646 /* ~Я как-то не подумал<PRO_HIMHER> об этом. Ты прав, нам нечего бояться.~ */ GOTO 29
  IF ~~ THEN REPLY #43647 /* ~Ты слишком легкомысленный. Одно сообщение было перехвачено, другое, возможно, достигло своей цели. Будь начеку. По крайне мере, мы знаем, что среди нас есть враг.~ */ GOTO 29
END

IF ~~ THEN BEGIN 31 // from: 25.3
  SAY #43649 /* ~Нет? Ну, тем не менее, ты их получил<PRO_HIMHER>. Всего хорошего.~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[2200.945])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END
