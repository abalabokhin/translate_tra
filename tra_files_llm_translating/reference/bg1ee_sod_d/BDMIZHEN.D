// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMIZHEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMIZHEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 91 even though they appear after this state */
~  AreaCheck("bd4000")
Global("bd_mizhena_is_friend","GLOBAL",1)
GlobalGT("bd_plot","global",439)
Global("bd_mizhenas_father_quest","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #71267 /* ~Приятно видеть, что ты в порядке, мой друг. Я не просила бы об этом никого другого, но... ~ */
  IF ~~ THEN REPLY #71268 /* ~В чём дело? Что тебе нужно? ~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 16.2 17.0 17.1
  SAY #71269 /* ~Помощь нужна не мне. Моему отцу, вообще-то. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #71270 /* ~Прежде чем мы прорвались во двор, я узнала, что он был в группе солдат, взятых в плен ранее. Я надеялась найти его, но пока нет никаких следов. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #71271 /* ~Я знаю, что ты вскоре отправишься в замок Драконьего Копья. Поскольку я не могу пойти сама, я прошу тебя поискать его среди пленников, которых ты увидишь. ~ */
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",0)
~ THEN REPLY #71272 /* ~Сделаю всё, что в моих силах. ~ */ GOTO 4
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",0)
~ THEN REPLY #71273 /* ~Ты ведь понимаешь, что вероятнее всего произошло, Мижена... ~ */ GOTO 5
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",0)
~ THEN REPLY #71274 /* ~Это война. Не могу обещать. ~ */ GOTO 5
  IF ~  Dead("bdurold")
~ THEN REPLY #71275 /* ~Прости, Мижена. Я уже нашёл твоего отца. Он мёртв.~ */ GOTO 8
  IF ~  GlobalGT("bd_spoke_to_mizhenas_father","GLOBAL",1)
!Dead("bdurold")
~ THEN REPLY #71276 /* ~Я уже нашёл его. Твой отец жив и свободен.~ */ GOTO 11
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",1)
!Dead("bdurold")
~ THEN REPLY #71276 /* ~Я уже нашёл его. Твой отец жив и свободен.~ */ GOTO 11
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",1)
!Dead("bdurold")
~ THEN REPLY #71277 /* ~Я уже нашёл его. Твой отец жив и передаёт, что гордится тобой и надеется вскоре увидеть.~ */ GOTO 14
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #71278 /* ~Какое облегчение. Пусть Владыка Битв благословит тебя, Герой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhenas_father_quest","GLOBAL",1)
AddJournalEntry(71320,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2
  SAY #71279 /* ~Я знаю это слишком хорошо. Я бы узнала правду так или иначе. Да благословит тебя Темпус, Герой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhenas_father_quest","GLOBAL",1)
AddJournalEntry(71320,QUEST)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 91 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalGT("bd_plot","global",439)
Global("bd_mizhenas_father_quest","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #71280 /* ~Ты нашёл какие-нибудь свидетельства судьбы моего отца? Неведение сводит меня с ума.~ */
  IF ~~ THEN REPLY #71281 /* ~Пока ничего, Мижена. ~ */ GOTO 7
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",0)
~ THEN REPLY #71282 /* ~Сохраняй веру. Я продолжу поиски. ~ */ GOTO 7
  IF ~  Dead("bdurold")
~ THEN REPLY #71283 /* ~Боюсь, он мёртв, Мижена. ~ */ GOTO 8
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",1)
!Dead("bdurold")
~ THEN REPLY #71284 /* ~Твой отец жив и на свободе. ~ */ GOTO 11
  IF ~  Global("bd_spoke_to_mizhenas_father","GLOBAL",1)
!Dead("bdurold")
~ THEN REPLY #71285 /* ~Он жив и передаёт, что он гордится тобой и надеется вскоре увидеть. ~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #71286 /* ~Тогда я продолжу молить Владыку Битв о милосердии. Спасибо тебе, мой друг.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.3 6.2
  SAY #71287 /* ~Он... мёртв. Ах. ~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #71288 /* ~Это не та преграда, которую не может преодолеть Владыка Битв. Я должна немедленно идти на поиски его тела... и надеяться, что моей веры будет достаточно. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #71289 /* ~Спасибо за всё, что ты сделал, мой друг. Да пребудет с тобой Темпус навеки.~ */
  IF ~~ THEN DO ~AddJournalEntry(71321,QUEST_DONE)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
EscapeArea()
~ EXIT
  IF ~  Global("bd_mizhenas_father_quest","GLOBAL",1)
~ THEN DO ~AddJournalEntry(71323,QUEST_DONE)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.4 3.5 6.3
  SAY #71290 /* ~Он жив? Правда жив? ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 15.0
  SAY #71291 /* ~Я брагодарю Молот Врагов. У него нет фаворитов, и я благодарю, что он не взял сегодня с меня свою цену. ~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #71292 /* ~И я благодарю также тебя, Герой. Возьми это, с благословением самого Властителя Битв. Я никогда не забуду твою доброту.~ */
  IF ~~ THEN DO ~AddJournalEntry(71322,QUEST_DONE)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
GiveItemCreate("BDBLUN09",LastTalkedToBy,0,0,0)
EscapeArea()
~ EXIT
  IF ~  Global("bd_mizhenas_father_quest","GLOBAL",1)
~ THEN DO ~AddJournalEntry(71324,QUEST_DONE)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
GiveItemCreate("BDBLUN09",LastTalkedToBy,0,0,0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 3.6 6.4
  SAY #71293 /* ~Ты... я надеюсь, ты не лжёшь мне. ~ */
  IF ~~ THEN REPLY #71294 /* ~Нет. Это были его точные слова. Он хочет порассказывать армейские истории под кружку эля. ~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #71295 /* ~Тогда я в недоумении от этих слов. Некоторые битвы... тяжелее других, Герой. Я знаю, что ты меня понимаешь.~ */
  IF ~~ THEN GOTO 12
END

IF WEIGHT #3 /* Triggers after states #: 91 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
Global("bd_mizhenas_father_quest","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #66682 /* ~Лорд Сражений улыбается нам! Вперед, к победе!~ */
  IF ~  !PartyHasItem("bdmisc68")
!Global("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
~ THEN EXIT
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71188 /* ~Кажется, я нашёл твой амулет.~ */ DO ~TakePartyItem("bdmisc68")
~ GOTO 17
  IF ~  Global("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
~ THEN REPLY #71361 /* ~Ты говорила, что тебе нужна моя помощь.~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 1
  IF ~  OR(2)
PartyHasItem("bdmisc68")
Global("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
~ THEN REPLY #71362 /* ~Прощай.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #71357 /* ~Спасибо, я уже думала, что он потерян навсегда! Тем не менее, у меня мало времени на разговоры, есть неотложные дела. Возможно, я могла бы попросить твоей помощи?~ */
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",1)
~ THEN REPLY #71268 /* ~В чём дело? Что тебе нужно? ~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
AddJournalEntry(71371,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 1
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #71268 /* ~В чём дело? Что тебе нужно? ~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
AddJournalEntry(71372,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 1
  IF ~~ THEN REPLY #71360 /* ~Я бы предпочёл просто забрать награду и уйти.~ */ DO ~SetGlobal("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
~ GOTO 19
  IF ~~ THEN REPLY #71358 /* ~Мы слишком близки к тому, чтобы остановить Каэлар раз и навсегда. Извини, но у меня просто нет на это времени.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.3
  SAY #71359 /* ~Я понимаю, я найду кого-то другого. Да пребудет с тобой Темпус.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",1)
Global("BD_MIZHENA_NEEDS_HELP","LOCALS",0)
~ THEN DO ~SetGlobal("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
AddJournalEntry(71371,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
Global("BD_MIZHENA_NEEDS_HELP","LOCALS",0)
~ THEN DO ~SetGlobal("BD_MIZHENA_NEEDS_HELP","LOCALS",1)
AddJournalEntry(71372,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #71238 /* ~Прими это как благодарность. Пусть Темпус присмотрит за тобой в битвах, которые тебя ждут.~ */
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",1)
~ THEN DO ~AddJournalEntry(71371,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN DO ~AddJournalEntry(71372,QUEST_DONE)
GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 91 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 20 // from:
  SAY #67272 /* ~Темпус! Молот врага! Услышь наш боевой клич и одари нас своей милостью!~ */
  IF ~  !PartyHasItem("bdmisc68")
~ THEN EXIT
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71188 /* ~Кажется, я нашёл твой амулет.~ */ GOTO 21
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71362 /* ~Прощай.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #71356 /* ~Поговорим позже. Сейчас идёт бой...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 91 even though they appear after this state */
~  !AreaCheck("bd4000")
Global("bd_talked_to_mizhena","GLOBAL",0)
~ THEN BEGIN 22 // from:
  SAY #48628 /* ~Я Мижена, последовательница Темпуса. Хвала Лорду Битв!~ [BD48628] */
  IF ~  GlobalLT("bd_plot","global",400)
~ THEN REPLY #71145 /* ~Что здесь делает жрица Темпуса?~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 23
  IF ~  GlobalGT("bd_plot","global",399)
~ THEN REPLY #71145 /* ~Что здесь делает жрица Темпуса?~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 24
  IF ~~ THEN REPLY #71146 /* ~Воистину хвала ему. ~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 27
  IF ~~ THEN REPLY #71147 /* ~Зачем поклоняться богу бессмысленной резни? ~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 25
  IF ~~ THEN REPLY #71148 /* ~Приятно познакомиться! ~ */ DO ~SetGlobal("bd_talked_to_mizhena","GLOBAL",1)
~ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #71149 /* ~Укрепляю дух солдат перед предстоящей битвой. Предвкушаю неизбежную славу. Ожидаю зова моего бога. ~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #71150 /* ~Исцеляю тех, кто достиг славы в своей праведной победе. Темпус доволен и предлагает помощь тем, кто сражался достойно. ~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 22.3
  SAY #71151 /* ~ Темпус не желает резни. Когда бой необходим, как это часто бывает, он просит нас сражаться достойно и без страха. ~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #71152 /* ~Когда ваш враг побежден, однако, вы даете ему пощаду. Это путь к праведности, мой друг. ~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 22.2 22.4 23.0 24.0 26.0
  SAY #71153 /* ~Похоже, ты повидал много битв, но, очевидно, ты не солдат. Что тебе нужно от меня?~ */
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",0)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 64
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",1)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 76
  IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Global("BD_ENCHANT_SHARDS","LOCALS",0)
~ THEN REPLY #51559 /* ~У меня к тебе вопрос. Если у меня были бы фрагменты из сломанного святого символа Темпуса, могла бы ты их благословить до того, как я восстановлю икону?~ */ GOTO 87
  IF ~  Global("bd_symbol_fence","global",1)
Global("bd_mizhena_gave_coroniir","locals",0)
~ THEN REPLY #51205 /* ~Как жрица, ты наверное много знаешь о разных религиях, не так ли? Например, о их священных символах?~ */ GOTO 79
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71338 /* ~Это мой амулет?~ */ GOTO 49
  IF ~  Global("bd_lord_of_battles","LOCALS",0)
~ THEN REPLY #48630 /* ~Лорд Битв?~ */ DO ~SetGlobal("bd_lord_of_battles","LOCALS",1)
~ GOTO 28
  IF ~~ THEN REPLY #71154 /* ~Какие услуги ты предлагаешь? ~ */ GOTO 63
  IF ~~ THEN REPLY #71155 /* ~Вообще-то ничего. Просто прохожу мимо.~ */ GOTO 39
END

IF ~~ THEN BEGIN 28 // from: 27.5 38.6 77.5 78.5
  SAY #71156 /* ~Что тут сказать? Будь бесстрашен. Не беги от битвы. Следуй правилам войны. Таковы Его заповеди. ~ */
  IF ~  Global("bd_tra091","LOCALS",0)
~ THEN REPLY #71157 /* ~Поэтому ты поклоняешься ему? ~ */ DO ~SetGlobal("bd_tra091","LOCALS",1)
~ GOTO 29
  IF ~  Global("bd_tra094","LOCALS",0)
~ THEN REPLY #71158 /* ~«Не беги от битвы?» То есть никогда не отступай? ~ */ DO ~SetGlobal("bd_tra094","LOCALS",1)
~ GOTO 32
  IF ~  Global("bd_tra095","LOCALS",0)
~ THEN REPLY #71159 /* ~Что за «правила войны»? ~ */ DO ~SetGlobal("bd_tra095","LOCALS",1)
~ GOTO 33
  IF ~  Global("bd_tra097","LOCALS",0)
~ THEN REPLY #71160 /* ~Так ты ничего не боишься? ~ */ DO ~SetGlobal("bd_tra097","LOCALS",1)
~ GOTO 35
  IF ~~ THEN REPLY #71161 /* ~У меня более нет вопросов. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 29 // from: 28.0 32.0 34.0 37.0
  SAY #71162 /* ~Мы все отвечаем на зов по-своему, не так ли? ~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #71163 /* ~Мой пришел ко мне в юности. Я любила азарт битвы, восторг, бегущий по моим венам, когда я сталкивалась с врагом. ~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #71164 /* ~Моя семья думала, что моя судьба - стать солдатом. Темпус показал мне обратное. Это был не первый раз, когда я обнаружила, что мой путь не таков, как считают остальные.~ */
  IF ~  Global("bd_tra094","LOCALS",0)
~ THEN REPLY #71165 /* ~«Не беги от боя?» То есть никогда не отступать? ~ */ DO ~SetGlobal("bd_tra094","LOCALS",1)
~ GOTO 32
  IF ~  Global("bd_tra095","LOCALS",0)
~ THEN REPLY #71166 /* ~Что за «правила войны»? ~ */ DO ~SetGlobal("bd_tra095","LOCALS",1)
~ GOTO 33
  IF ~  Global("bd_tra097","LOCALS",0)
~ THEN REPLY #71167 /* ~Так ты ничего не боишься? ~ */ DO ~SetGlobal("bd_tra097","LOCALS",1)
~ GOTO 35
  IF ~~ THEN REPLY #71168 /* ~У меня нет более вопросов. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 32 // from: 28.1 31.0 34.1 37.1
  SAY #71169 /* ~Нельзя вести войну безрассудно. Отступай, если должен, но не уклоняйся от битвы, когда она встает перед тобой. Побеждай, и побеждай уверенно. ~ */
  IF ~  Global("bd_tra091","LOCALS",0)
~ THEN REPLY #71170 /* ~Так почему ТЫ служишь Темпусу? ~ */ DO ~SetGlobal("bd_tra091","LOCALS",1)
~ GOTO 29
  IF ~  Global("bd_tra095","LOCALS",0)
~ THEN REPLY #71171 /* ~Что за «правила войны»? ~ */ DO ~SetGlobal("bd_tra095","LOCALS",1)
~ GOTO 33
  IF ~  Global("bd_tra097","LOCALS",0)
~ THEN REPLY #71172 /* ~Так ты ничего не боишься? ~ */ DO ~SetGlobal("bd_tra097","LOCALS",1)
~ GOTO 35
  IF ~~ THEN REPLY #71173 /* ~У меня нет более вопросов. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 33 // from: 28.2 31.1 32.1 37.2
  SAY #71174 /* ~Не прибегай к трусливым трюкам или бесчестным тактикам. Ты должен уважать доблесть всех, даже врага, чью жизнь ты должен отнять. ~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #71175 /* ~Делай так, и Темпус будет смотреть на тебя с благосклонностью, потому что ты защитишь свой очаг и сможешь держать голову высоко. ~ */
  IF ~  Global("bd_tra091","LOCALS",0)
~ THEN REPLY #71176 /* ~Так почему ТЫ служишь Темпусу? ~ */ DO ~SetGlobal("bd_tra091","LOCALS",1)
~ GOTO 29
  IF ~  Global("bd_tra094","LOCALS",0)
~ THEN REPLY #71177 /* ~«Не беги от боя?» То есть никогда не отступать? ~ */ DO ~SetGlobal("bd_tra094","LOCALS",1)
~ GOTO 32
  IF ~  Global("bd_tra097","LOCALS",0)
~ THEN REPLY #71178 /* ~Так ты ничего не боишься? ~ */ DO ~SetGlobal("bd_tra097","LOCALS",1)
~ GOTO 35
  IF ~~ THEN REPLY #71179 /* ~У меня более нет вопросов. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 28.3 31.2 32.2 34.2
  SAY #71180 /* ~Что должно страшить меня? Война? ~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #71181 /* ~Война это природная сила, буря, которую цивилизация несет самим своим существованием. Я буду смеяться над её громом и кататься на её ветру до тех пор, пока могу.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #71182 /* ~Однажды я умру, и с радостью направлюсь к моему богу, зная, что хорошо ему служила. В такой жизни нечего бояться.~ */
  IF ~  Global("bd_tra091","LOCALS",0)
~ THEN REPLY #71183 /* ~Так почему ТЫ служишь Темпусу? ~ */ DO ~SetGlobal("bd_tra091","LOCALS",1)
~ GOTO 29
  IF ~  Global("bd_tra094","LOCALS",0)
~ THEN REPLY #71184 /* ~«Не беги от боя?» То есть никогда не отступать?~ */ DO ~SetGlobal("bd_tra094","LOCALS",1)
~ GOTO 32
  IF ~  Global("bd_tra095","LOCALS",0)
~ THEN REPLY #71185 /* ~Так ты ничего не боишься? ~ */ DO ~SetGlobal("bd_tra095","LOCALS",1)
~ GOTO 33
  IF ~~ THEN REPLY #71186 /* ~У меня более нет вопросов. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 28.4 31.3 32.3 34.3 37.3
  SAY #71187 /* ~Тогда, полагаю, ты должен откланяться.~ */
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",0)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 64
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",1)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 76
  IF ~  Global("bd_challenged_tristian","global",1)
PartyHasItem("BDMISC22")
~ THEN REPLY #62484 /* ~Я принёс твой Корониир обратно. Я наигрался.~ */ GOTO 74
  IF ~  Global("bd_symbol_fence","global",1)
!PartyHasItem("BDMISC22")
HasItem("BDMISC22",Myself)
~ THEN REPLY #62485 /* ~Могу я одолжить твой набор Корониира снова?~ */ GOTO 75
  IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Global("BD_ENCHANT_SHARDS","LOCALS",0)
~ THEN REPLY #51559 /* ~У меня к тебе вопрос. Если у меня были бы фрагменты из сломанного святого символа Темпуса, могла бы ты их благословить до того, как я восстановлю икону?~ */ GOTO 87
  IF ~  Global("bd_symbol_fence","global",1)
Global("bd_mizhena_gave_coroniir","locals",0)
~ THEN REPLY #51205 /* ~Как жрица, ты наверное много знаешь о разных религиях, не так ли? Например, о их священных символах?~ */ GOTO 79
  IF ~  Global("bd_lord_of_battles","LOCALS",0)
~ THEN REPLY #48630 /* ~Лорд Битв?~ */ DO ~SetGlobal("bd_lord_of_battles","LOCALS",1)
~ GOTO 28
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71258 /* ~Думаю, я нашёл твой амулет. ~ */ GOTO 48
  IF ~  Global("bd_mizhena_acceptance","LOCALS",0)
Global("bd_mizhena_amulet_quest","GLOBAL",2)
~ THEN REPLY #71189 /* ~Когда я принес твой амулет, ты упомянула что-то о принятии. Что это значит? ~ */ GOTO 51
  IF ~~ THEN REPLY #71190 /* ~Какие услуги ты предлагаешь? ~ */ GOTO 63
  IF ~  GlobalGT("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #71191 /* ~Да. До встречи. ~ */ GOTO 73
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #71191 /* ~Да. До встречи. ~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 27.7 38.11 77.10 78.8
  SAY #71192 /* ~Погоди! Я... должна попросить тебя об услуге.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #71193 /* ~На нашем пути сюда мы столкнулись с освободителями на восточной окраине леса. Во время битвы я уронила амулет. ~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #71194 /* ~Мы были вынуждены отступить, и у меня не было возможности вернуться позже. Если во время странствий ты найдёшь на этот амулет, у буду благодарна за его возвращение. Он много для меня значит. ~ */
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71195 /* ~Амулет? Этот?~ */ GOTO 48
  IF ~  Global("bd_tra104","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71196 /* ~Почему ты не поищешь его сама?~ */ DO ~SetGlobal("bd_tra104","LOCALS",1)
~ GOTO 42
  IF ~  Global("bd_tra105","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71197 /* ~Амулет магический? ~ */ DO ~SetGlobal("bd_tra105","LOCALS",1)
~ GOTO 43
  IF ~  Global("bd_tra107","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71198 /* ~Я поищу. На что он похож?~ */ DO ~SetGlobal("bd_tra107","LOCALS",1)
~ GOTO 45
  IF ~  Global("bd_tra106","LOCALS",0)
~ THEN REPLY #71199 /* ~Сколько именно стоит? ~ */ DO ~SetGlobal("bd_tra106","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #71200 /* ~У меня есть дела поважнее. ~ */ GOTO 47
END

IF ~~ THEN BEGIN 42 // from: 41.1 43.1 44.1
  SAY #71201 /* ~Владыка сражений требует, чтобы я осталась с солдатами, чтобы исцелить и подготовить их. Я не могу тратить время на миссию, важную только для себя. ~ */
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71202 /* ~Это не твой амулет? ~ */ GOTO 48
  IF ~  Global("bd_tra105","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71203 /* ~Амулет магический? ~ */ DO ~SetGlobal("bd_tra105","LOCALS",1)
~ GOTO 43
  IF ~  Global("bd_tra107","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71204 /* ~Я поищу. На что он похож?~ */ DO ~SetGlobal("bd_tra107","LOCALS",1)
~ GOTO 45
  IF ~  Global("bd_tra106","LOCALS",0)
~ THEN REPLY #71205 /* ~Сколько стоит этот амулет? ~ */ DO ~SetGlobal("bd_tra106","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #71206 /* ~У меня есть дела поважнее.~ */ GOTO 47
END

IF ~~ THEN BEGIN 43 // from: 41.2 42.1 44.2
  SAY #71207 /* ~Магический? Нет, ничего подобного. Это памятная вещь, не имеющая ценности ценности ни для кого, кроме меня. ~ */
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71208 /* ~Это не твой амулет? ~ */ GOTO 48
  IF ~  Global("bd_tra104","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71209 /* ~Почему ты сама его не поищешь? ~ */ DO ~SetGlobal("bd_tra104","LOCALS",1)
~ GOTO 42
  IF ~  Global("bd_tra107","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71210 /* ~Я поищу. Как он выглядит? ~ */ DO ~SetGlobal("bd_tra107","LOCALS",1)
~ GOTO 45
  IF ~  Global("bd_tra106","LOCALS",0)
~ THEN REPLY #71211 /* ~Чего стоит возвращение этого амулета? ~ */ DO ~SetGlobal("bd_tra106","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #71212 /* ~У меня есть дела поважнее. ~ */ GOTO 47
END

IF ~~ THEN BEGIN 44 // from: 41.4 42.3 43.3
  SAY #71213 /* ~Он стоит любой награды, какую я могу предложить, и моей дружбы. ~ */
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71208 /* ~Это не твой амулет? ~ */ GOTO 48
  IF ~  Global("bd_tra104","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71209 /* ~Почему ты сама его не поищешь? ~ */ DO ~SetGlobal("bd_tra104","LOCALS",1)
~ GOTO 42
  IF ~  Global("bd_tra105","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71203 /* ~Амулет магический? ~ */ DO ~SetGlobal("bd_tra105","LOCALS",1)
~ GOTO 43
  IF ~  Global("bd_tra107","LOCALS",0)
!PartyHasItem("bdmisc68")
~ THEN REPLY #71210 /* ~Я поищу. Как он выглядит? ~ */ DO ~SetGlobal("bd_tra107","LOCALS",1)
~ GOTO 45
  IF ~~ THEN REPLY #71212 /* ~У меня есть дела поважнее. ~ */ GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 41.3 42.2 43.2 44.3
  SAY #71219 /* ~Он деревянный, вырезан вручную и украшен символом Темпуса. Я сомневаюсь, что ты спутаешь его с чем-то. Моя мать сделала его перед моим посвящением в жрицы. ~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #71220 /* ~Думаю, он потерян навсегда, но... посмотрим. Надежда ещё есть. ~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhena_amulet_quest","GLOBAL",1)
AddJournalEntry(71315,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 41.5 42.4 43.4 44.4
  SAY #71221 /* ~Ну что же. Нет так нет. ~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhena_amulet_quest","GLOBAL",1)
AddJournalEntry(71315,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 38.7 41.0 42.0 43.0 44.0 77.6
  SAY #71222 /* ~Это он! Ты нашёл его!~ */
  IF ~~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
~ GOTO 50
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",1)
~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
AddJournalEntry(71318,QUEST_DONE)
~ GOTO 50
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
AddJournalEntry(71316,QUEST_DONE)
~ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 27.4
  SAY #71339 /* ~Мой амулет!~ */
  IF ~~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
~ GOTO 50
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",1)
~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
AddJournalEntry(71318,QUEST_DONE)
~ GOTO 50
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN DO ~TakePartyItem("bdmisc68")
SetGlobal("bd_mizhena_amulet_quest","GLOBAL",2)
AddJournalEntry(71316,QUEST_DONE)
~ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 48.0 48.1 48.2 49.0 49.1 49.2
  SAY #71223 /* ~Я выразить не могу, как много этот амулет для меня значит. Это символ одобрения моей семьи, то, чем я буду дорожить вечно. ~ */
  IF ~~ THEN REPLY #71224 /* ~Одобрения? Твоей веры? ~ */ GOTO 51
  IF ~~ THEN REPLY #71225 /* ~Я бы оценил награду.~ */ GOTO 55
  IF ~~ THEN REPLY #71226 /* ~Я рад, что смог найти его для тебя.~ */ GOTO 55
END

IF ~~ THEN BEGIN 51 // from: 38.8 50.0 77.7
  SAY #71227 /* ~Инициалы на обороте амулета... одни - это имя, данное мне при рождении, а другие - то, которое я ношу сейчас. Моя мать вырезала оба. ~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhena_acceptance","LOCALS",1)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #71228 /* ~Смотри, этот амулет знаменует первый раз, когда мои родители назвали меня Миженой, приняв, кто я такая. Не могу поверить, что я была настолько неосторожна, чтобы потерять его.~ */
  IF ~~ THEN REPLY #71229 /* ~Ты изменила имя? ~ */ GOTO 53
  IF ~~ THEN REPLY #71230 /* ~Я достаточно услышал.~ */ GOTO 55
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #71231 /* ~Да. Оказалось, что данное при рождении имя мне не подходит. ~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #60249 /* ~Когда я родилась, родители решили, что я мальчик, и растили меня как мальчика. Через какое-то время мы все поняли, что я самая что ни на есть женщина. Я придумала себе новое имя, сложив слоги из разных языков. Каждый слог имеет для меня особое значение - они являются самым точным отражением моего истинного образа.~ [BD60249] */
  IF ~  Global("bd_mizhen_once_only","GLOBAL",0)
~ THEN REPLY #71233 /* ~Всегда пожалуйста. ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
SetGlobal("bd_mizhena_is_friend","GLOBAL",1)
~ GOTO 55
  IF ~  Global("bd_mizhen_once_only","GLOBAL",1)
~ THEN REPLY #71233 /* ~Всегда пожалуйста. ~ */ GOTO 56
  IF ~  Global("bd_mizhen_once_only","GLOBAL",0)
~ THEN REPLY #71234 /* ~Это все не имеет для меня смысла. ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
~ GOTO 59
  IF ~  Global("bd_mizhen_once_only","GLOBAL",1)
~ THEN REPLY #71234 /* ~Это все не имеет для меня смысла. ~ */ GOTO 60
  IF ~  Global("bd_mizhen_once_only","GLOBAL",0)
~ THEN REPLY #71235 /* ~Ты упоминала награду? ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
SetGlobal("bd_mizhena_is_friend","GLOBAL",1)
~ GOTO 55
  IF ~  Global("bd_mizhen_once_only","GLOBAL",0)
~ THEN REPLY #71332 /* ~Думаю, мой поступок заслуживает награды.~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
SetGlobal("bd_mizhena_is_friend","GLOBAL",1)
~ GOTO 55
  IF ~  Global("bd_mizhen_once_only","GLOBAL",0)
~ THEN REPLY #71245 /* ~Полагаю, в мире есть вещи и постраннее. ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
~ GOTO 61
  IF ~  Global("bd_mizhen_once_only","GLOBAL",1)
~ THEN REPLY #71245 /* ~Полагаю, в мире есть вещи и постраннее. ~ */ GOTO 62
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #71237 /* ~Я точно знаю, что ты имеешь в виду. Я такая же. ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
SetGlobal("bd_mizhena_is_friend","GLOBAL",1)
~ GOTO 57
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #71237 /* ~Я точно знаю, что ты имеешь в виду. Я такая же. ~ */ DO ~SetGlobal("bd_mizhen_once_only","GLOBAL",1)
SetGlobal("bd_mizhena_is_friend","GLOBAL",1)
~ GOTO 58
END

IF ~~ THEN BEGIN 55 // from: 50.1 50.2 52.1 54.0 54.4 54.5 57.0 58.0
  SAY #71238 /* ~Прими это как благодарность. Пусть Темпус присмотрит за тобой в битвах, которые тебя ждут.~ */
  IF ~~ THEN DO ~GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 54.1 57.1 58.1
  SAY #71342 /* ~Пусть Темпус присмотрит за тобой в твоих многочисленных грядущих битвах.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from: 54.8
  SAY #71239 /* ~Надеюсь так и будет. Спасибо, брат.~ */
  IF ~~ THEN GOTO 55
  IF ~  Global("bd_mizhen_once_only","GLOBAL",1)
~ THEN GOTO 56
END

IF ~~ THEN BEGIN 58 // from: 54.9
  SAY #71240 /* ~Надеюсь так и будет. Спасибо, сестра. ~ */
  IF ~~ THEN GOTO 55
  IF ~  Global("bd_mizhen_once_only","GLOBAL",1)
~ THEN GOTO 56
END

IF ~~ THEN BEGIN 59 // from: 54.2
  SAY #71241 /* ~К счастью, этого не требуется. Вот награда за возвращение амулета, как я и обещала. Спасибо еще раз. ~ */
  IF ~~ THEN DO ~GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
END

IF ~~ THEN BEGIN 60 // from: 54.3
  SAY #71340 /* ~К счастью, это не нужно. Ещё раз спасибо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from: 54.6
  SAY #71251 /* ~Правдивые слова слова редко произносят. Вот награда за возвращение амулета, как и обещано. Спасибо еще раз. ~ */
  IF ~~ THEN DO ~GiveGoldForce(500)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 54.7
  SAY #71341 /* ~Более правдивые слова произносятся редко. Ещё раз спасибо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from: 27.6 38.9 77.8 78.6
  SAY #56632 /* ~Снаряжением занимается интендант Белегарм. А я могу помочь услугами священника. Благосклонность Лорда Битв - нужная вещь, особенно в такое время.~ */
  IF ~~ THEN DO ~StartStore("bdmizhen",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 64 // from: 27.0 38.0 77.0
  SAY #48637 /* ~Моя свеча! Так это ТЫ вор.~ */
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #48638 /* ~Я такой же верующий, как и ты. Я знаю на какую жестокость способны верующие Темпуса. Не заставляй меня показывать тебе то, на что я готов пойти.~ */ GOTO 65
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #48639 /* ~Нет! Я... ну, всё не так просто. Но я не крал её.~ */ GOTO 68
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #48639 /* ~Нет! Я... ну, всё не так просто. Но я не крал её.~ */ EXTERN ~BDVICONJ~ 65
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #48640 /* ~Нет, я пытаюсь найти вора.~ */ GOTO 68
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #48640 /* ~Нет, я пытаюсь найти вора.~ */ EXTERN ~BDVICONJ~ 65
  IF ~~ THEN REPLY #48641 /* ~Ещё раз назовёшь меня вором и я оторву тебе язык.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0 64.5 68.0 68.2
  SAY #48642 /* ~Ещё одна угроза и я разобью тебе нос!~ */
  IF ~~ THEN REPLY #48643 /* ~Я не хочу с тобой сражаться. Я пытаюсь найти того, кто украл твою свечу.~ */ GOTO 68
  IF ~~ THEN REPLY #48644 /* ~Разобьёшь мне нос, и я выбью тебе оба глаза.~ */ GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.1
  SAY #48645 /* ~Выбьешь мне глаза, и я сломаю тебе обе руки!~ */
  IF ~~ THEN REPLY #48646 /* ~Зачем мы угрожаем друг другу? Мы оба хотим то же самое - выяснить, кто украл твою свечу. Это безумие.~ */ GOTO 68
  IF ~~ THEN REPLY #48647 /* ~Сломаешь мне руки, и я превращу твоё лицо в алую пасту!~ */ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.1
  SAY #48648 /* ~Ха-ха! Ты жестокий воин, без сомнения, а Темпус - бог воинов. Я верю тебе, ты бы не опустился до воровства.~ [BD48648] */
  IF ~~ THEN REPLY #48649 /* ~Есть идеи, кто мог это сделать?~ */ GOTO 70
  IF ~~ THEN REPLY #48650 /* ~Мои угрозы заставили тебя поверить мне? Хорошо, мне это подходит. Ты знаешь, кто украл твою свечу?~ */ GOTO 70
  IF ~~ THEN REPLY #48651 /* ~Мои предупреждения были всерьёз. А теперь, ты знаешь, кто взял твою свечу?~ */ GOTO 70
END

IF ~~ THEN BEGIN 68 // from: 64.1 64.3 65.0 66.0
  SAY #48653 /* ~Продолжай мяукать, котёнок. Твоя слабость меня раздражает. У тебя кишка тонка украсть что-то.~ */
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #48654 /* ~Ещё раз оскорбишь меня, и я покажу тебе твои собственные кишки. Я священник, как и ты - прояви хоть какое-то уважение.~ */ GOTO 65
  IF ~~ THEN REPLY #48655 /* ~Послушай, я не знаю точно, как я тебя обидел, но что бы я ни сделал, я приношу извинения. Я просто пытаюсь определить, кто стащил эту свечу.~ */ GOTO 69
  IF ~~ THEN REPLY #48656 /* ~Одно слово, ещё одно слово, и я клянусь, что вырву этот змеиный ядовитый язык из твоего рта.~ */ GOTO 65
END

IF ~~ THEN BEGIN 69 // from: 68.1
  SAY #48657 /* ~Иди соси сосок своей матери, котёнок!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 67.0 67.1 67.2 76.0
  SAY #48658 /* ~В ту ночь я видела, как Малден Кол вышел из моей палатки. Я стала преследовать его, но он скрылся. Я уверена, что он стащил свечу, но я не могу этого доказать. Я не сообщила об этом. Я планировала сама... «поговорить» с Колом об этом. При помощи своих кулаков.~ [BD48658] */
  IF ~~ THEN REPLY #48659 /* ~Ты мне очень помогла. Прими мою благодарность.~ */ GOTO 71
  IF ~~ THEN REPLY #48660 /* ~Кол, говоришь. Пойду задам ему пару вопросов.~ */ GOTO 72
  IF ~~ THEN REPLY #48661 /* ~Я выбью из него правду.~ */ GOTO 72
END

IF ~~ THEN BEGIN 71 // from: 70.0
  SAY #58542 /* ~И у тебя моя свеча. Отдай её сюда.~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_CANDLE","GLOBAL",2)
~ UNSOLVED_JOURNAL #58640 /* ~Предатель

Теперь мне надо поговорить с этим солдатом, Колом.

Священница Темпуса по имени Мижена подтвердила, что её священная свеча была украдена. Она подозревает, что её мог украсть солдат по имени Малден Кол.~ */ EXIT
END

IF ~~ THEN BEGIN 72 // from: 70.1 70.2
  SAY #48662 /* ~Я также заберу свою свечу!~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_CANDLE","GLOBAL",2)
~ UNSOLVED_JOURNAL #58640 /* ~Предатель

Теперь мне надо поговорить с этим солдатом, Колом.

Священница Темпуса по имени Мижена подтвердила, что её священная свеча была украдена. Она подозревает, что её мог украсть солдат по имени Малден Кол.~ */ EXIT
END

IF ~~ THEN BEGIN 73 // from: 38.10 77.9 78.7
  SAY #48663 /* ~Сражайся хорошо, друг!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from: 38.2 77.1 78.1
  SAY #62486 /* ~Спасибо. Сражайся хорошо, друг!~ */
  IF ~~ THEN DO ~TakePartyItem("BDMISC22")
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 38.3 77.2 78.2
  SAY #62487 /* ~Опять? Ладно, но будь осторожен с ним. И верни, когда наиграешься!~ */
  IF ~~ THEN DO ~GiveItem("BDMISC22",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 27.1 38.1 78.0
  SAY #71328 /* ~Моя свеча! Очевидно, что ты не вор. Откуда она у тебя?~ */
  IF ~~ THEN REPLY #71329 /* ~Я пытаюсь выяснить, кто украл её, в первую очередь. Есть идеи?~ */ GOTO 70
END

IF WEIGHT #6 /* Triggers after states #: 91 even though they appear after this state */
~  !AreaCheck("bd4000")
Global("bd_talked_to_mizhena","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",0)
~ THEN BEGIN 77 // from:
  SAY #71257 /* ~Приветствую вновь, путешественник. Тебе что-то нужно? ~ */
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 64
  IF ~  Global("bd_challenged_tristian","global",1)
PartyHasItem("BDMISC22")
~ THEN REPLY #62484 /* ~Я принёс твой Корониир обратно. Я наигрался.~ */ GOTO 74
  IF ~  Global("bd_symbol_fence","global",1)
!PartyHasItem("BDMISC22")
HasItem("BDMISC22",Myself)
~ THEN REPLY #62485 /* ~Могу я одолжить твой набор Корониира снова?~ */ GOTO 75
  IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Global("BD_ENCHANT_SHARDS","LOCALS",0)
~ THEN REPLY #51559 /* ~У меня к тебе вопрос. Если у меня были бы фрагменты из сломанного святого символа Темпуса, могла бы ты их благословить до того, как я восстановлю икону?~ */ GOTO 87
  IF ~  Global("bd_symbol_fence","global",1)
Global("bd_mizhena_gave_coroniir","locals",0)
~ THEN REPLY #51205 /* ~Как жрица, ты наверное много знаешь о разных религиях, не так ли? Например, о их священных символах?~ */ GOTO 79
  IF ~  Global("bd_lord_of_battles","LOCALS",0)
~ THEN REPLY #48630 /* ~Лорд Битв?~ */ DO ~SetGlobal("bd_lord_of_battles","LOCALS",1)
~ GOTO 28
  IF ~  PartyHasItem("bdmisc68")
~ THEN REPLY #71258 /* ~Думаю, я нашёл твой амулет. ~ */ GOTO 48
  IF ~  Global("bd_mizhena_acceptance","LOCALS",0)
Global("bd_mizhena_amulet_quest","GLOBAL",2)
~ THEN REPLY #71259 /* ~Когда я принёс твой амулет, ты упомянула что-то об одобрении. Что это значит?~ */ GOTO 51
  IF ~~ THEN REPLY #71260 /* ~Какие услуги ты предлагаешь? ~ */ GOTO 63
  IF ~  GlobalGT("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #69729 /* ~Мне нужно идти.~ */ GOTO 73
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #69729 /* ~Мне нужно идти.~ */ GOTO 39
END

IF WEIGHT #7 /* Triggers after states #: 91 even though they appear after this state */
~  !AreaCheck("bd4000")
Global("bd_talked_to_mizhena","GLOBAL",1)
Global("bd_mizhena_is_friend","GLOBAL",1)
~ THEN BEGIN 78 // from:
  SAY #71261 /* ~Рада видеть, что ты в порядке, мой друг. Пусть Владыка Сражений присмотрит за тобой.~ */
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_CANDLE","GLOBAL",1)
~ THEN REPLY #69728 /* ~Это твоя свеча?~ */ GOTO 76
  IF ~  Global("bd_challenged_tristian","global",1)
PartyHasItem("BDMISC22")
~ THEN REPLY #62484 /* ~Я принёс твой Корониир обратно. Я наигрался.~ */ GOTO 74
  IF ~  Global("bd_symbol_fence","global",1)
!PartyHasItem("BDMISC22")
HasItem("BDMISC22",Myself)
~ THEN REPLY #62485 /* ~Могу я одолжить твой набор Корониира снова?~ */ GOTO 75
  IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Global("BD_ENCHANT_SHARDS","LOCALS",0)
~ THEN REPLY #51559 /* ~У меня к тебе вопрос. Если у меня были бы фрагменты из сломанного святого символа Темпуса, могла бы ты их благословить до того, как я восстановлю икону?~ */ GOTO 87
  IF ~  Global("bd_symbol_fence","global",1)
Global("bd_mizhena_gave_coroniir","locals",0)
~ THEN REPLY #51205 /* ~Как жрица, ты наверное много знаешь о разных религиях, не так ли? Например, о их священных символах?~ */ GOTO 79
  IF ~  Global("bd_lord_of_battles","LOCALS",0)
~ THEN REPLY #48630 /* ~Лорд Битв?~ */ DO ~SetGlobal("bd_lord_of_battles","LOCALS",1)
~ GOTO 28
  IF ~~ THEN REPLY #71262 /* ~Какие услуги ты предлагаешь? ~ */ GOTO 63
  IF ~  GlobalGT("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #71263 /* ~Я тоже рад тебя видеть.~ */ GOTO 73
  IF ~  Global("bd_mizhena_amulet_quest","GLOBAL",0)
~ THEN REPLY #71263 /* ~Я тоже рад тебя видеть.~ */ GOTO 39
END

IF ~~ THEN BEGIN 79 // from: 27.3 38.5 77.4 78.4
  SAY #51209 /* ~Я не знаток. Если ты хочешь поговорить о религиозной теории, поговори с этой сентиментальной священницей в лагере.~ */
  IF ~~ THEN REPLY #51210 /* ~Я ищу информацию о Красном Рыцаре.~ */ GOTO 80
  IF ~  Global("bd_mizhena_is_friend","GLOBAL",0)
~ THEN REPLY #51211 /* ~Мне нужно перехитрить священника Красного Рыцаря, чтобы он отказался от своего святого символа.~ */ GOTO 81
  IF ~  Global("bd_mizhena_is_friend","GLOBAL",1)
~ THEN REPLY #51211 /* ~Мне нужно перехитрить священника Красного Рыцаря, чтобы он отказался от своего святого символа.~ */ GOTO 82
  IF ~~ THEN REPLY #51212 /* ~Ты выглядишь слишком занятой, чтобы помочь мне. Я сам во всём разберусь.~ */ GOTO 86
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #51213 /* ~Рыцарь - союзник Темпуса. Что ты там задумал?~ */
  IF ~  Global("bd_mizhena_is_friend","GLOBAL",0)
~ THEN REPLY #51214 /* ~Мне нужно перехитрить последователя Красного Рыцаря, чтобы тот отказался от своего священного символа.~ */ GOTO 81
  IF ~  Global("bd_mizhena_is_friend","GLOBAL",1)
~ THEN REPLY #51214 /* ~Мне нужно перехитрить последователя Красного Рыцаря, чтобы тот отказался от своего священного символа.~ */ GOTO 82
  IF ~~ THEN REPLY #51215 /* ~Неважно. Я сам во всём разберусь.~ */ GOTO 86
  IF ~~ THEN REPLY #60268 /* ~Это долгая и скучная история. Я не стану тратить на неё ваше время. До свидания.~ */ GOTO 86
END

IF ~~ THEN BEGIN 81 // from: 79.1 80.0
  SAY #51216 /* ~Богохульство! Красный Рыцарь - почётный бог, занимающийся тактикой и стратегией. Побескоишь этого священника и будешь иметь дело со мной.~ */
  IF ~~ THEN REPLY #51217 /* ~Моё дело праведно. Священник пользуется благословениями Красного Рыцаря от имени Освободительного похода. Его нужно остановить.~ */ GOTO 82
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #51218 /* ~Красный Рыцарь властвует над стратегией. Если мы сможем успешно вырвать священный символ у священника, то, его нельзя уже будет так называть.~ */ GOTO 82
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #51219 /* ~Коалиции нужен этот символ. Я больше ничего не могу тебе рассказать, но поверь мне, когда я говорю, что это очень важно, то это важно.~ */ GOTO 85
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #51219 /* ~Коалиции нужен этот символ. Я больше ничего не могу тебе рассказать, но поверь мне, когда я говорю, что это очень важно, то это важно.~ */ GOTO 82
  IF ~~ THEN REPLY #51220 /* ~Ты меня разочаровываешь, священница. Я разберусь с этим самостоятельно.~ */ GOTO 86
END

IF ~~ THEN BEGIN 82 // from: 79.2 80.1 81.0 81.1 81.3
  SAY #51222 /* ~Хорошо. Я помогу, чем смогу. Что ж, посмотрим. Поклоняющиеся Красному Рыцарю играют во многие игры... Вот, у меня есть доска Корониира, игра, которую придумали эльфы. Брось вызов священнику. Заставь его заключить пари на его святой символ.~ [BD51222] */
  IF ~~ THEN REPLY #51223 /* ~Как я могу быть уверен в победе?~ */ DO ~GiveItemCreate("bdmisc22",LastTalkedToBy,1,0,0)
~ GOTO 83
  IF ~~ THEN REPLY #51224 /* ~Спасибо, Мижена.~ */ DO ~GiveItemCreate("bdmisc22",LastTalkedToBy,1,0,0)
~ GOTO 84
  IF ~~ THEN REPLY #51225 /* ~Слабый план, но я сделаю это.~ */ DO ~GiveItemCreate("bdmisc22",LastTalkedToBy,1,0,0)
~ GOTO 84
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #51226 /* ~Играй лучше. Ты ведь не ждёшь, что я помогу тебе жульничать?~ */
  IF ~~ THEN REPLY #51224 /* ~Спасибо, Мижена.~ */ GOTO 84
  IF ~~ THEN REPLY #60269 /* ~Ждал ли я этого? Нет. Хотя и надеялся, правда, ничем хорошим это для меня не обернулось.~ */ GOTO 84
  IF ~~ THEN REPLY #60270 /* ~Скверный план, но он должен сработать.~ */ GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 82.1 82.2 83.0 83.1 83.2
  SAY #51227 /* ~Тогда не тяни с этим. И не забудь принести мне доску, когда закончишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhena_gave_coroniir","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 85 // from: 81.2
  SAY #51228 /* ~Ах ты, лживый червь! Темпус давит трусов, вроде тебя, своей пяткой. Прочь, иначе я сделаю то же самое!~ */
  IF ~~ THEN DO ~SetGlobal("bd_mizhena_gave_coroniir","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 86 // from: 79.3 80.2 80.3 81.4
  SAY #51229 /* ~Темпус принесёт нам победу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 27.2 38.4 77.3 78.3
  SAY #51562 /* ~Могла бы, да. Где эта икона? Я бы хотела посмотреть на неё.~ */
  IF ~~ THEN REPLY #51563 /* ~Боюсь, что она в лагере освободителей. Я выдавал себя за рекрута там.~ */ GOTO 89
  IF ~~ THEN REPLY #51564 /* ~Это плохая идея. Она у освободителей.~ */ GOTO 89
  IF ~~ THEN REPLY #51565 /* ~Она сейчас вне нашей досягаемости.~ */ GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.2
  SAY #51571 /* ~Досадно. Ответ на твой вопрос - да, я могла бы благословить сломанные фрагменты, чтобы помочь восстановить икону.~ */
  IF ~  PartyHasItem("BDMISC18")
PartyHasItem("BDMISC19")
~ THEN REPLY #51569 /* ~Эти фрагменты со мной.~ */ DO ~TakePartyItem("BDMISC18")
TakePartyItem("BDMISC19")
DestroyItem("BDMISC18")
DestroyItem("BDMISC19")
~ GOTO 90
  IF ~~ THEN REPLY #59502 /* ~Приятно знать. Спасибо. Я вернусь, когда соберу фрагменты.~ */ GOTO 92
  IF ~~ THEN REPLY #51570 /* ~Тогда я вернусь, когда у меня будут фрагменты.~ */ GOTO 92
END

IF ~~ THEN BEGIN 89 // from: 87.0 87.1
  SAY #51572 /* ~Темпус - бог отваги и битвы. Его не интересует философские различия, только мощь. Неудивительно, что освободители обратились к нему.~ */
  IF ~  PartyHasItem("BDMISC18")
PartyHasItem("BDMISC19")
~ THEN REPLY #51573 /* ~В этом есть смысл. Фрагменты у меня собой.~ */ DO ~TakePartyItem("BDMISC18")
TakePartyItem("BDMISC19")
DestroyItem("BDMISC18")
DestroyItem("BDMISC19")
~ GOTO 90
  IF ~  PartyHasItem("BDMISC18")
PartyHasItem("BDMISC19")
~ THEN REPLY #51574 /* ~Боги никогда не перестают меня удивлять. Вот фрагменты.~ */ DO ~TakePartyItem("BDMISC18")
TakePartyItem("BDMISC19")
DestroyItem("BDMISC18")
DestroyItem("BDMISC19")
~ GOTO 90
  IF ~~ THEN REPLY #51570 /* ~Тогда я вернусь, когда у меня будут фрагменты.~ */ GOTO 92
END

IF ~~ THEN BEGIN 90 // from: 88.0 89.0 89.1
  SAY #51575 /* ~Погоди минуту, пока я не призову славу Молота врага.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("BD_ENCHANT_SHARDS","LOCALS",1)
Wait(1)
SetSequence(SEQ_CAST)
SmallWait(2)
CreateVisualEffectObject("ICPRAYI",Myself)
Wait(2)
EndCutSceneMode()
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_ENCHANT_SHARDS","LOCALS",1)
~ THEN BEGIN 91 // from:
  SAY #51576 /* ~Вот. Фрагменты освящены, икона может быть восстановлена. Благодарю за службу Лорду Битв.~ */
  IF ~~ THEN DO ~AddJournalEntry(61876,QUEST)
SetGlobal("BD_ENCHANT_SHARDS","LOCALS",2)
GiveItemCreate("bdmisc20",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 92 // from: 88.1 88.2 89.2
  SAY #51577 /* ~Так и сделай! Я с нетерпением жду их благословения во имя Темпуса.~ */
  IF ~~ THEN EXIT
END
