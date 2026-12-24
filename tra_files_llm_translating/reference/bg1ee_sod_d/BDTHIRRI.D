// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHIRRI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHIRRI~

IF ~  GlobalLT("bd_208_status","global",2)
GlobalLT("bd_bridgefort_plot","global",9)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 0 // from:
  SAY #46575 /* ~Простите, что отвлекаю вас, милорд. Я и мой коллега иногда позволяем своему энтузиазму выйти из под контроля.~ */
  IF ~~ THEN DO ~SetGlobal("bd_208_status","global",2)
SetGlobal("bd_208","myarea",2)
~ EXTERN ~BDELANDR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46594 /* ~Мы постараемся сделать это.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd208_finish_ot","bd2000",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46598 /* ~Уинан Гесс хороший человек. Он не даёт случиться худшему.~ */
  IF ~  Global("bd_wynan_plot","global",0)
~ THEN REPLY #46599 /* ~Уинан Гесс?~ */ EXTERN ~BDELANDR~ 5
  IF ~~ THEN REPLY #46600 /* ~Надеюсь, вы правы.~ */ EXTERN ~BDELANDR~ 8
  IF ~  Global("BD2100GL","GLOBAL",2)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46601 /* ~Если бы это было так. Вы не чувствуете тонкого упадка, как в здоровье, так и в моральном духе? Освободительный поход отправил зачарованный камень в форт. Отрицательное энергетическое поле медленно убивает всё вокруг нас.~ */ EXTERN ~BDDYNAHJ~ 54
  IF ~  Global("BD2100GL","GLOBAL",2)
!IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46601 /* ~Если бы это было так. Вы не чувствуете тонкого упадка, как в здоровье, так и в моральном духе? Освободительный поход отправил зачарованный камень в форт. Отрицательное энергетическое поле медленно убивает всё вокруг нас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.3
  SAY #46602 /* ~Теперь, когда вы упомянули об этом, я думаю, это просто вопрос усталости. ~ */
  IF ~~ THEN EXTERN ~BDELANDR~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46619 /* ~Пожалуйста, успокойте Эландро. Сильные эмоции иногда могут привлечь злых существ, а нам тут и так хватает угроз в данный момент. ~ */
  IF ~~ THEN DO ~AddJournalEntry(61741,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46630 /* ~Прошу, Эландро, не начинай это снова. Подумай о зельях невидимости или летучих алхимических реакциях. Слишком много страха и отчаяния может вызвать нежелательных существ, особенно ночью.~ */
  IF ~~ THEN DO ~AddJournalEntry(61741,QUEST)
~ EXTERN ~BDELANDR~ 9
END

IF ~  GlobalGT("bd_208_status","global",1)
!Global("bd_208_status","global",5)
OR(2)
!Exists("bdfeyr")
Dead("bdfeyr")
GlobalLT("bd_bridgefort_plot","global",9)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 6 // from:
  SAY #46633 /* ~Ах, да. Что я могу сделать для тебя?~ */
  IF ~~ THEN REPLY #46634 /* ~Расскажи мне свою историю. Как ты оказался здесь?~ */ GOTO 14
  IF ~  Global("BD_SDD208a_STORE","GLOBAL",0)
~ THEN REPLY #46635 /* ~Я слышал, вы обсуждали алхимию прежде, разве нет? У вас есть в продаже другие зелья?~ */ DO ~SetGlobal("BD_SDD208a_STORE","GLOBAL",1)
~ GOTO 7
  IF ~  Global("BD_SDD208a_STORE","GLOBAL",1)
~ THEN REPLY #46636 /* ~Покажи, какие у тебя есть зелья.~ */ GOTO 8
  IF ~  !Dead("bdfeyr")
Global("bd_208_calmed","bd2000",0)
Global("bd_sdd208a_spoke_about_elandro","global",0)
~ THEN REPLY #46637 /* ~Я беспокоюсь о твоем друге.~ */ DO ~SetGlobal("bd_sdd208a_spoke_about_elandro","global",1)
~ GOTO 9
  IF ~~ THEN REPLY #46638 /* ~Ты ничего не можешь для меня сделать, пока по крайней мере. Если это изменится, ты скоро об этом узнаешь.~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 6.1 26.1
  SAY #46639 /* ~Если мы позволим прекратить торговлю, то Освободительный поход победил.~ */
  IF ~~ THEN DO ~StartStore("bdthirri",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2 15.2 26.2
  SAY #46640 /* ~Конечно, конечно. Взгляните, посмотрите, что вам нравится.~ */
  IF ~~ THEN DO ~StartStore("bdthirri",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.3
  SAY #46641 /* ~Кто, Эландро? Я знаю этого человека, но называть его другом... слишком громко сказано. Он очень взвинчен и безрассуден... Ужасное сочетание в любом, кто имеет дело с магической энергией.~ */
  IF ~~ THEN REPLY #46642 /* ~Он на грани, и я боюсь, что он переступит её. Ты можешь что-нибудь сделать, чтобы успокоить его? Я боюсь, что он может что-то сделать с собой или с другими.~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #46643 /* ~Думаешь, он может быть опасен?~ */ EXTERN ~BDCORWIJ~ 52
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #46643 /* ~Думаешь, он может быть опасен?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #46644 /* ~Он представляет угрозу безопасности? Будет ли нам безопаснее его ликвидировать?~ */ EXTERN ~BDDORNJ~ 5
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #46644 /* ~Он представляет угрозу безопасности? Будет ли нам безопаснее его ликвидировать?~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.2 12.0
  SAY #46647 /* ~Я пытался убедить его расслабиться и немного поспать, но он непреклонен в своем отказе. Я беспокоюсь, что его усиливающийся страх может привлечь нежелательных сущностей. Ты можешь поговорить с ним сегодня вечером? В темноте его страхи могут проявиться. Если они этого не сделают, по крайней мере, мы будем знать, что мы в безопасности.~ */
  IF ~~ THEN DO ~AddJournalEntry(61743,QUEST)
~ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 6.4 26.3
  SAY #46648 /* ~Достаточно справедливо. Я просто вернусь к своей работе. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.4
  SAY #46652 /* ~Я бы не называл его угрозой. Ему надо просто расслабиться.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #46653 /* ~Если больше ничего нет, то я пожалуй вернусь к своей работе. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.0 26.0
  SAY #46654 /* ~Я расскажу тебе, если ты хочешь, но это длинная история, и я не бард.~ */
  IF ~~ THEN GOTO 15
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 61
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #46660 /* ~Я алхимик по профессии... ну, одна из моих профессий. Я продавец тоже, зелья и другие вещи. Хотя я боюсь, что из меня выйдет гораздо лучший алхимик, чем торговец.~ */
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46661 /* ~Я понимаю. Пожалуйста продолжай.~ */ EXTERN ~BDSAFANJ~ 62
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46661 /* ~Я понимаю. Пожалуйста продолжай.~ */ GOTO 18
  IF ~~ THEN REPLY #59961 /* ~Торговец, говоришь? Могу я взглянуть на твои товары?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #46662 /* ~Хорошо, что ты это понимаешь. Признание ограничений - видимо, этим навыком обладают не многие в наши дни.~ */ EXTERN ~BDBAELOJ~ 17
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #46662 /* ~Хорошо, что ты это понимаешь. Признание ограничений - видимо, этим навыком обладают не многие в наши дни.~ */ GOTO 18
  IF ~~ THEN REPLY #46663 /* ~Мне уже скучно. Не утруждайся закончить свою историю.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.5 20.1
  SAY #46664 /* ~Ты не можешь сказать, что я тебя не предупреждал. Что ж, мне лучше вернуться к работе. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #46669 /* ~Эм, на чем я остановился? Ах, точно.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 15.1 15.4 17.0
  SAY #46670 /* ~До того, как я пришёл сюда, я был в деревне Соубар, где приобрёл коллекцию полезных и очень ценных зелий - большинство были потрачены впустую на Освободительный поход, к сожалению. Я встретил Эландро по дороге. Мы путешествовали вместе некоторое время, я намеревался в конечном итоге пойти на север в Вотердип, он на юг в Даггерфорд.~ */
  IF ~~ THEN GOTO 19
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 9
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #46672 /* ~Мы почти перешли через Боарэскир, когда Освободительный поход настиг нас, требуя все наши вещи. Эландро потерял почти всё. Благодаря удаче и прозорливости, я сохранил большую часть своих.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #46673 /* ~Думаю, остальное достаточно очевидно. Мы укрылись здесь, где мы ожидаем окончания осады.~ */
  IF ~~ THEN REPLY #46674 /* ~Спасибо, что уделил мне несколько минут. Я ценю это.~ */ GOTO 21
  IF ~~ THEN REPLY #46675 /* ~Ты был прав — ты не бард.~ */ GOTO 16
  IF ~~ THEN REPLY #46676 /* ~Теперь, когда я здесь, вам не придется долго ждать.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #46677 /* ~Мне было очень приятно. Если больше ничего нет, я должен вернуться к работе. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.2
  SAY #46678 /* ~Надеюсь, ты прав. Ну, если больше ничего нет, мне действительно нужно вернуться к работе. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #52702 /* ~Мы сделаем всё возможное, чтобы следовать твоему совету, <CHARNAME>. Содействуя друг другу, мы сможем предотвратить другое проявление.~ */
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDTHARAN~ 5
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 56
END

IF ~~ THEN BEGIN 24 // from:
  SAY #46733 /* ~Я могу пожертвовать парочку. Боги знают, что ты их заслужил.~ */
  IF ~~ THEN DO ~GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
~ EXTERN ~BDTHARAN~ 5
END

IF ~~ THEN BEGIN 25 // from:
  SAY #52703 /* ~Спасибо за помощь. Без тебя, этот фейр пронёсся бы вихрем по крепости. Я сделаю всё, что в моих силах, чтобы всех успокоить.~ */
  IF ~~ THEN EXTERN ~BDTHARAN~ 5
END

IF ~  Global("bd_208_status","global",5)
~ THEN BEGIN 26 // from:
  SAY #56487 /* ~Ах, убийца страха. Что я могу для тебя сделать?~ */
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #56488 /* ~Расскажи мне свою историю. Как ты попал сюда?~ */ GOTO 14
  IF ~  Global("bd_208_asked_potions","locals",0)
~ THEN REPLY #56489 /* ~Я слышал, как вы обсуждали алхимию ранее, так ведь? У тебя есть зелья на продажу?~ */ DO ~SetGlobal("bd_208_asked_potions","locals",1)
~ GOTO 7
  IF ~  Global("bd_208_asked_potions","locals",1)
~ THEN REPLY #56490 /* ~Дай мне взглянуть, какие у тебя есть зелья на продажу.~ */ GOTO 8
  IF ~~ THEN REPLY #56491 /* ~Ты ничего не можешь сделать для меня, по крайней мере сейчас. Если это изменится, ты скоро об этом узнаешь.~ */ GOTO 11
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 27 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 28 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 29 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 30 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 31 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 32 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 33 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 34 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 35 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END
