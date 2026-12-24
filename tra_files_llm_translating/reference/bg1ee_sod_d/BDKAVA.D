// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAVA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAVA~

IF ~  Global("BD_SDD225_FIGHT","BD7100",0)
GlobalLT("BD_SDD225","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #50567 /* ~Я ненавижу сидеть и ждать.~ */
  IF ~~ THEN REPLY #50568 /* ~Как скажешь.~ */ GOTO 1
  IF ~  PartyHasItem("BDPOTN07")
!Race(Player1,ELF)
Global("BD_SDD225","GLOBAL",2)
~ THEN REPLY #50569 /* ~Кто тут заказывал кружку украденного эля?~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 11
  IF ~  PartyHasItem("BDPOTN07")
Race(Player1,ELF)
Global("BD_SDD225","GLOBAL",2)
~ THEN REPLY #50569 /* ~Кто тут заказывал кружку украденного эля?~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 12
  IF ~  !Race(Player1,ELF)
Global("BD_SDD225_KAVA","GLOBAL",0)
Global("BD_SDD225","GLOBAL",1)
~ THEN REPLY #50570 /* ~Скажи мне, друг... что привело сюда твою группу?~ */ GOTO 4
  IF ~  Race(Player1,ELF)
Global("BD_SDD225_KAVA","GLOBAL",0)
Global("BD_SDD225","GLOBAL",1)
~ THEN REPLY #50570 /* ~Скажи мне, друг... что привело сюда твою группу?~ */ GOTO 3
  IF ~~ THEN REPLY #50571 /* ~Ты, и правда, получила уродливую часть от своих родителей.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50572 /* ~Так и есть.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.5
  SAY #50573 /* ~Угу. Не знаю, к чему ты... и меня это даже не волнует. Если у тебя есть претензии, поговори с Рендом. Он главный.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.4
  SAY #50574 /* ~У меня есть дела и поважнее, чем болтать с каким-то мечущимся эльфом. Изыди.~ */
  IF ~~ THEN REPLY #50575 /* ~Некоторые из офицеров заинтересовались твоей группой.~ */ GOTO 5
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #50577 /* ~Эй, торопыга, могу дать тебе хорошенько размяться.~ */ GOTO 7
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #50577 /* ~Эй, торопыга, могу дать тебе хорошенько размяться.~ */ EXTERN ~BDGLINTJ~ 7
  IF ~~ THEN REPLY #50576 /* ~Я предпочитаю знать о тех, с кем работаю.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #50578 /* ~А тебе какое дело? ~ */
  IF ~~ THEN REPLY #50579 /* ~Некоторые из других офицеров заинтересовались твоей группой.~ */ GOTO 5
  IF ~~ THEN REPLY #50580 /* ~Я предпочитаю знать о тех, с кем работаю.~ */ GOTO 6
  IF ~~ THEN REPLY #50581 /* ~Просто так.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #50582 /* ~Заинтересовались? Забавный способ называть испуг.~ */
  IF ~~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 74
END

IF ~~ THEN BEGIN 6 // from: 3.3 4.1
  SAY #50584 /* ~И мы, полуорки, не имеем никакого отношения к этому, так? Да-да, рассказывай...~ */
  IF ~~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 74
END

IF ~~ THEN BEGIN 7 // from: 3.1 4.2 5.0 6.0
  SAY #50585 /* ~Я здесь, чтобы сражаться с освободителями, как и все остальные. Ты хочешь узнать обо мне больше? Досадно. Теперь убирайся, у меня есть дела.~ */
  IF ~~ THEN REPLY #50586 /* ~Я действительно хочу узнать больше о тебе. Должен быть какой-то способ, чтобы я смог убедить тебя доверять мне.~ */ GOTO 9
  IF ~~ THEN REPLY #50587 /* ~Расскажи мне, зачем ты здесь на самом деле, сейчас же, или тебе станет больно.~ */ GOTO 8
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #50588 /* ~Ладно тебе. Мы оба полуорки. Что тут происходит на самом деле?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #50589 /* ~Дорн - полуорк и друг мне. Он доверяет мне достаточно хорошо. Разве ты не можешь сделать то же самое?~ */ EXTERN ~BDDORNJ~ 13
  IF ~~ THEN REPLY #50590 /* ~Тогда мне пора.~ */ GOTO 23
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #50591 /* ~Ты хочешь сражаться? Поговори с Рендом. Ты хочешь поговорить? Принеси мне выпить. Здесь нет никакой выпивки - по крайне мере, никто не хочет её нам продавать. Но держу пари, что у освободителей есть немного.~ */
  IF ~  PartyHasItem("BDPOTN07")
!Race(Player1,ELF)
~ THEN REPLY #57006 /* ~У меня есть с собой немного эля. Правда он не совсем прохладный... даже немного тёпленький... но всё же это эль.~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 11
  IF ~  PartyHasItem("BDPOTN07")
Race(Player1,ELF)
~ THEN REPLY #57006 /* ~У меня есть с собой немного эля. Правда он не совсем прохладный... даже немного тёпленький... но всё же это эль.~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 12
  IF ~~ THEN REPLY #50592 /* ~Я вернусь с элем.~ */ GOTO 22
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #50593 /* ~Мы оба полуорки. Рассказывай мне. Что тут на самом деле происходит?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #50589 /* ~Дорн - полуорк и друг мне. Он доверяет мне достаточно хорошо. Разве ты не можешь сделать то же самое?~ */ EXTERN ~BDDORNJ~ 13
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #50595 /* ~Принеси мне кружку холодного эля и посмотрим. Здесь нет никакой выпивки - по крайне мере, никто не хочет её нам продавать. Но держу пари, что у освободителей есть немного.~ */
  IF ~  PartyHasItem("BDPOTN07")
!Race(Player1,ELF)
~ THEN REPLY #57006 /* ~У меня есть с собой немного эля. Правда он не совсем прохладный... даже немного тёпленький... но всё же это эль.~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 11
  IF ~  PartyHasItem("BDPOTN07")
Race(Player1,ELF)
~ THEN REPLY #57006 /* ~У меня есть с собой немного эля. Правда он не совсем прохладный... даже немного тёпленький... но всё же это эль.~ */ DO ~TakePartyItem("BDPOTN07")
~ GOTO 12
  IF ~~ THEN REPLY #50592 /* ~Я вернусь с элем.~ */ GOTO 22
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #50593 /* ~Мы оба полуорки. Рассказывай мне. Что тут на самом деле происходит?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #50589 /* ~Дорн - полуорк и друг мне. Он доверяет мне достаточно хорошо. Разве ты не можешь сделать то же самое?~ */ EXTERN ~BDDORNJ~ 13
END

IF ~~ THEN BEGIN 10 // from: 7.2 8.3 9.3
  SAY #50597 /* ~Думаю, что с другим полуорком могу поделиться.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 11 // from: 0.1 8.0 9.0
  SAY #50598 /* ~Ха! Не думала, что ты правда найдёшь его. Хорошо, а теперь слушай историю.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 0.2 8.1 9.1
  SAY #50599 /* ~Не думала, что у эльфа хватит смелости совершить такое. Спасибо за выпивку, но ты всё ещё эльф и я тебе не доверяю.~ */
  IF ~~ THEN REPLY #50600 /* ~Ты отказываешься от своих слов? Похоже, то, что говорят другие - всё-таки правда.~ */ GOTO 13
  IF ~~ THEN REPLY #50601 /* ~Если не заговоришь, я сделаю тебе больно.~ */ GOTO 13
  IF ~~ THEN REPLY #50602 /* ~На мгновение мне показалось, что ты на самом деле выполнишь обещание, которое дала. Мне стоило догадаться.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #50603 /* ~Не наложи себе в панталоны. Я расскажу тебе, что ты хочешь узнать... сразу после того, как ты признаешь, что ты надменный эльф. Ну же, признайся.~ */
  IF ~~ THEN REPLY #50604 /* ~*вздох* Я надменный эльф.~ */ GOTO 16
  IF ~~ THEN REPLY #50605 /* ~Это просто смешно. Я не скажу этого.~ */ GOTO 14
  IF ~~ THEN REPLY #70453 /* ~Ты перешел черту, полуорк.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #50607 /* ~Ты уверен? Просто скажи - «я надменный эльф» и я расскажу тебе всё, что ты хочешь знать...~ */
  IF ~~ THEN REPLY #50608 /* ~Если это то, что нужно - я надменный эльф.~ */ GOTO 16
  IF ~~ THEN REPLY #50609 /* ~Нет.~ */ GOTO 15
  IF ~~ THEN REPLY #50606 /* ~Ты только что перешёл черту, полуорк... твою последнюю. Время умирать.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #50610 /* ~Тогда штаны прочь, щеголь.~ */
  IF ~~ THEN DO ~AddJournalEntry(57236,QUEST)
SetGlobal("BD_SDD225_KAVA","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0
  SAY #50611 /* ~ХА-ХА-ХА! Я не могу поверить, что ты сказал это! Ха. Ты прав насчёт эльфа. И ты заработал историю, так что слушай.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 13.2 14.2
  SAY #50612 /* ~Мой кулак вот-вот пересечёт линию твоего лица. Давай поглядим, у кого лучший удар, щеголь.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD225_FIGHT","BD7100",1)
SetGlobal("BD_SDD225_HAD_FIGHT","BD7100",1)
ApplySpellRES("bdsw1h26","bdkava")
ApplySpellRES("bdsw1h26","bdfarrl")
ApplySpellRES("bdsw1h26","bdrend")
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 10.0 11.0 16.0
  SAY #50613 /* ~Фаррл и я проходили здесь несколько месяцев назад в сторону Врат Балдура. Теперь у него проблемы с азартными играми, понимаешь? Поэтому, на всякий случай, чтобы он не проиграл всё, что у нас есть, мы спрятали кое-что награбленное в Бриджфорте, когда мы остановились на ночь.~ */
  IF ~~ THEN GOTO 19
  IF ~  !Dead("bdfarrl")
~ THEN EXTERN ~BDFARRL~ 4
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #50618 /* ~Так или иначе, мы возвращались из Врат, когда мы услышали, что Бриджфорт заперт наглухо - с нашим золотом внутри! Мы наткнулись на Ренда на дороге, на его пути побить некоторых освободителей. Мы подумали, что если объединимся с ним, мы смогли бы вернуть свой куш обратно.~ */
  IF ~~ THEN REPLY #50619 /* ~Жадность вряд ли является самым достойным мотивом, но это вполне объяснимо. И в этом контексте, по крайне мере, послужит высшей цели, чтобы помешать Каэлар. Я не вижу причин, чтобы не оставить вас в лагере.~ */ GOTO 21
  IF ~~ THEN REPLY #50620 /* ~Где именно этот куш?~ */ GOTO 20
  IF ~~ THEN REPLY #50621 /* ~Корысть - это то, что я могу понять.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #50622 /* ~Ха! Хорошая попытка. Теперь ты знаешь нашу историю, поэтому ты можешь рассказать всем, что мы здесь не для того, чтобы убить их во сне. Теперь уходи, я хочу закончить свою пищу.~ */
  IF ~~ THEN DO ~AddJournalEntry(57235,QUEST)
SetGlobal("BD_SDD225","GLOBAL",5)
SetGlobal("BD_SDD225_STASH","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.2
  SAY #50623 /* ~Теперь ты знаешь нашу историю, поэтому ты можешь рассказать всем, что мы здесь не для того, чтобы убить их во сне. Теперь уходи, я хочу закончить свою пищу.~ */
  IF ~~ THEN DO ~AddJournalEntry(57235,QUEST)
SetGlobal("BD_SDD225","GLOBAL",5)
SetGlobal("BD_SDD225_STASH","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 8.2 9.2
  SAY #50624 /* ~Как знаешь. Я останусь здесь, есть своё мясо.~ */
  IF ~~ THEN DO ~AddJournalEntry(57237,QUEST)
SetGlobal("BD_SDD225","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 7.4
  SAY #50624 /* ~Как знаешь. Я останусь здесь, есть своё мясо.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("BD_SDD225_FIGHT","BD7100",0)
~ THEN BEGIN 24 // from:
  SAY #50660 /* ~Мы бы хорошо побили этих освободителей! Когда ты с ними столкнёшься, тогда ты пожалеешь, что нас нет рядом.~ */
  IF ~~ THEN DO ~AddJournalEntry(57238,QUEST)
SetGlobal("BD_SDD225","GLOBAL",3)
ChangeEnemyAlly("BDFARRL",NEUTRAL)
ChangeEnemyAlly("BDREND",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ActionOverride("BDFARRL",EscapeArea())
ActionOverride("BDREND",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  GlobalLT("BD_SDD225_STASH","GLOBAL",2)
AreaCheck("bd2000")
~ THEN BEGIN 25 // from:
  SAY #50698 /* ~Постой, я хочу поговорить с тобой. Фаррл и я забрали свою добычу из форта. Вот кое-что за то, что ты помог нам. Теперь мы двинемся дальше. Может быть, однажды наши пути снова пересекуться.~ */
  IF ~~ THEN REPLY #50699 /* ~Спасибо, Кава.~ */ DO ~SetGlobal("BD_SDD225_STASH","GLOBAL",2)
GiveGoldForce(300)
~ GOTO 26
  IF ~  Race(Player1,ELF)
~ THEN REPLY #50700 /* ~Это всё? Я ожидал большего.~ */ DO ~SetGlobal("BD_SDD225_STASH","GLOBAL",2)
GiveGoldForce(300)
~ GOTO 28
  IF ~  !Race(Player1,ELF)
~ THEN REPLY #50700 /* ~Это всё? Я ожидал большего.~ */ DO ~SetGlobal("BD_SDD225_STASH","GLOBAL",2)
GiveGoldForce(300)
~ GOTO 27
  IF ~~ THEN REPLY #50701 /* ~Вряд ли.~ */ DO ~SetGlobal("BD_SDD225_STASH","GLOBAL",2)
GiveGoldForce(300)
~ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.3
  SAY #50702 /* ~Пока!~ */
  IF ~~ THEN DO ~AddJournalEntry(57242,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.2
  SAY #50703 /* ~Бери то, что дают и радуйся тому, что хоть что-то получил. Удачи тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(57242,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.1
  SAY #50704 /* ~Что ты хочешь, чтобы я сказала, «Сюрприз!»? Бери то, что дают, щеголь, и радуйся тому, что хоть что-то получил. Удачи тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(57242,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~  !Global("BD_SDD225","GLOBAL",4)
!Race(Player1,ELF)
~ THEN BEGIN 29 // from:
  SAY #57014 /* ~Я слышал, как народ называет тебя героем. Не уверен, но по-моему с тобой будет всё нормально.~ */
  IF ~~ THEN EXIT
END

IF ~  !Global("BD_SDD225","GLOBAL",4)
Race(Player1,ELF)
~ THEN BEGIN 30 // from:
  SAY #57015 /* ~Эй, неженка. С тобой всё будет хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD225","GLOBAL",4)
~ THEN BEGIN 31 // from:
  SAY #57016 /* ~Иди отсюда, цыплёнок.~ */
  IF ~~ THEN EXIT
END
