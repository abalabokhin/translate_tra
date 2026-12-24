// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FAMIL2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FAMIL2~

IF ~  !InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #31547 /* ~Существо пристально смотрит с неприкрытой насмешкой, нагло высунув свой раздвоенный язык. А потом устремляется туда, где стоит <CHARNAME>. Очевидно, оно не хочет разговаривать с кем-то еще...~ */
  IF ~~ THEN DO ~MoveToObject(Player1)
~ EXIT
END

IF ~  InPartySlot(LastTalkedToBy,0)
CheckStat(Myself,0,POLYMORPHED)
~ THEN BEGIN 1 // from:
  SAY #31548 /* ~Ехидное существо подозрительно разглядывает тебя, опасаясь пинка или удара, а потом украдкой приближается. «Да, хозяин? Ты чего-то хочешь?»~ */
  IF ~  Alignment(Player1,MASK_LAWFUL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31549 /* ~Иди сюда. Сейчас ты полезешь в мой рюкзак.~ */ GOTO 2
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #31550 /* ~Не надо так бояться меня, идиот. *погладить приживалу*~ */ GOTO 3
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #31551 /* ~*ударить его по голове*~ */ GOTO 12
  IF ~  Global("CHAPTER","GLOBAL",7)
GlobalGT("bd_plot","GLOBAL",0)
GlobalLT("bd_plot","GLOBAL",50)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 27
  IF ~  Global("CHAPTER","GLOBAL",7)
GlobalGT("bd_plot","GLOBAL",51)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 28
  IF ~  Global("CHAPTER","GLOBAL",8)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 29
  IF ~  Global("CHAPTER","GLOBAL",9)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 30
  IF ~  Global("CHAPTER","GLOBAL",10)
GlobalGT("bd_plot","global",304)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 31
  IF ~  Global("CHAPTER","GLOBAL",11)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 32
  IF ~  Global("CHAPTER","GLOBAL",12)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 33
  IF ~  Global("CHAPTER","GLOBAL",13)
~ THEN REPLY #70522 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 34
  IF ~  Global("CHAPTER","GLOBAL",0)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 19
  IF ~  Global("CHAPTER","GLOBAL",1)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 20
  IF ~  Global("CHAPTER","GLOBAL",2)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 21
  IF ~  Global("CHAPTER","GLOBAL",3)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 22
  IF ~  Global("CHAPTER","GLOBAL",4)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 23
  IF ~  Global("CHAPTER","GLOBAL",5)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 24
  IF ~  Global("CHAPTER","GLOBAL",6)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 25
  IF ~  Global("CHAPTER","GLOBAL",7)
Global("bd_plot","GLOBAL",0)
~ THEN REPLY #32471 /* ~У тебя случайно не найдется какого-нибудь подходящего совета, а?~ */ GOTO 26
  IF ~  Alignment(Player1,MASK_LCNEUTRAL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31552 /* ~Иди сюда. Сейчас ты полезешь в мой рюкзак.~ */ GOTO 16
  IF ~  Alignment(Player1,MASK_CHAOTIC)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31553 /* ~Иди сюда. Сейчас ты полезешь в мой рюкзак.~ */ GOTO 17
  IF ~~ THEN REPLY #31554 /* ~Ты в порядке, приживала? Всё хорошо?~ */ GOTO 4
  IF ~~ THEN REPLY #31555 /* ~Не обращай внимания. Пойдем дальше.~ */ GOTO 11
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 12.0 13.0 14.0
  SAY #31556 /* ~«О, конечно. Засунь меня в свой вонючий рюкзак. А мозгов не хватило туда хоть мяты положить? Фу-у-у...» Неохотно лезет в твой рюкзак.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMIMP",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 18.0
  SAY #31557 /* ~Кажется, ему противно, когда ты гладишь его по голове. «О, теперь я что, милый маленький кролик? Дай мне передохнуть, хозяин». Он вырывается и начинает проделывать какие-то непонятные нервические движения.~ */
  IF ~  Alignment(Player1,MASK_LAWFUL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 2
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #31551 /* ~*ударить его по голове*~ */ GOTO 12
  IF ~  Alignment(Player1,MASK_LCNEUTRAL)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 16
  IF ~  Alignment(Player1,MASK_CHAOTIC)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 17
  IF ~~ THEN REPLY #31559 /* ~С тобой там всё в порядке?~ */ GOTO 4
  IF ~~ THEN REPLY #31560 /* ~Ладно, пойдем дальше.~ */ GOTO 11
END

IF ~~ THEN BEGIN 4 // from: 1.21 3.4 12.4 13.1 14.1 18.2
  SAY #31561 /* ~Он подозрительно смотрит на тебя, прищурив свои зеленовато-желтые глаза. «Хм. С каких это пор ты стал так интересоваться мной, хозяин? До сего дня самым важным был ты, ты, и только ты».~ */
  IF ~  HPPercentLT(Myself,65)
!HPPercentLT(Myself,35)
~ THEN GOTO 5
  IF ~  HPPercentLT(Myself,35)
~ THEN GOTO 6
  IF ~  !HPPercentLT(Myself,65)
RandomNum(4,1)
~ THEN GOTO 7
  IF ~  !HPPercentLT(Myself,65)
RandomNum(4,2)
~ THEN GOTO 8
  IF ~  !HPPercentLT(Myself,65)
RandomNum(4,3)
~ THEN GOTO 9
  IF ~  !HPPercentLT(Myself,65)
RandomNum(4,4)
~ THEN GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #31562 /* ~«Но если это действительно тебя волнует, мог бы и полечить меня. У меня царапины, понимаешь... ты же не хочешь, чтобы я помер, так ведь? Я слишком полезен!»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #31563 /* ~«Но раз уж ты спрашиваешь, мне не помешало бы исцеление. Истекаю кровью... ты же не собираешься послать меня обратно на планы, так ведь? Было бы досадно...»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #31564 /* ~«Так, хм, дай-ка подумать. Я типа голоден. Как насчет сэндвича со щенком? Или бифштекса? Или может, принесешь в жертву цыпленка? Ну давай же, брось мне хотя бы кость, эх!»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #31565 /* ~«Но раз уж ты спрашиваешь, думаю, тебе надо разжиться золотом. Я хочу спать в БОЛЬШОМ мешке с золотом. Я мог бы купаться в нём... да, точно, купаться в золоте... о да...»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.4
  SAY #31566 /* ~«Но хочу сказать, ты слишком много слоняешься без дела. Туда, сюда, обратно... эх! Ты не мог бы остановиться ненадолго, магазин свой открыть? Ну что за ерунда, хозяин!»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.5
  SAY #31567 /* ~«Но раз уж ты спрашиваешь, хочу пожаловаться. Где все мои магические штучки? Я хочу большой меч... и безразмерный мешок... и несколько жезлов, да, жезлов...»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.22 3.5 12.5 13.2 14.2 18.3
  SAY #31568 /* ~Он смотрит вперед и вздыхает, мрачно почесывая свой зад. «О, конечно. Только еще полвека бродить будем, что ли? Ты когда-нибудь успокоишься? Эх...»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 1.2 3.1 18.1
  SAY #31569 /* ~Крылатое существо качнулось от удара. «Э-эй! Вот те на! За что?! Я делал всё, что ты говорил мне, хозяин! Эх! Что за народ...»~ */
  IF ~  Alignment(Player1,MASK_LAWFUL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 2
  IF ~  RandomNum(3,1)
~ THEN REPLY #31570 /* ~*ударить его еще раз*~ */ GOTO 13
  IF ~  RandomNum(3,2)
~ THEN REPLY #31570 /* ~*ударить его еще раз*~ */ GOTO 14
  IF ~  RandomNum(3,3)
~ THEN REPLY #31570 /* ~*ударить его еще раз*~ */ GOTO 15
  IF ~~ THEN REPLY #31559 /* ~С тобой там всё в порядке?~ */ GOTO 4
  IF ~~ THEN REPLY #31560 /* ~Ладно, пойдем дальше.~ */ GOTO 11
  IF ~  Alignment(Player1,MASK_LCNEUTRAL)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 16
  IF ~  Alignment(Player1,MASK_CHAOTIC)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 17
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #31571 /* ~От следующего удара он падает навзничь, судорожно прикрывая голову. «А-а-а! Хорошо! Ты тут главный! ТЫ мой хозяин, а Я только маленький слуга! Я понял!»~ */
  IF ~  Alignment(Player1,MASK_LAWFUL)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 2
  IF ~~ THEN REPLY #31559 /* ~С тобой там всё в порядке?~ */ GOTO 4
  IF ~~ THEN REPLY #31560 /* ~Ладно, пойдем дальше.~ */ GOTO 11
  IF ~  Alignment(Player1,MASK_LCNEUTRAL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 16
  IF ~  Alignment(Player1,MASK_CHAOTIC)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #31572 /* ~«Оу! Проклятье, перестань! Я сделаю всй, что ты скажешь, только перестань бить меня!" Он отступает, бормоча что-то про «жестокое обращение с подчиненными» или нечто подобное.~ */
  IF ~  Alignment(Player1,MASK_LAWFUL)
!InventoryFull(Player1)
CheckStat(Myself,0,POLYMORPHED)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 2
  IF ~~ THEN REPLY #31559 /* ~С тобой там всё в порядке?~ */ GOTO 4
  IF ~~ THEN REPLY #31560 /* ~Ладно, пойдем дальше.~ */ GOTO 11
  IF ~  Alignment(Player1,MASK_LCNEUTRAL)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 16
  IF ~  Alignment(Player1,MASK_CHAOTIC)
!InventoryFull(Player1)
~ THEN REPLY #31558 /* ~Тогда иди сюда. Лезь в мой рюкзак.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 12.3
  SAY #31573 /* ~Он отскакивает в последнюю секунду. «Йа-ха! Бе-бе-бе! Даже попасть по мне не можешь! Мазила!» И смывается, пока ему в ответ не прилетело еще.~ */
  IF ~~ THEN DO ~RunAwayFromNoLeaveArea(LastTalkedToBy,30)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 1.19 3.2 12.6 13.3 14.3
  SAY #31574 /* ~Он закатывает глаза. «О, конечно. Засунь меня в свой вонючий рюкзак. А мозгов не хватило туда хоть мяты положить? Фу-у-у...» Неохотно лезет в твой рюкзак.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMDUST",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 1.20 3.3 12.7 13.4 14.4
  SAY #31574 /* ~Он закатывает глаза. «О, конечно. Засунь меня в свой вонючий рюкзак. А мозгов не хватило туда хоть мяты положить? Фу-у-у...» Неохотно лезет в твой рюкзак.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMQUAS",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 18 // from:
  SAY #27880 /* ~...~ */
  IF ~~ THEN REPLY #31550 /* ~Не надо так бояться меня, идиот. *погладить приживалу*~ */ GOTO 3
  IF ~~ THEN REPLY #31551 /* ~*ударить его по голове*~ */ GOTO 12
  IF ~~ THEN REPLY #31554 /* ~Ты в порядке, приживала? Всё хорошо?~ */ GOTO 4
  IF ~~ THEN REPLY #31555 /* ~Не обращай внимания. Пойдем дальше.~ */ GOTO 11
END

IF ~~ THEN BEGIN 19 // from: 1.11
  SAY #32463 /* ~Приживала неоднозначен насчет ухода из Кендлкипа. «Прожить сто лет на Плане Фугу было бы и то интереснее, чем здесь, но, по крайней мере, ты тут в безопасности, хозяин».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.12
  SAY #32464 /* ~«Нужен совет? Вот он: продолжай делать то, что делаешь... не умирая. Пока ты с этим справляешься, ты выживешь». Зверское существо ухмыляется, видимо, довольное «мудростью» своих слов.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.13
  SAY #32465 /* ~Твой зверский спутник рад смене обстановки. «В шахтах темно. А во тьме можно много чего добиться».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 1.14
  SAY #32466 /* ~«Лес Острых Зубов. ХА!», — бормочет твой мерзкий дружок. «Я покажу им, что такое острые зубы...»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 1.15
  SAY #32467 /* ~«Я не много чего знаю, хозяин, но кое-что я знаю точно», — говорит твой мелкий спутник. «Блуждание в лесах не сделает тебя ни богаче, ни сильнее, да и вообще ничего не даст умному заклинателю».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 1.16
  SAY #32468 /* ~«Ты точно хочешь это сделать, хозяин? Железный Трон — не те, кому стоит переходить дорогу».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 1.17
  SAY #32469 /* ~Твой мерзкий спутник не в восторге от ситуации. «Проделать весь этот путь, все эти штуки, и в итоге снова вернуться сюда? Кажется, это не совсем справедливо, верно?»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 1.18
  SAY #32470 /* ~«Ты же знаешь, я делаю всё, как ты говоришь, хозяин, но что бы я посоветовал? На твоем месте, я бы свалил в прямо противоположную сторону того пути, которым мы сейчас движемся».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 1.3
  SAY #70506 /* ~Ваш испачкавшийся знакомый проводит в крипте несколько секунд, а затем с сопением объявляет: «Эта здание Железного Трона, но как убежище сойдет, лучше мы не найдем.»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 1.4
  SAY #70507 /* ~Вы хотите, чтобы рядом с вами было как можно больше людей, когда вы боретесь с кем то вроде Каэлар Аргент. Хотя нет, впереди вас. Вы хотите, чтобы они были с переди, как щиты. Не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 1.5
  SAY #70508 /* ~Совет? Для чего Вы нуждаетесь в совете? Ведьма, что пыталась Вас убить находится на севере; север - вот, куда Вы должны отправиться. Вам не будет покоя, пока она жива.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 1.6
  SAY #70509 /* ~Ваши знакомые хихикают. «Ваш отец умер неподалёку, босс. Попытайтесь не сделать то же самое.»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 1.7
  SAY #70510 /* ~Ваш знакомый презрительно фыркает. «Зачем мы напрасно теряем время, вызнавая о лакеях Каэлар? Убей их, убей её и возвращайся к жизни во дворце.»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 1.8
  SAY #70511 /* ~Ваш знакомый в восторге. «Руби врага!» кричит он. «Кровь и души! Это всё, что нужно!»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 1.9
  SAY #70512 /* ~Авернус явно беспокоит Вашего знакомого. «Мы - ничто, и ничто не поможет нам. Мы можем полечь здесь, лучше не останавливаться» бормочет монотонным голосом, колеблясь взад и вперед. «Но мы будем в безопасности только через один день.»~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 1.10
  SAY #70513 /* ~Ваш знакомый фыркает. «Не смотри на меня, босс. Ты сам заварил эту кашу.»~ */
  IF ~~ THEN EXIT
END
