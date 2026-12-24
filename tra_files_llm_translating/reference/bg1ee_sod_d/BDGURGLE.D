// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGURGLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGURGLE~

IF ~  GlobalLT("bd_sdd700_gf","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #40505 /* ~Теперь это наше место, крестоносец! Уходи! Уходи!~ */
  IF ~~ THEN REPLY #40506 /* ~Боюсь, не могу сделать это.~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ GOTO 3
  IF ~  IsValidForPartyDialogue("corwin")
CheckStatGT(Player1,14,INT)
~ THEN REPLY #40507 /* ~Вернуться? Это не вариант. Я больше НИ ЗА ЧТО туда не вернусь!~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ EXTERN ~BDCORWIJ~ 128
  IF ~  !IsValidForPartyDialogue("corwin")
CheckStatGT(Player1,14,INT)
~ THEN REPLY #40507 /* ~Вернуться? Это не вариант. Я больше НИ ЗА ЧТО туда не вернусь!~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ GOTO 4
  IF ~~ THEN REPLY #40508 /* ~Я слишком далеко, чтобы возвращаться. Единственный путь, который у меня остался — идти вперед.~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ GOTO 3
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN REPLY #40509 /* ~Ты думаешь, можешь командовать мною? Я сдеру с тебя чешу, земноводная мерзость!~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ EXTERN ~BDBAELOJ~ 33
  IF ~  !IsValidForPartyDialogue("baeloth")
~ THEN REPLY #40509 /* ~Ты думаешь, можешь командовать мною? Я сдеру с тебя чешу, земноводная мерзость!~ */ DO ~SetGlobal("bd_sdd700_gf","GLOBAL",2)
~ EXTERN ~BDFLOSS~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40517 /* ~Убей это, Флосс! Смерть <PRO_RACE>у!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd700_gf","GLOBAL",5)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 5.2 11.1 14.2 19.1 20.3 22.3
  SAY #40519 /* ~Беги, Флосс! Беги!~ */
  IF ~~ THEN DO ~AddJournalEntry(66740,QUEST_DONE)
AddexperienceParty(5000)
ApplySpellRES("bdpspace","bdgurgle")
ApplySpellRES("bdpspace","bdfloss")
SetGlobal("bd_sdd700_gf","GLOBAL",6)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 0.3
  SAY #40520 /* ~Тебе придется! Ты не можешь оставаться тут! Возвращайся назад, тупой жаброзверь!~ */
  IF ~~ THEN REPLY #40521 /* ~Я не хочу сражаться. Что, кроме кровопролития, убедит вас позволить мне пройти?~ */ GOTO 5
  IF ~~ THEN REPLY #40522 /* ~Влиятельные личности не хотят видеть вас тут. Если вы вскоре не уйдете, то они силой ворвутся и выгонят тебя... возможно даже убьют. Вряд ли ты этого хочешь.~ */ EXTERN ~BDFLOSS~ 2
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40523 /* ~Не пытайся остановить меня, сахуагин. Я сделаю из тебя филе и съем на обед.~ */ EXTERN ~BDFLOSS~ 1
  IF ~  OR(2)
!CheckStatGT(Player1,15,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40523 /* ~Не пытайся остановить меня, сахуагин. Я сделаю из тебя филе и съем на обед.~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #40530 /* ~Почему? Что там?~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 3
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #40548 /* ~ЧТО? Нет, нет, возвращайся, возвращайся, как и все остальные. Ты вернешься или мы убьем тебя, да, именно это и сделаем.~ */
  IF ~~ THEN REPLY #40549 /* ~Пожалуйста, я не хочу сражаться. Могу ли я сделать что-нибудь, чтобы убедить вас позволить мне пройти?~ */ GOTO 7
  IF ~~ THEN REPLY #40550 /* ~Несомненно, мы могли бы найти какой-нибудь компромисс, какое-нибудь место, где не будет видно жестокой расправы.~ */ EXTERN ~BDFLOSS~ 8
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #40551 /* ~В сторону, жалкие черви. В сторону или ощутите мой гнев!~ */ GOTO 2
  IF ~  !CheckStatGT(Player1,15,STR)
~ THEN REPLY #40551 /* ~В сторону, жалкие черви. В сторону или ощутите мой гнев!~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #40553 /* ~Тихо, Флосс! Похоже <PRO_RACE> хочет торговаться. Но чего мы хотим?~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 9
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #40555 /* ~Хм-м-м... Я не знаю...~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 9
END

IF ~~ THEN BEGIN 8 // from:
  SAY #40557 /* ~Заткнись, Флосс! Не говори для н<PRO_HISHER>, что мы хотим.~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 10
END

IF ~~ THEN BEGIN 9 // from:
  SAY #40559 /* ~Я сказал — заткнись. А теперь ты, <PRO_RACE>... рассказывай нам историю.~ */
  IF ~~ THEN REPLY #40560 /* ~Ладно, ладно. Давным-давно жили двое детей, у которых был один и тот же отец.~ */ EXTERN ~BDFLOSS~ 19
  IF ~~ THEN REPLY #40561 /* ~Конечно, историю. Это я могу. Посмотрим... хорошо. Давным-давно жила яркая и способная девочка, о которой говорили, что ей была предначертана великая судьба.~ */ EXTERN ~BDFLOSS~ 12
  IF ~~ THEN REPLY #40562 /* ~Я не буду рассказывать истории, сахуагин. Но со смертью, ты станешь частью одной из них. Правда, небольшой частью, но в целом она будет эпической по своим масштабам и несравненной по своему величию.~ */ EXTERN ~BDFLOSS~ 11
END

IF ~~ THEN BEGIN 10 // from:
  SAY #40564 /* ~Оно угрожает нам, Флосс! Убей это! Убей <PRO_RACE>а!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd700_gf","GLOBAL",5)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #40569 /* ~Ты. Но она мне не очень нравится.~ */
  IF ~~ THEN REPLY #40570 /* ~Ты позволишь мне рассказать тебе легенду о Каэлар или нет?~ */ EXTERN ~BDFLOSS~ 13
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40571 /* ~Ты прав. Из меня так себе рассказч<PRO_MANWOMAN>. Однако, я здорово умею убивать. Прочь с дороги или узнаете это по себе.~ */ GOTO 2
  IF ~  OR(2)
!CheckStatGT(Player1,12,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40571 /* ~Ты прав. Из меня так себе рассказч<PRO_MANWOMAN>. Однако, я здорово умею убивать. Прочь с дороги или узнаете это по себе.~ */ EXTERN ~BDFLOSS~ 0
  IF ~~ THEN REPLY #40572 /* ~У тебя был шанс пережить это, земноводный, с моего позволения. Но сейчас ты его потерял.~ */ EXTERN ~BDFLOSS~ 11
END

IF ~~ THEN BEGIN 12 // from:
  SAY #40577 /* ~Путь? Какой путь?~ */
  IF ~~ THEN REPLY #40578 /* ~Путь зла из-за которого всё Побережье Меча окутал хаос.~ */ EXTERN ~BDFLOSS~ 14
  IF ~~ THEN REPLY #40579 /* ~Такой кривой, что между добром и злом не делается различий. И такой серый, что становится темнее, чем дальше она заходит.~ */ EXTERN ~BDFLOSS~ 14
  IF ~~ THEN REPLY #40580 /* ~Ее путь не касается вас. Подумай лучше о своем, потому что он близится к концу.~ */ EXTERN ~BDFLOSS~ 11
END

IF ~~ THEN BEGIN 13 // from:
  SAY #40581 /* ~Что за путь такой?~ */
  IF ~~ THEN REPLY #40582 /* ~Праведный и добродетельный — путь паладина. Вместо того чтобы идти по нему, она выбрала другой. И из-за этого, повсюду, куда бы она не ступила, за ней следуют война и кровопролитие.~ */ EXTERN ~BDFLOSS~ 14
  IF ~~ THEN REPLY #40583 /* ~Героический путь. Борьба со злом, освобождение угнетенных и тому подобное. Этим она должна была заниматься, а не тем, чем сейчас.~ */ EXTERN ~BDFLOSS~ 14
  IF ~~ THEN REPLY #40584 /* ~Ее путь не касается вас. Подумай лучше о своем, потому что он близится к концу.~ */ EXTERN ~BDFLOSS~ 11
END

IF ~~ THEN BEGIN 14 // from:
  SAY #40586 /* ~Расскажи нам, <PRO_RACE>! Что было дальше?~ */
  IF ~~ THEN REPLY #40587 /* ~Ей было мало сеять хаос только там, где она находилась, посему она послала других распространять его в далекие города. В одном из таких городов двое ее последователей попытались убить дитя Баала, которое привлекло ее внимание.~ */ EXTERN ~BDFLOSS~ 15
  IF ~~ THEN REPLY #40588 /* ~Она пыталась убить меня.~ */ EXTERN ~BDFLOSS~ 15
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40589 /* ~Я расскажу тебе, что будет дальше... нет, еще лучше, я ПОКАЖУ тебе кровавый исход, который ее ждет.~ */ GOTO 2
  IF ~  OR(2)
!CheckStatGT(Player1,12,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40589 /* ~Я расскажу тебе, что будет дальше... нет, еще лучше, я ПОКАЖУ тебе кровавый исход, который ее ждет.~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 15 // from:
  SAY #40594 /* ~КОГДА ты доберешься до нее?~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 16
END

IF ~~ THEN BEGIN 16 // from: 23.0
  SAY #40599 /* ~Мне не нравится это.~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 17
END

IF ~~ THEN BEGIN 17 // from:
  SAY #40601 /* ~У этой истории нет конца!~ */
  IF ~~ THEN EXTERN ~BDFLOSS~ 18
END

IF ~~ THEN BEGIN 18 // from:
  SAY #40603 /* ~Эх, ладно. Можешь пройти, <PRO_RACE>. Но тебе стоит выучить истории получше, если ты появишься тут снова.~ */
  IF ~~ THEN DO ~AddJournalEntry(61949,QUEST_DONE)
AddexperienceParty(1000)
SetGlobal("bd_sdd700_gf","GLOBAL",3)
~ EXIT
  IF ~  IsValidForPartyDialogue("glint")
~ THEN DO ~AddJournalEntry(61949,QUEST_DONE)
AddexperienceParty(1000)
SetGlobal("bd_sdd700_gf","GLOBAL",3)
~ EXTERN ~BDGLINTJ~ 89
  IF ~  !Kit(Player1,SKALD)
IsValidForPartyDialogue("voghiln")
~ THEN DO ~AddJournalEntry(61949,QUEST_DONE)
AddexperienceParty(1000)
SetGlobal("bd_sdd700_gf","GLOBAL",3)
~ EXTERN ~BDVOGHIJ~ 29
END

IF ~~ THEN BEGIN 19 // from:
  SAY #40610 /* ~Ты. Но она мне не очень нравится.~ */
  IF ~~ THEN REPLY #40611 /* ~Ты позволишь мне рассказать тебе легенду о ребенке Баала или нет?~ */ EXTERN ~BDFLOSS~ 20
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40612 /* ~Признаю, из меня так себе рассказч<PRO_MANWOMAN>. Однако, я здорово умею убивать. Прочь с дороги или узнаете это по себе.~ */ GOTO 2
  IF ~  OR(2)
!CheckStatGT(Player1,12,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40612 /* ~Признаю, из меня так себе рассказч<PRO_MANWOMAN>. Однако, я здорово умею убивать. Прочь с дороги или узнаете это по себе.~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 20 // from:
  SAY #40621 /* ~О-о-о-о, боги, это интересно. Продолжай, продолжай.~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #40622 /* ~Один из детей вырос злым, как их отец.~ */ GOTO 21
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #40623 /* ~Один из братьев вырос злым, как их отец.~ */ GOTO 21
  IF ~~ THEN REPLY #40624 /* ~Нет. Однажды я уже пережил<PRO_HIMHER> эту историю и этого более чем достаточно. У меня желания повторять ее.~ */ EXTERN ~BDFLOSS~ 22
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #40625 /* ~Время для историй закончилось, сахуагин. Позвольте мне пройти или пострадаете от последствий.~ */ GOTO 2
  IF ~  OR(2)
!CheckStatGT(Player1,14,CHR)
!CheckStatGT(Player1,14,STR)
~ THEN REPLY #40625 /* ~Время для историй закончилось, сахуагин. Позвольте мне пройти или пострадаете от последствий.~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1
  SAY #40629 /* ~Он был богом?~ */
  IF ~~ THEN REPLY #40630 /* ~Нет, не был, но стремился им стать. Для этого он замышлял, планировал и манипулировал миром из закулисья.~ */ EXTERN ~BDFLOSS~ 23
  IF ~~ THEN REPLY #40631 /* ~Он не был богом, но пытался им стать, желая занять место Владыки Убийств, которое считал своим.~ */ EXTERN ~BDFLOSS~ 23
  IF ~~ THEN REPLY #40632 /* ~Он был сыном мертвого бога и в итоге погиб, как и его отец.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.2
  SAY #40642 /* ~Заткнись, Флосс! Ты портишь историю. Продолжай, расскажи нам еще.~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #40643 /* ~Двое потомков одного родителя сразились в великой битве. Земля дрожала под их ногами, а небо рыдало от страха перед проявившейся силой. В течение многих дней они сражались, или так, во всяком случае, казалось. Наконец, один из них пал.~ */ GOTO 24
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #40644 /* ~Два брата сразились в великой битве. Земля дрожала под их ногами, а небо рыдало от страха перед проявившейся силой. В течение многих дней они сражались, или так, во всяком случае, казалось. Наконец, один из них пал.~ */ GOTO 24
  IF ~~ THEN REPLY #40645 /* ~Ну, рассказывать особо нечего. Мы сражались, я победил<PRO_HIMHER>, он умер. Конец истории.~ */ GOTO 23
  IF ~  CheckStatGT(Player1,12,STR)
~ THEN REPLY #40646 /* ~История продолжается и по сей день. В последней главе, главный персонаж ударяет двух сахуагинов, настолько глупых, что стоят у н<PRO_HISHER> на пути.~ */ GOTO 2
  IF ~  !CheckStatGT(Player1,12,STR)
~ THEN REPLY #40646 /* ~История продолжается и по сей день. В последней главе, главный персонаж ударяет двух сахуагинов, настолько глупых, что стоят у н<PRO_HISHER> на пути.~ */ EXTERN ~BDFLOSS~ 0
END

IF ~~ THEN BEGIN 23 // from: 22.2
  SAY #40647 /* ~Это всё? Это вся твоя история?~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1
  SAY #40648 /* ~Кто из них? КТО?~ */
  IF ~~ THEN REPLY #40649 /* ~В тот день умер Саревок. Его интриги и заговоры ни к чему не привели, когда он столкнулся с силой <CHARNAME>. Но и в <CHARNAME> появились изменения. По сей день, <PRO_HESHE> мечтает о крови, тьме и смерти. Крики тех, кого они с Саревоком убили до сих пор звенят в <PRO_HISHER> ушах.~ */ GOTO 25
  IF ~~ THEN REPLY #40650 /* ~Дам подсказку: это не я.~ */ GOTO 27
  IF ~~ THEN REPLY #40651 /* ~Тот, которого сегодня здесь нет, чтобы убить вас.~ */ EXTERN ~BDFLOSS~ 26
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #40653 /* ~Ой. Это должно быть ужасно для н<PRO_HIMHER>.~ */
  IF ~~ THEN REPLY #40654 /* ~Так и есть. И это история обо мне и моем сводном брате Саревоке.~ */ GOTO 28
  IF ~~ THEN REPLY #40655 /* ~Ну... Рано или поздно ко всему привыкаешь. Хорошо это или плохо, я не могу сказать.~ */ GOTO 28
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #40656 /* ~Так и есть. Но не так ужасно, как если <PRO_HESHE> попадется у вас на пути. Знайте, что перед вами <CHARNAME>!~ */ GOTO 26
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #40656 /* ~Так и есть. Но не так ужасно, как если <PRO_HESHE> попадется у вас на пути. Знайте, что перед вами <CHARNAME>!~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.2 27.1
  SAY #40657 /* ~А-А-А-А! Это <PRO_HIMHER>, Флосс! Это <PRO_HIMHER>! Беги! БЕГИ!~ */
  IF ~~ THEN DO ~AddJournalEntry(66740,QUEST_DONE)
AddexperienceParty(7500)
ApplySpellRES("bdpspace","bdgurgle")
ApplySpellRES("bdpspace","bdfloss")
SetGlobal("bd_sdd700_gf","GLOBAL",6)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.1 25.3
  SAY #40658 /* ~Ты потомок бога? Эта история была о тебе?~ */
  IF ~  CheckStatGT(Player1,9,CHR)
~ THEN REPLY #40659 /* ~Именно.~ */ GOTO 28
  IF ~  !CheckStatGT(Player1,9,CHR)
~ THEN REPLY #40659 /* ~Именно.~ */ GOTO 26
  IF ~~ THEN REPLY #62249 /* ~Рассказ, как и жизнь, неизвестно чем закончится.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 25.0 25.1 27.0 27.2
  SAY #40661 /* ~Это была хорошая история. Расскажи нам еще одну, <PRO_RACE>.~ */
  IF ~~ THEN REPLY #40662 /* ~Вы сказали, что пропустите меня, если я расскажу вам историю. Я рассказал<PRO_HIMHER> историю. Пропустите меня, пожалуйста.~ */ EXTERN ~BDFLOSS~ 27
  IF ~~ THEN REPLY #62250 /* ~Одна история, чтобы пройти, таков был уговор. Может быть, я расскажу тебе ещё рассказ, когда вернусь обратно.~ */ EXTERN ~BDFLOSS~ 27
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40663 /* ~Я расскажу вам историю о двух жестоко зарезанных сахуагинах в пещере, в которой мы стоим, если вы не позволите мне пройти.~ */ EXTERN ~BDFLOSS~ 0
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40663 /* ~Я расскажу вам историю о двух жестоко зарезанных сахуагинах в пещере, в которой мы стоим, если вы не позволите мне пройти.~ */ EXTERN ~BDFLOSS~ 27
END

IF ~  True()
~ THEN BEGIN 29 // from:
  SAY #40670 /* ~Почему ты до сих пор здесь?~ */
  IF ~~ THEN REPLY #40671 /* ~Я просто хочу осмотреться.~ */ GOTO 30
  IF ~~ THEN REPLY #40672 /* ~Я тоже себя об этом спрашиваю.~ */ GOTO 32
  IF ~~ THEN REPLY #40673 /* ~Понизь свой тон, земноводный.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #40674 /* ~Смотри. Теперь сюда, и сюда, и сюда, сюда, сюда, и... сюда. Вот, ты всё осмотрел<PRO_HIMHER>. А теперь уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.2
  SAY #40675 /* ~Уходи. Уходи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.1
  SAY #40676 /* ~Ну, спроси это в другом месте. Это наша пещера. Уходи.~ */
  IF ~~ THEN EXIT
END
