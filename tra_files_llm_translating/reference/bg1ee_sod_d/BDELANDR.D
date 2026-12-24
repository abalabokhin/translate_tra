// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDELANDR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDELANDR~

IF ~  GlobalLT("bd_208_status","global",2)
GlobalLT("bd_bridgefort_plot","global",9)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 0 // from:
  SAY #46576 /* ~Приветствую. Я Эландро, а это Тиррим. Мы просто обсуждали... это не имеет значения. Обычное дело для тех, кто не интересуется тайным искусством.~ */
  IF ~~ THEN REPLY #46577 /* ~Это не преступление - быть увлеченным своим делом. Моё имя <CHARNAME>.~ */ DO ~SetGlobal("bd_208_status","global",2)
~ GOTO 3
  IF ~  OR(2)
Class(Player1,MAGE_ALL)
Class(Player1,SORCERER)
~ THEN REPLY #46579 /* ~Как скажешь. Но всё же я думаю, ты прав... Вылить зелье невидимости на камень элната — это плохая идея. Взрывоопасно плохая идея.~ */ DO ~SetGlobal("bd_208_status","global",2)
~ GOTO 1
  IF ~~ THEN REPLY #46580 /* ~Нет, прошу, продолжай. Мне интересно. Я <CHARNAME>, кстати.~ */ DO ~SetGlobal("bd_208_status","global",2)
~ GOTO 2
  IF ~~ THEN REPLY #46581 /* ~У меня нет на это времени. На будущее, держись от меня подальше.~ */ DO ~SetGlobal("bd_208_status","global",2)
~ EXTERN ~BDTHIRRI~ 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #46582 /* ~Если бы каждый маг чувствовал себя так же, как вы двое, мы бы вообще никогда не открыли «волны».~ */
  IF ~~ THEN GOTO 2
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDEDWINJ~ 32
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #46584 /* ~У меня нет ни зелья невидимости, ни камня эльната, так что это чисто академический интерес. Но не обращайте на это внимания.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0
  SAY #46589 /* ~Можете ли вы рассказать нам что-то о том, что происходит за этими стенами?~ */
  IF ~~ THEN REPLY #46590 /* ~Освободительный поход Каэлар сеет хаос на Побережье Меча. Мост Прибрежного Пути разрушен. Некоторые боятся, что она сделает то же самое с мостом Боарескира.~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46591 /* ~Только то, что в них тебе лучше, чем за их пределами, если только ты не хочешь поклясться в верности Сияющей Леди.~ */ EXTERN ~BDSAFANJ~ 60
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46591 /* ~Только то, что в них тебе лучше, чем за их пределами, если только ты не хочешь поклясться в верности Сияющей Леди.~ */ GOTO 8
  IF ~~ THEN REPLY #46592 /* ~Хорошего мало.~ */ GOTO 8
  IF ~~ THEN REPLY #46593 /* ~Меня мало волнует политика.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.4
  SAY #46597 /* ~Я с тобой, друг. Меня больше беспокоит, что нас ждет, если Освободительный поход пробьёт нашу оборону.~ */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46620 /* ~Самый могущественный маг Бриджфорта, боги помогают нам. Он поддерживает подопечных, которые не дают Освободительному походу стереть нас с карты, но он старик. Боюсь, он больше не сможет поддерживать щиты. Если его концентрация упадет хоть на мгновение, мы все обречены.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #46627 /* ~Все наши жизни в засохших когтях этого дурачка... Мы обречены. Вот и все. Что, черт возьми, мы теперь будем делать? Что мы будем делать?~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN EXTERN ~BDTHIRRI~ 4
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46628 /* ~Я не спал пять ночей. Освободительный поход захватит нас и убьет, или еще хуже. Мы обречены. Обречены!~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN EXTERN ~BDTHIRRI~ 4
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0 3.2 3.3
  SAY #46629 /* ~Мы здесь в ловушке.~ */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #46631 /* ~Какой в этом смысл, Тиррим? Какой в этом смысл? Я в своём уме. Я больше не могу терпеть. Я не спал пять ночей. Освободительный поход захватит нас и убьёт, или ещё хуже. Мы обречены. Обречены!~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN EXTERN ~BDTHIRRI~ 4
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~  Global("bd_208_status","global",2)
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 10 // from:
  SAY #46679 /* ~А, что? Ох. Простите меня. Я просто...~ */
  IF ~  Global("bd_208_calmed","bd2000",1)
~ THEN GOTO 11
  IF ~  !Global("bd_208_calmed","bd2000",1)
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #51894 /* ~Я просто практикуюсь над тем, что ты мне сказал. Признание. Адаптирование. Это... это иногда помогает. Прости, мне нужно сосредоточиться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #46680 /* ~Мне сейчас так страшно. Я думал, что знаю, что такое страх. Я думал, что смогу справиться с ним, но Освободительный поход, и быть запертым здесь, в этом месте...~ */
  IF ~~ THEN GOTO 13
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 53
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #46682 /* ~Я не знаю, что делать. Я не знаю, что делать!~ */
  IF ~  Alignment(Player1,MASK_GOOD)
OR(3)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
Class(Player1,MONK)
~ THEN REPLY #46683 /* ~Не наказывай себя за свой страх. Признай его, прими его, научись жить с ним. Это не уничтожит тебя. Это сделает тебя сильнее.~ */ GOTO 14
  IF ~  !Alignment(Player1,MASK_GOOD)
OR(3)
Class(Player1,CLERIC_ALL)
Kit(Player1,Blackguard)
Class(Player1,MONK)
~ THEN REPLY #51895 /* ~Страх порождает слабость. Признай свой страх. Прими его, но не поддавайся ему. Ты должен быть сильнее тьмы.~ */ GOTO 14
  IF ~  !Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
!Class(Player1,MONK)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #46684 /* ~То, что ты испытываешь - не является редкостью. Признай свой страх. Прими егоо и научись жить с ним. Это не уничтожит тебя. Это сделает тебя сильнее.~ */ GOTO 14
  IF ~  !Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
!Class(Player1,MONK)
!CheckStatGT(Player1,13,CHR)
!TimeOfDay(NIGHT)
~ THEN REPLY #46684 /* ~То, что ты испытываешь - не является редкостью. Признай свой страх. Прими егоо и научись жить с ним. Это не уничтожит тебя. Это сделает тебя сильнее.~ */ GOTO 14
  IF ~  !Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
!Class(Player1,MONK)
!CheckStatGT(Player1,13,CHR)
TimeOfDay(NIGHT)
~ THEN REPLY #46684 /* ~То, что ты испытываешь - не является редкостью. Признай свой страх. Прими егоо и научись жить с ним. Это не уничтожит тебя. Это сделает тебя сильнее.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46685 /* ~Ты ничего не можешь сделать, кроме как, опустив голову, помогать тем, чем ты можешь, и ждать того момента, когда это всё закончится.~ */ EXTERN ~BDRASAAJ~ 24
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46685 /* ~Ты ничего не можешь сделать, кроме как, опустив голову, помогать тем, чем ты можешь, и ждать того момента, когда это всё закончится.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #46686 /* ~Твои жалкие всхлипы ничем не помогут. Научись жить со своими сомнениями. Или, если ты этого не можешь, по крайней мере, держи их при себе.~ */ EXTERN ~BDVICONJ~ 10
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #46686 /* ~Твои жалкие всхлипы ничем не помогут. Научись жить со своими сомнениями. Или, если ты этого не можешь, по крайней мере, держи их при себе.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2 13.3
  SAY #46693 /* ~Признай, прими, адаптируйся. Я могу это сделать. Спасибо тебе. Береги себя.~ */
  IF ~~ THEN DO ~AddexperienceParty(6000)
AddJournalEntry(61746,QUEST_DONE)
SetGlobal("bd_208_calmed","bd2000",1)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.4
  SAY #46694 /* ~Это не делает меня сильнее! Они собираются убить нас всех! Они собираются убить нас!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.6 13.8
  SAY #46695 /* ~Тебе легко говорить.~ */
  IF ~~ THEN REPLY #46696 /* ~Это не так. Тем не менее, это то, что ты должен сделать, если ты хочешь выжить.~ */ GOTO 19
  IF ~~ THEN REPLY #46697 /* ~Я очень опытный оратор. Но это не делает меня менее правдивым.~ */ GOTO 19
  IF ~~ THEN REPLY #46698 /* ~Не говори мне, что легко. Ты ничего не знаешь о том, что я пережил.~ */ GOTO 19
END

IF ~  Global("bd_208_status","global",3)
GlobalLT("bd_bridgefort_plot","global",9)
~ THEN BEGIN 17 // from:
  SAY #50828 /* ~Что, дьявол, это такое?~ */
  IF ~~ THEN REPLY #46699 /* ~Вернись! Я разберусь с этим.~ */ DO ~EndCutSceneMode()
SetGlobal("bd_208_status","global",4)
~ GOTO 18
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #46700 /* ~Фэйр! Мистическая энергия, обволакивающая Бриджфорт взаимодействующая с тревогами находящегося внутри него народа!~ */ DO ~EndCutSceneMode()
SetGlobal("bd_208_status","global",4)
~ GOTO 18
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46701 /* ~Это проблема. К сожалению, это, кажется, моя проблема...~ */ DO ~EndCutSceneMode()
SetGlobal("bd_208_status","global",4)
~ EXTERN ~BDDYNAHJ~ 55
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #46701 /* ~Это проблема. К сожалению, это, кажется, моя проблема...~ */ DO ~EndCutSceneMode()
SetGlobal("bd_208_status","global",4)
~ GOTO 18
  IF ~~ THEN REPLY #46702 /* ~Ничего хорошего, я могу сказать тебе это точно.~ */ DO ~EndCutSceneMode()
SetGlobal("bd_208_status","global",4)
~ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1 17.3 17.4
  SAY #46706 /* ~Не позволяй этому убить меня! Пожалуйста, я не хочу умирать!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_208_calmed","bd2000",0)
~ THEN DO ~SetGlobal("bd_no_combat","locals",2)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0 16.1 16.2
  SAY #46707 /* ~Ты прав. Я сделаю всё, что смогу.~ */
  IF ~  !TimeOfDay(NIGHT)
~ THEN GOTO 20
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #46708 /* ~Я тебе очень благодарен. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #46724 /* ~Сохранять спокойствие? Ты с ума сошёл? Освободители пытаются убить нас за стенами, эти... эти твари пытаются убить нас внутри них! И ты хочешь, чтобы мы сохраняли спокойствие?~ */
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDTHARAN~ 7
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 8
END

IF ~~ THEN BEGIN 22 // from:
  SAY #46726 /* ~...Я спокоен....~ */
  IF ~~ THEN EXTERN ~BDTHARAN~ 8
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46727 /* ~Как мы должны сосредоточиться на чем-то? А? Освободители пытаются убить нас за стенами, эти ТВАРИ пытаются убить нас внутри них! И ты хочешь, чтобы мы сосредоточились? Как? Как? Просто скажи мне это!~ */
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDTHARAN~ 8
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 8
END

IF ~  Global("bd_208_status","global",5)
~ THEN BEGIN 24 // from:
  SAY #51896 /* ~Ах, ага. Это снова ты. Р-рад тебя видеть.~ */
  IF ~  Global("bd_208_calmed","bd2000",1)
~ THEN REPLY #51897 /* ~Как дела, Эландро?~ */ GOTO 25
  IF ~  !Global("bd_208_calmed","bd2000",1)
~ THEN REPLY #51897 /* ~Как дела, Эландро?~ */ GOTO 26
  IF ~~ THEN REPLY #51898 /* ~Просто проходил мимо. Береги себя.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #51899 /* ~Достаточно хорошо. Я помню, что ты сказал мне. Прими... адаптирование... и так далее. Я думаю, что это помогает.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #51900 /* ~Как ты думаешь? Я просто надеюсь, что если появится ещё одна из этих тварей, стража будет готова к этому.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.2
  SAY #51901 /* ~Ходи этим путём в любое время. Мне не помешала бы твоя компания. Никогда не знаешь, что может выскочить из ниоткуда...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 28 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 29 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 30 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 31 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 32 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 33 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 34 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 35 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 36 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END
