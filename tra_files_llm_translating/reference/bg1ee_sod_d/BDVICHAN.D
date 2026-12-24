// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVICHAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVICHAN~

IF ~  Allegiance(Myself,REALLYCHARMED)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 0 // from: 1.1 2.1 3.1
  SAY #69669 /* ~Как я могу вам помочь?~ */
  IF ~  HasItem("BDSCRL02","Vichand_stash")
Global("bdscrol02","locals",0)
Global("BD_SDD200","GLOBAL",1)
Global("bd_sdd200_journal_scroll","GLOBAL",0)
~ THEN REPLY #69674 /* ~Я хочу тот свиток заклинаний, что ты использовал для зачарования камня, который попал в Бриджфорт. Отдай его мне.~ */ DO ~ActionOverride("Vichand_stash",DestroyItem("BDSCRL02"))
GiveItemCreate("BDSCRL02",LastTalkedToBy,0,0,0)
SetGlobal("bdscrol02","locals",1)
~ GOTO 1
  IF ~  HasItem("BDFEATH","Vichand_stash")
Global("bdfeath","locals",0)
Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
~ THEN REPLY #69675 /* ~Не знаешь ли ты, где я могу найти перо планетара?~ */ DO ~ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath",LastTalkedToBy,0,0,0)
SetGlobal("bdfeath","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #69676 /* ~Ты можешь рассказать мне, что делает здесь Освободительный поход? Каковы планы командования?~ */ GOTO 3
  IF ~~ THEN REPLY #69677 /* ~Ничего нового.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69670 /* ~Конечно. Вот, пожалуйста.~ */
  IF ~~ THEN REPLY #69678 /* ~Я собираюсь отправиться сейчас же.~ */ GOTO 4
  IF ~~ THEN REPLY #69679 /* ~У меня есть ещё один вопрос к тебе.~ */ GOTO 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #69671 /* ~У меня уже есть. Теперь это Ваше.~ */
  IF ~~ THEN REPLY #69680 /* ~Спасибо. Я должен следовать своему пути.~ */ GOTO 4
  IF ~~ THEN REPLY #69681 /* ~У меня есть еще один вопрос для тебя.~ */ GOTO 0
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #69672 /* ~Освободительный поход хочет получить припасы Бриджфорта. Еда и оружие, которое они накопили, позволят нам мобилизовать дополнительные войска в Замке Драконьего Копья. Как только мы получим припасы, мы взорвем мост, чтобы никто не смог последовать за нами на север.~ */
  IF ~~ THEN REPLY #69682 /* ~Я вижу. Я хочу покинуть тебя сейчас же.~ */ GOTO 4
  IF ~~ THEN REPLY #69683 /* ~У меня есть к тебе ещё один вопрос.~ */ GOTO 0
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.0 2.0 3.0
  SAY #69673 /* ~Прощай, друг.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",240)
GlobalLT("bd_enlightment","locals",3)
Global("bd_vichand_talk","bd2000",0)
~ THEN BEGIN 5 // from:
  SAY #43507 /* ~Что это?..~ [BD43507] */
  IF ~~ THEN DO ~SetGlobal("bd_vichand_talk","bd2000",1)
~ GOTO 7
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~SetGlobal("bd_vichand_talk","bd2000",1)
~ EXTERN ~BDEDWINJ~ 16
END

IF ~~ THEN BEGIN 6 // from:
  SAY #43509 /* ~Одессейрон. Я не видел тебя с тех пор, как ты уговаривал присоединиться к крестовому походу в Драконьем Копье. Приятно, что у тебя хватило ума остаться с нами.~ [BD43509] */
  IF ~~ THEN REPLY #43511 /* ~О да. Мы все верные освободители. У меня к тебе несколько вопросов.~ */ EXTERN ~BDEDWINJ~ 17
  IF ~~ THEN REPLY #43512 /* ~Прежде чем вы с Эдвином предадитесь воспоминаниям, может, ты сможешь ответить на мой вопрос.~ */ EXTERN ~BDEDWINJ~ 17
  IF ~~ THEN REPLY #43513 /* ~Освободители? О нет. Мы здесь, чтобы покончить с тобой и крестовым походом.~ */ EXTERN ~BDEDWINJ~ 18
  IF ~~ THEN REPLY #43514 /* ~А теперь мы должны идти. Извините.~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 5.0 24.0
  SAY #43521 /* ~Почему ты мешаешь мне медитировать?~ */
  IF ~~ THEN REPLY #43522 /* ~Кто ты?~ */ GOTO 16
  IF ~~ THEN REPLY #43523 /* ~У тебя есть волшебные предметы на продажу?~ */ GOTO 24
  IF ~  HasItem("BDFEATH","Vichand_stash")
Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
~ THEN REPLY #43524 /* ~Я ищу перо из крыла планетара. Полагаю, у тебя его нет?~ */ GOTO 17
  IF ~  !IsValidForPartyDialogue("Glint")
HasItem("BDSCRL02","Vichand_stash")
Global("BD_SDD200","GLOBAL",1)
Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #43525 /* ~Ты тот маг, который спроектировал зачарованный камень, заражающий жителей Бриджфорта?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("Glint")
HasItem("BDSCRL02","Vichand_stash")
Global("BD_SDD200","GLOBAL",1)
Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #43525 /* ~Ты тот маг, который спроектировал зачарованный камень, заражающий жителей Бриджфорта?~ */ EXTERN ~BDGLINTJ~ 204
  IF ~~ THEN REPLY #43519 /* ~Мои глубочайшие извинения, милорд.~ */ GOTO 14
END

IF ~~ THEN BEGIN 8 // from: 7.3 16.2 22.1 38.3
  SAY #43527 /* ~Ты знаешь об этом, правда? Да, это мое восхитительное детище. Весьма эффективное. Форт падет в считанные дни, если не в часы. Каэлар должна остаться довольна моими усилиями.~ [BD43527] */
  IF ~~ THEN REPLY #43528 /* ~Мне нужно узнать, как остановить эффект камня.~ */ GOTO 11
  IF ~~ THEN REPLY #43529 /* ~Вот почему мне не по нраву твои усилия. Как мне остановить камень, волшебник?~ */ GOTO 11
  IF ~  OR(2)
CheckStatGT(LastTalkedToBy,16,CHR)
CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #43530 /* ~Каэлар сейчас здесь нет. Было бы разумно сосредоточиться на том, чтобы угодить мне. Расскажи мне, как покончить с эффектами зачарованного камня, маг... или я покончу с тобой вместо них.~ */ GOTO 12
  IF ~  CheckStatLT(LastTalkedToBy,17,CHR)
CheckStatLT(LastTalkedToBy,15,STR)
~ THEN REPLY #43530 /* ~Каэлар сейчас здесь нет. Было бы разумно сосредоточиться на том, чтобы угодить мне. Расскажи мне, как покончить с эффектами зачарованного камня, маг... или я покончу с тобой вместо них.~ */ GOTO 13
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
CheckStatGT(LastTalkedToBy,7,CHR)
~ THEN REPLY #43526 /* ~Очевидно, ты маг с большим мастерством и силой. Мне хотелось бы узнать о твоей работе. Могу ли я изучить свиток, который ты использовал? Возможно, я придумаю дополнительное заклинание, которое поразит защитников форта.~ */ GOTO 10
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
!CheckStatGT(LastTalkedToBy,7,CHR)
~ THEN REPLY #43526 /* ~Очевидно, ты маг с большим мастерством и силой. Мне хотелось бы узнать о твоей работе. Могу ли я изучить свиток, который ты использовал? Возможно, я придумаю дополнительное заклинание, которое поразит защитников форта.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #43498 /* ~Отличный план, милорд. Но мне пора уходить.~ */ EXTERN ~BDSAFANJ~ 49
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #43498 /* ~Отличный план, милорд. Но мне пора уходить.~ */ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 8.5
  SAY #43500 /* ~Я польщён твоим интересом, но боюсь, что свиток должен остаться при мне. Слишком дорого расставаться с такой вещью. Когда осада закончится, ты сможешь изучить его, а пока — до свидания.~ [BD43500] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.4
  SAY #43501 /* ~Полагаю, поделиться своей драгоценностью не принесёт вреда. Можешь взглянуть на свиток, но обязательно верни его назад. Всего хорошего тебе.~ [BD43501] */
  IF ~~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("BDSCRL02"))
GiveItemCreate("BDSCRL02",LastTalkedToBy,0,0,0)
SetGlobal("bd_sdd200_journal_scroll","GLOBAL",1)
~ UNSOLVED_JOURNAL #49448 /* ~Ползучая тьма

Мне стоит принести этот свиток к Уинану Гессу в Бриджфорт, и побыстрее.

Я встретил Красного Волшебника Тэя в лагере Освободительного похода. У него был свиток, необходимый для того, чтобы остановить убийственное действие зачарованного камня в Бриджфорте. Теперь свиток у меня.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0 8.1 38.4
  SAY #43531 /* ~Ты хочешь их остановить?.. Ты, собственно, кто?~ */
  IF ~  OR(2)
CheckStatGT(LastTalkedToBy,16,CHR)
CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #43532 /* ~Я — <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура. А теперь рассказывай, как остановить заклинание или клянусь богами, я не буду отвечать за то, что с тобой произойдет.~ */ GOTO 12
  IF ~  CheckStatLT(LastTalkedToBy,17,CHR)
CheckStatLT(LastTalkedToBy,15,STR)
~ THEN REPLY #43532 /* ~Я — <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура. А теперь рассказывай, как остановить заклинание или клянусь богами, я не буду отвечать за то, что с тобой произойдет.~ */ GOTO 13
  IF ~~ THEN REPLY #43533 /* ~Я на стороне Бриджфорта. Это всё, что ты должен знать.~ */ GOTO 13
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #43534 /* ~Кому тебе не захочется перейти дорогу, вот кто я. А теперь рассказывай мне всё, что я хочу знать.~ */ GOTO 12
  IF ~  CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43534 /* ~Кому тебе не захочется перейти дорогу, вот кто я. А теперь рассказывай мне всё, что я хочу знать.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 8.2 11.0 11.3 22.2 38.5
  SAY #43535 /* ~Не трогай меня, пожалуйста! Я дам тебе то, что ты хочешь.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 13 // from: 8.3 11.1 11.2 11.4 22.3
  SAY #43536 /* ~Тебе не следовало приходить сюда. Сейчас ты умрёшь!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.3 7.5 8.7 16.4
  SAY #43537 /* ~Мне не нужны твои извинения. Просто заткнись и уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 17.3
  SAY #43539 /* ~Ты смеешь угрожать мне, Вичанду, первому сыну Оранниаса, визиру монархов и повелителю истинной стихии? Тогда умри, умри невежей!~ [BD43539] */
  IF ~  !IsValidForPartyDialogue("Edwin")
~ THEN DO ~Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 18
END

IF ~~ THEN BEGIN 16 // from: 7.0 38.0
  SAY #43549 /* ~Ты имеешь честь разговаривать с Вичандом, Красным Волшебником Тэя, верным слугой Сияющей Леди, Каэлар Аргент.~ */
  IF ~~ THEN REPLY #69505 /* ~Ты волшебник? У тебя есть волшебные предметы на продажу?~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 24
  IF ~  IsValidForPartyDialogue("glint")
HasItem("BDSCRL02","Vichand_stash")
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #69506 /* ~Красный волшебник на службе у Освободительного похода? Ты тот, кто создал зачарованный камень, заражающий Бриджфорт?~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ EXTERN ~BDGLINTJ~ 204
  IF ~  !IsValidForPartyDialogue("glint")
HasItem("BDSCRL02","Vichand_stash")
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #69506 /* ~Красный волшебник на службе у Освободительного похода? Ты тот, кто создал зачарованный камень, заражающий Бриджфорт?~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 8
  IF ~  HasItem("BDFEATH","Vichand_stash")
Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
~ THEN REPLY #69507 /* ~Я ищу перо с крыла планетара. У тебя, случайно, нет такого?~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 17
  IF ~~ THEN REPLY #69508 /* ~Мои глубочайшие извинения за беспокойство, мой господин.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 14
  IF ~~ THEN REPLY #69509 /* ~И тебе выпала честь пасть от моей руки.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 28
END

IF ~~ THEN BEGIN 17 // from: 7.2 16.3 38.2
  SAY #43550 /* ~А если даже и так? Тебе до этого какое дело?~ */
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #43551 /* ~Золотое дело. Я хочу купить его.~ */ GOTO 19
  IF ~  !CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #43551 /* ~Золотое дело. Я хочу купить его.~ */ GOTO 21
  IF ~  CheckStatGT(LastTalkedToBy,15,STR)
~ THEN REPLY #43552 /* ~Кровавое, если не отдашь мне перо.~ */ GOTO 25
  IF ~  CheckStatLT(LastTalkedToBy,16,STR)
~ THEN REPLY #43552 /* ~Кровавое, если не отдашь мне перо.~ */ GOTO 15
  IF ~~ THEN REPLY #56333 /* ~Просто проверка теории. Я не буду больше тебя беспокоить. Удачи тебе.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.4
  SAY #56334 /* ~Каэлар учит нас, что сдержанность - высшая добродетель. Иди сейчас же, пока я не потерял терпение. Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #43553 /* ~Покажи мне золото.~ */
  IF ~  PartyGoldGT(499)
~ THEN REPLY #43554 /* ~Вот. Бери столько, сколько нужно.~ */ DO ~TakePartyGold(500)
ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath",LastTalkedToBy,0,0,0)
~ JOURNAL #49447 /* ~Зов дикого мага

Мне удалось заполучить один из ингредиентов для зелья Ниры.

Я встретил Красного Волшебника Тэя в лагере Освободительного похода. У него было перо крыла планетара, которое нужно Нире, чтобы решить свои проблемы.~ */ GOTO 22
  IF ~~ THEN REPLY #43555 /* ~Ох, как неловко... у меня его вообще нет.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #56335 /* ~Нет золота? Ты сбил меня с блистательного пути и даже не вознаградишь ничем? Нет, нет, этому не бывать. Это моя ошибка, но ты поплатишься за это!~ [BD56335] */
  IF ~  !IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 19
END

IF ~~ THEN BEGIN 21 // from: 17.1
  SAY #43556 /* ~Ты оскорбляешь мою преданность, предлагая золото? Когда-то я бы обдумал твоё предложение, но эти дни уже прошли. Отдайся свету, как я, или страдай, как и все остальные, кто выступает против нашего святого дела. А теперь прочь!~ [BD43556] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.0
  SAY #43557 /* ~А вот твое перо. А теперь, если я больше ничего не могу для тебя сделать, иди своей дорогой. Моя работа требует концентрации.~ [BD43557] */
  IF ~~ THEN REPLY #43558 /* ~У тебя есть другие предметы на продажу?~ */ GOTO 24
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
~ THEN REPLY #43559 /* ~Ты тот маг, который спроектировал зачарованный камень, заражающий жителей Бриджфорта?~ */ GOTO 8
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
Class(LastTalkedToBy,MAGE_ALL)
CheckStatGT(LastTalkedToBy,16,CHR)
~ THEN REPLY #43560 /* ~Очевидно, ты маг с большим мастерством и силой. Полагаю, это ты создал зачарованный камень, который сейчас истощает жизнь тех, кто находится в Бриджфорте? Я хочу это остановить. Сейчас же отдай мне свиток, который ты использовал для его создания.~ */ GOTO 12
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
Class(LastTalkedToBy,MAGE_ALL)
CheckStatLT(LastTalkedToBy,17,CHR)
~ THEN REPLY #43560 /* ~Очевидно, ты маг с большим мастерством и силой. Полагаю, это ты создал зачарованный камень, который сейчас истощает жизнь тех, кто находится в Бриджфорте? Я хочу это остановить. Сейчас же отдай мне свиток, который ты использовал для его создания.~ */ GOTO 13
  IF ~~ THEN REPLY #43561 /* ~Нет. Мы закончили.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.4 24.1
  SAY #43562 /* ~Тогда оставь меня. Я должен медитировать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 7.1 16.0 22.0 38.1
  SAY #43563 /* ~Я похож на торговца? Я исследователь и заклинатель, а не торговец.~ */
  IF ~~ THEN REPLY #43515 /* ~Прошу прощения. Я хочу тебя кое о чём спросить.~ */ GOTO 7
  IF ~~ THEN REPLY #43548 /* ~Ясно. В таком случае мне больше не о чем тебя спрашивать.~ */ GOTO 23
END

IF ~~ THEN BEGIN 25 // from: 17.2
  SAY #43564 /* ~Ты угрожаешь Вичанду? Красному Волшебнику Тэя, первому сыну Оранниаса, визиру монархов, последователю Сияющей Леди и повелителю истинной стихии?~ */
  IF ~~ THEN REPLY #43565 /* ~Мне совершенно не знакомы все эти чины.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 26
  IF ~  CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #56336 /* ~Да. И Вичанду, Красному Волшебнику Тэя и всё остальное, хватит мудрости, чтобы не препятствовать мне.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 29
  IF ~  CheckStatLT(LastTalkedToBy,16,CHR)
~ THEN REPLY #56336 /* ~Да. И Вичанду, Красному Волшебнику Тэя и всё остальное, хватит мудрости, чтобы не препятствовать мне.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 27
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #56337 /* ~Да. Дай мне то, что я хочу, или я убью тебя и заберу это сам. Сделать выбор, я думаю, достаточно легко.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 29
  IF ~  CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #56337 /* ~Да. Дай мне то, что я хочу, или я убью тебя и заберу это сам. Сделать выбор, я думаю, достаточно легко.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #56338 /* ~Ты скоро будешь, так как заплатишь за свое неуважение. Умри!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.2
  SAY #56339 /* ~Я научу тебя мудрости, ты, глупый придурок!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 16.5 25.4
  SAY #56340 /* ~Каэлар учит нас, что милосердие является добродетелью. Увы, я не так добродетелен, как моя хозяйка, как ты скоро узнаешь.~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 25.1 25.3
  SAY #43566 /* ~Считай, тебе повезло, что сейчас у меня есть дела поважнее, чем давить насекомых.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0 32.1
  SAY #43567 /* ~Вот перо. А теперь уходи, пока я не передумал и не размазал тебя пяткой, как букашку.~ */
  IF ~~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("bdfeath"))
GiveItemCreate("bdfeath",LastTalkedToBy,0,0,0)
~ JOURNAL #49447 /* ~Зов дикого мага

Мне удалось заполучить один из ингредиентов для зелья Ниры.

Я встретил Красного Волшебника Тэя в лагере Освободительного похода. У него было перо крыла планетара, которое нужно Нире, чтобы решить свои проблемы.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 12.0
  SAY #43568 /* ~Вот свиток, который я использовал для создания зачарованного камня. Любой заклинатель даже с минимальным опытом сможет с помощью него нейтрализовать пагубное энергетическое поле.~ [BD43568] */
  IF ~~ THEN DO ~ActionOverride("Vichand_stash",DestroyItem("BDSCRL02"))
GiveItemCreate("BDSCRL02",LastTalkedToBy,0,0,0)
SetGlobal("bd_sdd200_journal_scroll","GLOBAL",1)
~ UNSOLVED_JOURNAL #49448 /* ~Ползучая тьма

Мне стоит принести этот свиток к Уинану Гессу в Бриджфорт, и побыстрее.

Я встретил Красного Волшебника Тэя в лагере Освободительного похода. У него был свиток, необходимый для того, чтобы остановить убийственное действие зачарованного камня в Бриджфорте. Теперь свиток у меня.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #43569 /* ~Я дал тебе то, что ты хотел<PRO_HIMHER>. А теперь, пожалуйста, просто уходи.~ */
  IF ~~ THEN REPLY #43570 /* ~Ты поступил честно. Я отплачу тебе той же монетой. Прощай.~ */ GOTO 37
  IF ~  HasItem("BDFEATH","Vichand_stash")
Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
~ THEN REPLY #43571 /* ~Я ищу перо из крыла планетара. У тебя его случайно не найдётся?~ */ GOTO 30
  IF ~~ THEN REPLY #43572 /* ~Я надеюсь, ты не склонен к суицид и не попытаешься предупредить освободителей о моём присутствии, как только я распрощаюсь с тобой. У меня отличная память и мстительный характер.~ */ GOTO 35
  IF ~  OR(12)
HaveSpellParty(CLERIC_CHARM_PERSON)
HaveSpellParty(WIZARD_CHARM_PERSON)
HaveSpellParty(WIZARD_DIRE_CHARM)
HaveSpellParty(WIZARD_SLEEP)
HaveSpellParty(WIZARD_POWER_WORD_SLEEP)
HaveSpellParty(WIZARD_HOLD_PERSON)
HaveSpellParty(CLERIC_HOLD_PERSON)
HaveSpellParty(WIZARD_HOLD_MONSTER)
HaveSpellParty(WIZARD_DOMINATION)
HaveSpellParty(CLERIC_MENTAL_DOMINATION)
HaveSpellParty(SAFANA_CHARM)
PartyHasItem("wand08")
~ THEN REPLY #43573 /* ~Сразу после того, как прочитаю маленькое заклинание сна.~ */ GOTO 34
  IF ~~ THEN REPLY #43574 /* ~И позволить тебе оповестить весь лагерь о моём присутствии? По-твоему я настолько глуп<PRO_HIMHER>?~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.4
  SAY #43575 /* ~Обманщ<PRO_MANWOMAN>! Я отдал тебе то, что ты просил<PRO_HIMHER>, и это моя награда? Познай гнев Вичанда, первого сына Округа Ориндж!~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN DO ~ChangeSpecifics(Myself,HOSTILES3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.3
  SAY #43576 /* ~Лучше уснуть, чем умереть. Читай своё заклинание.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneEx("BDCUTSLP",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 32.2
  SAY #43577 /* ~Просто оставь меня в покое, и я с радостью сделаю то же самое. Теперь уходи.~ */
  IF ~~ THEN EXIT
  IF ~  !CheckStatGT(LastTalkedToBy,13,CHR)
!CheckStatGT(LastTalkedToBy,13,STR)
~ THEN DO ~SetGlobal("BD_YELL","LOCALS",1)
~ EXIT
END

IF ~  Global("BD_YELL","LOCALS",1)
~ THEN BEGIN 36 // from:
  SAY #43578 /* ~Нарушите<PRO_SONDAUGHTER>! В лагере нарушите<PRO_SONDAUGHTER>! К оружию, освободители, на нас напали!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 32.0
  SAY #43579 /* ~Прости меня, но я не пожелаю тебе здравия. На самом деле, я бы с большим удовольствием увидел что тебе плохо.~ */
  IF ~~ THEN DO ~SetGlobal("BD_YELL","LOCALS",1)
~ EXIT
END

IF ~  GlobalLT("bd_plot","global",240)
GlobalLT("bd_enlightment","locals",3)
Global("bd_vichand_talk","bd2000",1)
~ THEN BEGIN 38 // from:
  SAY #56341 /* ~Снова ты? Что ты хочешь теперь? Говори быстро. У меня нет времени на таких, как ты.~ */
  IF ~  Global("bd_pc_knows_vichand","global",0)
~ THEN REPLY #56342 /* ~Назови своё имя, волшебник.~ */ DO ~SetGlobal("bd_pc_knows_vichand","global",1)
~ GOTO 16
  IF ~~ THEN REPLY #56343 /* ~Я интересуюсь, есть ли у тебя какие-нибудь магические предметы на продажу.~ */ GOTO 24
  IF ~  HasItem("BDFEATH","Vichand_stash")
Global("bd_neera_plot","global",5)
Global("bd_neera_has_feather","global",0)
~ THEN REPLY #56344 /* ~Я ищу перо из крыла планетара. Нет ли у тебя такого предмета, или, может быть, ты знаешь, где мне его найти?~ */ GOTO 17
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
Global("bd_pc_knows_vichand","global",1)
~ THEN REPLY #56345 /* ~Ты маг, который создал волшебный камень, заразивший Бриджфорт?~ */ GOTO 8
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
Global("bd_pc_knows_vichand","global",1)
CheckStatLT(LastTalkedToBy,17,CHR)
~ THEN REPLY #56346 /* ~Ты явно волшебник большого мастерства и силы. Я думаю, ты приложил руку к созданию волшебного камня, заразившего тех, кто находится в Бриджфорте. Я хочу, чтобы это прекратилось. Дайте мне свиток, который ты использовал для создания поля негативной энергии.~ */ GOTO 11
  IF ~  Global("BD_SDD200","GLOBAL",1)
HasItem("BDSCRL02","Vichand_stash")
Global("bd_pc_knows_vichand","global",1)
CheckStatGT(LastTalkedToBy,16,CHR)
~ THEN REPLY #56346 /* ~Ты явно волшебник большого мастерства и силы. Я думаю, ты приложил руку к созданию волшебного камня, заразившего тех, кто находится в Бриджфорте. Я хочу, чтобы это прекратилось. Дайте мне свиток, который ты использовал для создания поля негативной энергии.~ */ GOTO 12
END

IF ~~ THEN BEGIN 39 // from:
  SAY #37204 /* ~Болтливая шавка! Я выколю тебе глаза!~ [BD37204] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 65
END

IF ~  True()
~ THEN BEGIN 40 // from:
  SAY #43517 /* ~Ты мешаешь мне медитировать. Прочь.~ */
  IF ~~ THEN EXIT
END
