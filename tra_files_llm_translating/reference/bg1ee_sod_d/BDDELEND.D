// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDELEND.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDELEND~

IF ~  Global("BD_SDD117_PLAY","BD0108",0)
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 0 // from:
  SAY #67374 /* ~О, привет. Как ты сегодня? Я могу что-нибудь сделать для тебя?~ */
  IF ~~ THEN REPLY #67375 /* ~Возможно. Ты случайно не знаешь женщину по имени Каэлар Аргент?~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",2)
SetGlobal("BD_DELENDA_CHARMED","BD0108",1)
~ GOTO 8
  IF ~~ THEN REPLY #67376 /* ~Для меня это печальная история. Я переживаю тяжелые времена.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",2)
SetGlobal("BD_DELENDA_CHARMED","BD0108",1)
~ GOTO 1
  IF ~~ THEN REPLY #67377 /* ~Ты можешь дать мне ожерелье, которое ты носишь.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",2)
SetGlobal("BD_DELENDA_CHARMED","BD0108",1)
~ GOTO 3
  IF ~~ THEN REPLY #67378 /* ~У меня нет времени впустую болтать с такой старухой, как ты.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",2)
SetGlobal("BD_DELENDA_CHARMED","BD0108",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #67379 /* ~Мне очень жаль это слышать. Возможно, я могу чем-то помочь. Посмотри сюда, на это ожерелье.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67380 /* ~Это принадлежало моей матери. Тебе нравится?~ */
  IF ~~ THEN REPLY #67381 /* ~Это фантастическая работа.~ */ GOTO 5
  IF ~~ THEN REPLY #67382 /* ~Это почти так же красиво, как и женщина, которая его носит.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,16,STR)
~ THEN REPLY #67383 /* ~Да. Отдай его.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,17,STR)
~ THEN REPLY #67383 /* ~Да. Отдай его.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.3
  SAY #67384 /* ~Что? Но это принадлежало моей матери. Ты не можешь просто взять его - кто ты? Что ты — это приватная комната. Убирайся отсюда. Уходи! БАРТЛБИ!~ */
  IF ~~ THEN DO ~ApplySpellRES("bddelen1",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #67385 /* ~Слишком давно я не слышал таких лестных слов.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.2 4.0
  SAY #67386 /* ~Вот, возьми ожерелье, пожалуйста. За него дадут хорошую цену у любого уважаемого торговца драгоценных камней.~ */
  IF ~~ THEN REPLY #67387 /* ~Я не могу взять ваше ожерелье, моя леди.~ */ GOTO 7
  IF ~~ THEN REPLY #67388 /* ~Думаешь, я продам такую прекрасную работу? Нет. Я возьму ожерелье на память о времени, которое мы провели вместе. А теперь извини, я должен идти.~ */ DO ~GiveItem("AMUL12",Player1)
~ GOTO 6
  IF ~~ THEN REPLY #67389 /* ~Как хочешь. А я сейчас ухожу.~ */ DO ~GiveItem("AMUL12",Player1)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2 7.1 7.2 10.1 11.0
  SAY #67390 /* ~Прощай, друг мой. Надеюсь, мы скоро встретимся снова.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #67391 /* ~Но ты должен.~ */
  IF ~~ THEN REPLY #67392 /* ~Нет. Я ищу не сокровища, а информацию. Что ты знаешь о Каэлар Аргент?~ */ GOTO 8
  IF ~~ THEN REPLY #67393 /* ~Благодарю вас, моя леди. Но нет, я не возьму то, что не принадлежит мне. Теперь я должен уйти.~ */ GOTO 6
  IF ~~ THEN REPLY #67394 /* ~Очень хорошо. А теперь я должен уйти.~ */ DO ~GiveItem("AMUL12",Player1)
~ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 0.0 7.0
  SAY #67395 /* ~О самой Сияющей Леди я мало что знаю. По слухам, она советуется со священником по имени Хефернаан. Еще в Сильверимуне я знал о мальчике с таким именем - почти все знали. Он был мерзким парнем.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #67396 /* ~Хефернаан, которого я знал, был высокомерным и эгоистичным, но у него был словесный метод — как у убийцы с отравленным лезвием. Ну, возможно, не так уж и плохо. Слова не могут убить, но он многих заставил желать смерти.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #67397 /* ~Полагаю, люди растут и меняются. Но если этот Хефернаан, который является советником Каэлар, тот же, кого я знал ... Ну, я поверю, когда увижу это, и, возможно, даже не тогда~ */
  IF ~~ THEN REPLY #67398 /* ~Я должен идти, но прежде, позволь мне выразить свою благодарность. Ты был очень полезен.~ */ DO ~AddJournalEntry(67403,INFO)
~ GOTO 11
  IF ~~ THEN REPLY #67399 /* ~Любопытно. Благодарю вас, моя леди. А сейчас я должен покинуть вас.~ */ DO ~AddJournalEntry(67403,INFO)
~ GOTO 6
  IF ~~ THEN REPLY #67400 /* ~Ты хорошо послужила мне, старуха.~ */ DO ~AddJournalEntry(67403,INFO)
~ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #67401 /* ~У меня есть? Что ж, я рад это слышать.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 12 // from: 0.3 10.2
  SAY #67402 /* ~Старуха? Ты называешь меня старуха...? Что... Кто ты такой? Что ты со мной сделал?.. Бартлби! БАРТЛБИ, НЕМЕДЛЕННО СЮДА!~ */
  IF ~~ THEN DO ~ApplySpellRES("bddelen1",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #67406 /* ~Этот ужасный человек что-то сделал со мной. Ты мой телохранитель. Убери этого хулигана отсюда!~ */
  IF ~~ THEN EXTERN ~BDBARTLE~ 1
END

IF ~  Global("BD_SDD117_PLAY","BD0108",0)
~ THEN BEGIN 14 // from:
  SAY #44600 /* ~Что ты тут делаешь? Это частная территория!~ */
  IF ~~ THEN REPLY #44601 /* ~Извините, я не знал, что эта комната занята. Я немедленно ухожу.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",1)
~ GOTO 16
  IF ~~ THEN REPLY #44602 /* ~Вам стоило бы поставить стражника, если хотите, чтобы народ оставался снаружи. Это общепринято в этих местах.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",1)
~ GOTO 15
  IF ~~ THEN REPLY #44609 /* ~Я сначала, пожалуй, осмотрюсь вокруг, если можно.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",1)
~ GOTO 17
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #44604 /* ~Мои глубочайшие извинения. Я слышал, что здесь живёт аристократка, которая могла бы заинтересоваться моей магией против старения, но такой красоте, как ваша, моя помощь не требуется.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",1)
~ GOTO 19
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #44605 /* ~Я не хотел вторгаться. Я слышал, что в этой комнате живёт женщина невероятной красоты. Слухи не передали и малой части.~ */ DO ~SetGlobal("BD_SDD117_PLAY","BD0108",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #56539 /* ~Ты входишь в мою комнату без приглашения и пытаешься доказать мне, что это МОЯ ошибка?~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 14.0 17.0 17.1 19.1 20.1 24.1
  SAY #44610 /* ~Прочь!~ */
  IF ~~ THEN DO ~AddJournalEntry(55837,INFO)
SetGlobalTimer("bd_delenda_timer","BD0108",ONE_MINUTE)
SetGlobal("bd_delenda_enteredroom","BD0108",1)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.2
  SAY #44611 /* ~Это частные покои, и я леди! Я требую, чтобы вы ушли немедленно!~ */
  IF ~~ THEN REPLY #44612 /* ~Я не хотел вас обидеть. Я ухожу немедленно.~ */ GOTO 16
  IF ~~ THEN REPLY #44613 /* ~Ухожу, ухожу.~ */ GOTO 16
  IF ~~ THEN REPLY #44614 /* ~Я уйду, когда захочу, не раньше.~ */ GOTO 18
END

IF ~  Global("bd_delenda_bartleby","BD0108",1)
~ THEN BEGIN 18 // from: 15.0 17.2 22.0
  SAY #44615 /* ~БАРТЛБИ!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_delenda_bartleby","BD0108",0)
~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",1)
CreateCreature("bdbartle",[711.362],NE)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 14.3
  SAY #44616 /* ~Против старения?~ */
  IF ~~ THEN REPLY #44617 /* ~Я умею читать заклинания, которые затормаживают следы старения. Я вижу, что вам это не нужно, кроме как... ну, если только...~ */ GOTO 20
  IF ~~ THEN REPLY #44618 /* ~Я ошибся. Мне пора идти.~ */ GOTO 16
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #44619 /* ~Если только что? Что именно?~ */
  IF ~~ THEN REPLY #44620 /* ~У вас есть несколько очень тонких линий... морщинки, так сказать, у уголков глаз. Я могу избавить от них за определённую плату.~ */ GOTO 21
  IF ~~ THEN REPLY #56540 /* ~Нет, нет, ничего. Я ухожу.~ */ GOTO 16
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #44621 /* ~Сколько будет стоить такая услуга? Я много смеялась в своей жизни.~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #44622 /* ~Это ожерелье на вашей шее будет достаточный оплатой.~ */ GOTO 23
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #44622 /* ~Это ожерелье на вашей шее будет достаточный оплатой.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1 26.1
  SAY #44623 /* ~Постой. Мне кажется, что ты пытаешься обмануть меня!~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 23 // from: 21.0
  SAY #44624 /* ~Моё ожерелье? Ну... Наверное, дело того стоит. Вот, держи.~ */
  IF ~~ THEN REPLY #44625 /* ~Вот заклинание, которое я обещал вам, мадам. В следующий раз, когда вы проснётесь, ваши морщинки исчезнут.~ */ DO ~StartCutSceneMode()
GiveItem("AMUL12",Player1)
SetGlobal("bd_delenda_conned","BD0108",1)
ActionOverride(LastTalkedToBy,SpellNoDecRES("BDDELEND","BDDELEND"))
Wait(3)
DisplayStringHead(Myself,44626)
AddexperienceParty(500)
AddJournalEntry(55836,QUEST_DONE)
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 14.4
  SAY #44627 /* ~Не думай, что можешь меня очаровать. С такими, как ты, я уже имела дело.~ */
  IF ~~ THEN REPLY #44628 /* ~Очаровать вас, миледи? Я просто хотел взглянуть на ваше изысканное лицо. Вы меня осчастливили.~ */ GOTO 25
  IF ~~ THEN REPLY #44629 /* ~Что ж, мне пора идти.~ */ GOTO 16
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #44630 /* ~Это благословение и проклятие, моя красота. Если хочешь, можешь задержаться на минутку-другую.~ */
  IF ~~ THEN REPLY #44631 /* ~Хотел бы я остаться навсегда и смотреть в ваши глаза. Моё сердце испытывает боль при одной мысли, что мне надо оставить вас.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #44632 /* ~Таких прекрасных слов я давно не слышала. Ты мог бы остаться навсегда...~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #44633 /* ~Возможно, я возьму свои слова обратно. Это ожерелье, которое вы носите - могу я его одолжить? Я выгравирую вам на нём любовную поэму.~ */ GOTO 27
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #44633 /* ~Возможно, я возьму свои слова обратно. Это ожерелье, которое вы носите - могу я его одолжить? Я выгравирую вам на нём любовную поэму.~ */ GOTO 22
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #44634 /* ~Бери его, дорогой. Верни его со словами любви на нём.~ */
  IF ~~ THEN DO ~AddJournalEntry(55836,QUEST_DONE)
SetGlobal("bd_delenda_conned","BD0108",1)
AddexperienceParty(500)
GiveItem("AMUL12",Player1)
~ EXIT
END

IF ~  Global("bd_delenda_enteredroom","BD0108",1)
~ THEN BEGIN 28 // from:
  SAY #44635 /* ~Снова ты? Ты так же груб, как и глуп. Покинь мою комнату немедленно!~ */
  IF ~~ THEN REPLY #44636 /* ~Извините, это вышло случайно.~ */ GOTO 30
  IF ~~ THEN REPLY #44637 /* ~И вы до сих пор не научились ставить стражу. На вашем месте, я бы об этом задумался.~ */ GOTO 30
  IF ~~ THEN REPLY #44638 /* ~Одних слов не хватит, чтобы удержать меня идти туда, куда я захочу.~ */ GOTO 29
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #44639 /* ~Мои глубочайшие извинения. Я слышал, что здесь живёт аристократка, которая могла бы заинтересоваться моей магией против старения, но такой красоте, как ваша, моя помощь не требуется.~ */ GOTO 32
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #44640 /* ~Я не хотел вторгаться, но я слышал, что в этой комнате живёт женщина невероятной красоты. Слухи не передали и малой части.~ */ GOTO 37
END

IF ~~ THEN BEGIN 29 // from: 28.2
  SAY #44641 /* ~Хватит, я требую. Уходи.~ */
  IF ~~ THEN REPLY #44642 /* ~Не хотел вас обидеть. Я ухожу.~ */ GOTO 30
  IF ~~ THEN REPLY #44643 /* ~Ухожу, ухожу.~ */ GOTO 30
  IF ~~ THEN REPLY #44644 /* ~Я уйду, когда захочу.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 28.0 28.1 29.0 29.1 32.1 33.1 37.1
  SAY #44645 /* ~Убирайся.~ */
  IF ~~ THEN DO ~AddJournalEntry(55849,INFO)
SetGlobalTimer("bd_delenda_timer","BD0108",ONE_MINUTE)
SetGlobal("bd_delenda_enteredroom","BD0108",2)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.2 35.0
  SAY #44646 /* ~БАРТЛБИ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",1)
SetGlobal("bd_delenda_enteredroom","BD0108",3)
CreateCreature("bdbartle",[711.362],NE)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 28.3
  SAY #44616 /* ~Против старения?~ */
  IF ~~ THEN REPLY #44617 /* ~Я умею читать заклинания, которые затормаживают следы старения. Я вижу, что вам это не нужно, кроме как... ну, если только...~ */ GOTO 33
  IF ~~ THEN REPLY #44618 /* ~Я ошибся. Мне пора идти.~ */ GOTO 30
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #44619 /* ~Если только что? Что именно?~ */
  IF ~~ THEN REPLY #44620 /* ~У вас есть несколько очень тонких линий... морщинки, так сказать, у уголков глаз. Я могу избавить от них за определённую плату.~ */ GOTO 34
  IF ~~ THEN REPLY #56540 /* ~Нет, нет, ничего. Я ухожу.~ */ GOTO 30
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #44621 /* ~Сколько будет стоить такая услуга? Я много смеялась в своей жизни.~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #44622 /* ~Это ожерелье на вашей шее будет достаточный оплатой.~ */ GOTO 36
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #44622 /* ~Это ожерелье на вашей шее будет достаточный оплатой.~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.1 39.1
  SAY #44623 /* ~Постой. Мне кажется, что ты пытаешься обмануть меня!~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 36 // from: 34.0
  SAY #44624 /* ~Моё ожерелье? Ну... Наверное, дело того стоит. Вот, держи.~ */
  IF ~~ THEN REPLY #44625 /* ~Вот заклинание, которое я обещал вам, мадам. В следующий раз, когда вы проснётесь, ваши морщинки исчезнут.~ */ DO ~StartCutSceneMode()
GiveItem("AMUL12",Player1)
SetGlobal("bd_delenda_conned","BD0108",1)
ActionOverride(LastTalkedToBy,SpellNoDecRES("BDDELEND","BDDELEND"))
Wait(3)
DisplayStringHead(Myself,44626)
AddexperienceParty(500)
AddJournalEntry(55838,QUEST_DONE)
SetGlobal("bd_delenda_enteredroom","BD0108",3)
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 28.4
  SAY #44627 /* ~Не думай, что можешь меня очаровать. С такими, как ты, я уже имела дело.~ */
  IF ~~ THEN REPLY #44628 /* ~Очаровать вас, миледи? Я просто хотел взглянуть на ваше изысканное лицо. Вы меня осчастливили.~ */ GOTO 38
  IF ~~ THEN REPLY #44629 /* ~Что ж, мне пора идти.~ */ GOTO 30
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #44630 /* ~Это благословение и проклятие, моя красота. Если хочешь, можешь задержаться на минутку-другую.~ */
  IF ~~ THEN REPLY #44631 /* ~Хотел бы я остаться навсегда и смотреть в ваши глаза. Моё сердце испытывает боль при одной мысли, что мне надо оставить вас.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #44632 /* ~Таких прекрасных слов я давно не слышала. Ты мог бы остаться навсегда...~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #44633 /* ~Возможно, я возьму свои слова обратно. Это ожерелье, которое вы носите - могу я его одолжить? Я выгравирую вам на нём любовную поэму.~ */ GOTO 40
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #44633 /* ~Возможно, я возьму свои слова обратно. Это ожерелье, которое вы носите - могу я его одолжить? Я выгравирую вам на нём любовную поэму.~ */ GOTO 35
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #44634 /* ~Бери его, дорогой. Верни его со словами любви на нём.~ */
  IF ~~ THEN DO ~AddJournalEntry(55838,QUEST_DONE)
SetGlobal("bd_delenda_enteredroom","BD0108",3)
SetGlobal("bd_delenda_conned","BD0108",1)
AddexperienceParty(500)
GiveItem("AMUL12",Player1)
~ EXIT
END

IF ~  Global("bd_delenda_enteredroom","BD0108",2)
~ THEN BEGIN 41 // from:
  SAY #44647 /* ~Я дважды предупреждала тебя не беспокоить меня. Больше я не буду этого делать.~ */
  IF ~~ THEN REPLY #44648 /* ~Честно говоря, это просто недоразумение. Все эти комнаты выглядят одинаково.~ */ DO ~SetGlobal("bd_delenda_enteredroom","BD0108",3)
~ GOTO 42
  IF ~~ THEN REPLY #44649 /* ~Успокойся. Лучше выпей вина.~ */ DO ~SetGlobal("bd_delenda_enteredroom","BD0108",3)
~ GOTO 42
  IF ~~ THEN REPLY #44650 /* ~Я бы на твоём месте дважды подумал, прежде чем угрожать мне.~ */ DO ~SetGlobal("bd_delenda_enteredroom","BD0108",3)
~ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0 41.1 41.2
  SAY #44615 /* ~БАРТЛБИ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",1)
CreateCreature("bdbartle",[711.362],NE)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from:
  SAY #44655 /* ~Ты вроде как мой телохранитель, Бартлби. Выполняй свою работу! Этот ХУЛИГАН отказывается уходить.~ */
  IF ~~ THEN REPLY #44656 /* ~Мне очень жаль, что я вас расстроил. Я ухожу.~ */ EXTERN ~BDBARTLE~ 3
  IF ~~ THEN REPLY #44658 /* ~Я тут уже и так закончил.~ */ EXTERN ~BDBARTLE~ 3
  IF ~  CheckStatGT(Player1,17,STR)
~ THEN REPLY #44657 /* ~Куда хочу, туда иду. Вставать у меня на пути - на свой страх и риск.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,18,STR)
~ THEN REPLY #44657 /* ~Куда хочу, туда иду. Вставать у меня на пути - на свой страх и риск.~ */ EXTERN ~BDBARTLE~ 7
END

IF ~~ THEN BEGIN 44 // from: 43.2
  SAY #44668 /* ~Чего ты ждёшь, Бартлби? Нападай!~ */
  IF ~~ THEN EXTERN ~BDBARTLE~ 6
END

IF ~  GlobalGT("bd_delenda_bartleby","BD0108",1)
~ THEN BEGIN 45 // from:
  SAY #46432 /* ~Бартлеби! Возьмись за дело!~ */
  IF ~~ THEN EXIT
  IF ~  Allegiance("BDBARTLE",NEUTRAL)
Global("bd_delenda_bartleby","BD0108",2)
~ THEN EXTERN ~BDBARTLE~ 7
END

IF ~  Class(Player1,BARD_ALL)
Global("bd_delenda_conned","BD0108",1)
~ THEN BEGIN 46 // from:
  SAY #44672 /* ~Любовь моя, для меня пытка видеть твоё лицо и понимать, что мы не сможем быть вместе.~ */
  IF ~~ THEN EXIT
END

IF ~  Class(Player1,MAGE_ALL)
Global("bd_delenda_conned","BD0108",1)
~ THEN BEGIN 47 // from:
  SAY #44673 /* ~Я чувствую, что магия работает!~ */
  IF ~~ THEN EXIT
END
