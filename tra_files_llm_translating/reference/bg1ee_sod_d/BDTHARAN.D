// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHARAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHARAN~

IF ~  Dead("bdfeyr")
GlobalLT("bd_208_status","global",5)
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 0 // from:
  SAY #46709 /* ~Мы слышали звуки боя! Все в порядке? Что на тебя напало?~ */
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #46710 /* ~Ничего, с чем бы я хотел снова столкнуться, имея выбор.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ EXTERN ~BDEDWINJ~ 33
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #46710 /* ~Ничего, с чем бы я хотел снова столкнуться, имея выбор.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ GOTO 7
  IF ~  IsValidForPartyDialogue("MKHIIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #46711 /* ~Фэйр - это коагуляция магии и страха, проявляющаяся в физическом мире. Учитывая количество окружающей магии и бедственное положение форта, мы можем увидеть их больше, чем было прежде до этого.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ EXTERN ~BDMKHIIJ~ 13
  IF ~  !IsValidForPartyDialogue("MKHIIN")
Class(Player1,MAGE_ALL)
~ THEN REPLY #46711 /* ~Фэйр - это коагуляция магии и страха, проявляющаяся в физическом мире. Учитывая количество окружающей магии и бедственное положение форта, мы можем увидеть их больше, чем было прежде до этого.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ GOTO 1
  IF ~  !Dead("bdthirri")
~ THEN REPLY #46712 /* ~Мы могли бы использовать зелья исцеления, если у вас есть в запасе.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ EXTERN ~BDTHIRRI~ 24
  IF ~  Dead("bdthirri")
~ THEN REPLY #46712 /* ~Мы могли бы использовать зелья исцеления, если у вас есть в запасе.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ GOTO 3
  IF ~~ THEN REPLY #46713 /* ~Что бы это ни было - это не имеет значения. Теперь он мёртв.~ */ DO ~SetGlobal("bd_208_status","global",5)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #46719 /* ~Мы ничего не можем сделать?~ */
  IF ~  !Dead("BDELANDR")
Class(Player1,MAGE_ALL)
~ THEN REPLY #46720 /* ~Ничего, кроме спокойствия, особенно ночью. Фэйры не выносят солнечного света.~ */ EXTERN ~BDELANDR~ 21
  IF ~  Dead("BDELANDR")
Class(Player1,MAGE_ALL)
~ THEN REPLY #46720 /* ~Ничего, кроме спокойствия, особенно ночью. Фэйры не выносят солнечного света.~ */ GOTO 2
  IF ~  !Dead("BDELANDR")
!Class(Player1,MAGE_ALL)
~ THEN REPLY #46721 /* ~Ничего, кроме спокойствия.~ */ EXTERN ~BDELANDR~ 21
  IF ~  Dead("BDELANDR")
!Class(Player1,MAGE_ALL)
~ THEN REPLY #46721 /* ~Ничего, кроме спокойствия.~ */ GOTO 2
  IF ~  !Dead("BDELANDR")
~ THEN REPLY #46722 /* ~Сосредоточьтесь на своей задаче.~ */ EXTERN ~BDELANDR~ 23
  IF ~  Dead("BDELANDR")
~ THEN REPLY #46722 /* ~Сосредоточьтесь на своей задаче.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46723 /* ~Уничтожайте монстров, как только они появляются, и надейтесь, что они не будут появляться слишком часто.~ */ EXTERN ~BDDYNAHJ~ 56
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46723 /* ~Уничтожайте монстров, как только они появляются, и надейтесь, что они не будут появляться слишком часто.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.1 1.3 1.5
  SAY #46728 /* ~Легче сказать, чем это сделать с такими вещами.~ */
  IF ~~ THEN GOTO 5
  IF ~  !Dead("THIRRIM")
~ THEN EXTERN ~BDTHIRRI~ 23
END

IF ~~ THEN BEGIN 3 // from: 0.5
  SAY #46734 /* ~У меня только одно целебное зелье. Возьми его, оно твоё.~ */
  IF ~~ THEN REPLY #46735 /* ~Большое спасибо.~ */ DO ~GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
~ GOTO 4
  IF ~~ THEN REPLY #46736 /* ~Давай сюда.~ */ DO ~GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #46737 /* ~Это мы должны благодарить тебя. А теперь, если вы меня извините, я лучше вернусь на свой пост.~ */
  IF ~~ THEN DO ~MoveToPoint([3448.1339])
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.1 6.0 7.0 8.0
  SAY #46738 /* ~Простите меня, я лучше вернусь на свой пост.~ */
  IF ~~ THEN DO ~MoveToPoint([3448.1339])
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.6
  SAY #46739 /* ~Спасибо богами за это.~ */
  IF ~~ THEN GOTO 5
  IF ~  !Dead("bdthirri")
~ THEN EXTERN ~BDTHIRRI~ 25
END

IF ~~ THEN BEGIN 7 // from: 0.1
  SAY #46740 /* ~Я сомневаюсь, что если говорить людям *не бойся* - это даст большой эффект, но, тем не менее, я буду всех призывать к этому.~ */
  IF ~~ THEN GOTO 5
  IF ~  !Dead("bdthirri")
~ THEN EXTERN ~BDTHIRRI~ 25
END

IF ~~ THEN BEGIN 8 // from: 1.7
  SAY #46741 /* ~Я был бы счастлив, если бы были какие-то действия, но ситуация такова. Мы с этим разберемся, так как у нас есть всё остальное. ~ */
  IF ~~ THEN GOTO 5
  IF ~  !Dead("bdthirri")
~ THEN EXTERN ~BDTHIRRI~ 25
END

IF ~  Global("BD_SDD222_THARAN","GLOBAL",0)
!GlobalGT("BD_SDD222","GLOBAL",3)
~ THEN BEGIN 9 // from:
  SAY #47277 /* ~Я могу что-нибудь сделать для тебя? ~ */
  IF ~  Global("BD_SDD222","GLOBAL",3)
~ THEN REPLY #47278 /* ~У тебя есть сестра по имени Кендра?~ */ GOTO 11
  IF ~~ THEN REPLY #47286 /* ~Нет... Ничего не приходит на ум. Спасибо, что спросил. Это очень ценно.~ */ GOTO 10
  IF ~~ THEN REPLY #47279 /* ~Сейчас ничего. Продолжай своё дело.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.2
  SAY #47280 /* ~Пусть удача восстанет к тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #47281 /* ~В какую передрягу она попала на этот раз?~ */
  IF ~~ THEN REPLY #47282 /* ~Мне очень жаль говорить тебе об этом, но Кендру убили.~ */ GOTO 12
  IF ~~ THEN REPLY #47283 /* ~Хорошая новость в том, что она больше не попадет в неприятности. Плохие новости, что ж...~ */ GOTO 12
  IF ~~ THEN REPLY #47284 /* ~Вид, от которого нет спасения.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #47285 /* ~Ты говоришь, что Кендра мертва? Нет, нет, ты ошибаешься! Это кто-то другой. Не Кендра — не моя младшая сестра...~ */
  IF ~~ THEN GOTO 13
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~BDJAHEIJ~ 28
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #47294 /* ~Мы вместе собирались пройти через эту осаду. Я клялся... Клялся, что защищу её. Она рассмеялась и сказала, что это она защитит МЕНЯ.~ */
  IF ~~ THEN REPLY #47295 /* ~Сожалею о твоей потере.~ */ GOTO 15
  IF ~~ THEN REPLY #47296 /* ~Знаю, что тебя потрясло это, но твоя сестра погибла, сражаясь за правое дело. Почти её память и поступи так же.~ */ GOTO 14
  IF ~~ THEN REPLY #47297 /* ~Соберись. Ты же боец, а не тряпка. ~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1 13.2
  SAY #47298 /* ~Ты прав. Я... я не опозорю память о своей сестре. Моё сердце разбито, но моя воля сильна. Освободители заплатят за то, что сделали сегодня.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.0
  SAY #47299 /* ~Спасибо, что сказал мне. А теперь, можно попросить тебя кое о чём? Кендра носила вокруг своей шеи золотую цепочку. Могу ли я забрать её?~ */
  IF ~~ THEN REPLY #47300 /* ~Я помогал с подготовкой её тела, но не видел никакой цепочки. Я спрошу Джунию, вдруг она видела её.~ */ GOTO 16
  IF ~~ THEN REPLY #47301 /* ~Золотая цепочка, говоришь? Конечно, я найду ее. Для тебя. Отыщу ради тебя. В конце концов, она ведь принадлежала твоей сестре. Она должна быть у тебя.~ */ GOTO 16
  IF ~~ THEN REPLY #47302 /* ~Если будет время, я попробую её поискать, но ничего не обещаю.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #47303 /* ~Благодарю. А теперь прошу меня простить. Мне нужно какое-то время побыть в одиночестве.~ */
  IF ~~ THEN DO ~AddJournalEntry(50519,QUEST)
SetGlobal("BD_SDD222","GLOBAL",4)
~ EXIT
END

IF ~  Global("BD_SDD222_THARAN","GLOBAL",0)
GlobalGT("BD_SDD222","GLOBAL",3)
~ THEN BEGIN 17 // from:
  SAY #50095 /* ~Прости меня. Я всё ещё пытаюсь осознать, что произошло с Кендрой. Мне... нужно побыть одному.~ */
  IF ~  Global("BD_SDD222","GLOBAL",6)
PartyHasItem("BDAMUL10")
~ THEN REPLY #50096 /* ~Возможно, я смогу немного утешить тебя. Я нашёл ожерелье твоей сестры.~ */ GOTO 19
  IF ~  Global("BD_SDD222_PERP","GLOBAL",2)
!PartyHasItem("BDAMUL10")
Dead("BDJUNIA")
~ THEN REPLY #69498 /* ~У меня для тебя новости. Та, которая осквернила тело твоей сестры, была наказана, однако, у меня не получилось заполучить её ожерелье.~ */ GOTO 20
  IF ~  !Dead("BDJUNIA")
GlobalLT("BD_SDD222","GLOBAL",6)
PartyHasItem("BDAMUL10")
~ THEN REPLY #50713 /* ~У меня есть ожерелье твоей сестры, Тарантис.~ */ DO ~SetGlobal("BD_SDD222_TEN060b","GLOBAL",1)
~ GOTO 21
  IF ~~ THEN REPLY #67330 /* ~Если я могу чем-то помочь, пожалуйста, дай мне знать.~ */ GOTO 18
  IF ~~ THEN REPLY #50097 /* ~Я понимаю.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.3 17.4
  SAY #50098 /* ~Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #50099 /* ~Правда? Позволь взглянуть... да, это её! Где ты нашёл его?~ */
  IF ~  Global("BD_SDD222_PERP","GLOBAL",2)
~ THEN REPLY #50100 /* ~Жрица Джуния - не та, за кого себя выдавала. Она украла ожерелье Кендры с целью оживить её в качестве зомби. Я разобрался с ней.~ */ GOTO 26
  IF ~  Global("BD_SDD222_PERP","GLOBAL",1)
~ THEN REPLY #50101 /* ~Жрец Юмори на самом деле был культистом Велшаруна, и обкрадывал мёртвых. Он поплатился за своё злодейство.~ */ DO ~SetGlobal("BD_SDD222","GLOBAL",6)
~ GOTO 26
  IF ~~ THEN REPLY #50102 /* ~Это длинная история. Важно то, что оно теперь у тебя.~ */ DO ~ReputationInc(1)
~ GOTO 27
  IF ~~ THEN REPLY #50103 /* ~Это не важно. Что на самом деле важно, так это то, насколько оно ценно для тебя.~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 17.1
  SAY #69499 /* ~Кто убил её? Я должен знать, чтобы в отношении их восторжествовала справедливость.~ */
  IF ~~ THEN REPLY #69500 /* ~Жрица Джуния была культисткой Велшаруна и крала вещи у мёртвых. Я не совсем уверен, какова была её цель, но когда я предъявил ей обвинения, она напала на меня, и я убил её.~ */ GOTO 28
  IF ~~ THEN REPLY #69501 /* ~Будьте спокойны, справедливость восторжествовала. Окончательная справедливость.~ */ GOTO 28
  IF ~~ THEN REPLY #69502 /* ~Это долгая история. Важно то, что твоя сестра была отомщена.~ */ GOTO 28
END

IF ~~ THEN BEGIN 21 // from: 17.2
  SAY #50723 /* ~Да, это Кендры. Я это точно знаю. Как ты нашёл его?~ */
  IF ~~ THEN REPLY #50747 /* ~Оно было на теле убитого мужчины в лесу. Я подозреваю, что жрица, Джуния, не рассказывает мне всё, что знает. Я собираюсь встретиться с ней лицом к лицу.~ */ GOTO 22
  IF ~~ THEN REPLY #50748 /* ~Я нашёл это в лесу. Не могу сказать большего, но я намерен продолжить расследование.~ */ GOTO 22
  IF ~~ THEN REPLY #50749 /* ~Оно у меня - вот что имеет значение.~ */ GOTO 22
  IF ~~ THEN REPLY #50103 /* ~Это не важно. Что на самом деле важно, так это то, насколько оно ценно для тебя.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 21.2
  SAY #50731 /* ~Спасибо тебе за всё. Я бы хотел сейчас побыть один, если ты не возражаешь.~ */
  IF ~~ THEN DO ~TakePartyItem("BDAMUL10")
DestroyItem("BDAMUL10")
SetGlobal("BD_SDD222_THARAN","GLOBAL",2)
~ UNSOLVED_JOURNAL #56832 /* ~Забота о мёртвых

Я должен посетить храм Бриджфорта и встретиться там с Юнией.

Тарансит получил обратно то, что дорого его памяти - ожерелье сестры, за это он выразил свою признательность мне. Но почему это ожерелье носил живой труп? Мне следует обсудить это с Сестрой Юнией.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.3 21.3 26.2
  SAY #50104 /* ~На что ты намекаешь? Это же ожерелье моей погибшей сестры!~ */
  IF ~~ THEN REPLY #50105 /* ~И оно, наверняка, ценно для тебя. Как насчёт 200 золотых?~ */ GOTO 24
  IF ~~ THEN REPLY #50106 /* ~Но теперь-то оно моё, но это можно изменить - за 100 золотых.~ */ GOTO 24
  IF ~~ THEN REPLY #50107 /* ~Я не вижу смысла драться на смерть из-за дешёвого ожерелья. На, забирай.~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1
  SAY #50108 /* ~Ах ты свинья... Наверняка ты украл это ожерелье. У меня есть только 50 золотых и пара свитков. Этого будет достаточно, стервятник?~ */
  IF ~~ THEN REPLY #50109 /* ~Да, достаточно. Давай всё сюда.~ */ DO ~ReputationInc(-1)
~ GOTO 25
  IF ~~ THEN REPLY #50110 /* ~Нет, этого мало. Я уверен, что найду покупателя, который оценит это ожерелье по достоинству.~ */ DO ~ReputationInc(-1)
~ GOTO 29
  IF ~~ THEN REPLY #50111 /* ~Я передумал. Вот, забирай ожерелье.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #50112 /* ~А теперь проваливай. Если я ещё хоть раз увижу твою рожу, я разобью её.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD222","GLOBAL",6)
GivePartyGold(50)
GiveItem("SCRL15",LastTalkedToBy)
TakePartyItem("BDAMUL10")
DestroyItem("BDAMUL10")
SetGlobal("BD_SDD222_THARAN","GLOBAL",1)
AddexperienceParty(3000)
~ SOLVED_JOURNAL #50536 /* ~Забота о мёртвых

Мои дела с Тарантисом закончены.

Я продал ожерелье Кендры Тарантису. Он был недоволен сделкой, но в конце концов я получил то, что я хотел. Он предупредил меня, чтобы я больше не показывался ему на глаза.~ */ EXIT
  IF ~  Global("BD_SDD222_TEN060b","GLOBAL",1)
~ THEN DO ~GivePartyGold(50)
GiveItem("SCRL15",LastTalkedToBy)
TakePartyItem("BDAMUL10")
DestroyItem("BDAMUL10")
SetGlobal("BD_SDD222_THARAN","GLOBAL",1)
AddexperienceParty(3000)
~ UNSOLVED_JOURNAL #70021 /* ~Забота о мёртвых

Я должен противостоять Джунии в храме в Бриджфорта.

Я должен посетить храм Бриджфорта и встретиться там с Джунией.

Мне удалось продать Таранситу ожерелье Кендры. Я получил, что хотел, но он явно не был в восторге от этого, и предупредил меня, чтобы я больше никогда с ним не пытался заговорить. Но теперь меня больше интересует, почему это ожерелье носил живой труп. Мне следует обсудить это с Сестрой Джунией.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 19.0 19.1
  SAY #50113 /* ~Какой кошмар... ну хотя бы Кендра отомщена, и ты нашёл её ожерелье.~ */
  IF ~~ THEN REPLY #50114 /* ~Так и есть. Вот, держи.~ */ DO ~ReputationInc(1)
~ GOTO 27
  IF ~~ THEN REPLY #50115 /* ~Иногда это лучшее, что может сделать герой. Вот ожерелье.~ */ DO ~ReputationInc(1)
~ GOTO 27
  IF ~~ THEN REPLY #50116 /* ~Нашёл. А теперь давай поговорим о том, во сколько ты его оцениваешь.~ */ GOTO 23
END

IF ~~ THEN BEGIN 27 // from: 19.2 23.2 24.2 26.0 26.1
  SAY #50117 /* ~Спасибо тебе за всё.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD222","GLOBAL",6)
TakePartyItem("BDAMUL10")
DestroyItem("BDAMUL10")
SetGlobal("BD_SDD222_THARAN","GLOBAL",2)
AddexperienceParty(3000)
~ SOLVED_JOURNAL #50535 /* ~Забота о мёртвых

Мои дела с Тарантисом закончены.

Ожерелье сестры Тарантиса было возвращено. Он был благодарен за мою помощь. Мне кажется, что ожерелье принесло ему покой.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 20.0 20.1 20.2
  SAY #50117 /* ~Спасибо тебе за всё.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD222","GLOBAL",6)
SetGlobal("BD_SDD222_THARAN","GLOBAL",2)
AddexperienceParty(3000)
~ SOLVED_JOURNAL #69503 /* ~Забота о мёртвых

Мои дела с Тарантисом закончены.

Я рассказал Тарантису, что случилось с вещами его сестры. Хотя я не смог вернуть ему ожерелье, мои слова его успокоили.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 24.1
  SAY #50118 /* ~Это ожерелье стоит больше, чем твоя никчёмная жизнь, изверг.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD222","GLOBAL",6)
SetGlobal("BD_SDD222_THARAN","GLOBAL",4)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
END

IF ~  Global("BD_SDD222_THARAN","GLOBAL",1)
~ THEN BEGIN 30 // from:
  SAY #50119 /* ~Я надеялся, что ты проигнорируешь моё предупреждение. Теперь у меня есть предлог, чтобы избить тебя, что ты и заслуживаешь.~ */
  IF ~~ THEN DO ~ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
END

IF ~  Global("BD_SDD222_THARAN","GLOBAL",2)
~ THEN BEGIN 31 // from:
  SAY #50120 /* ~Ещё раз спасибо, друг. За всё.~ */
  IF ~~ THEN EXIT
END
