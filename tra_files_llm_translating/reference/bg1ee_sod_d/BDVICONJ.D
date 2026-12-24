// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVICONJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVICONJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #45931 /* ~Будь осторожен, ваэл. Твоя попытка подавить сомнения мала, но воодушевительна.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57752 /* ~Придержи свой язык, ты болтливый ниргон!~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58177 /* ~Мы, как менее приятные элементы, ценим твою терпимость.~ [BD58177] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 24
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN EXTERN ~BDRASAAJ~ 6
END

IF ~~ THEN BEGIN 3 // from:
  SAY #42047 /* ~Ты думаешь, что распоряжаешься мною, Пфауг? Может быть, ты еще глупее, чем я думала?~ [BD42047] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 11
END

IF ~~ THEN BEGIN 4 // from:
  SAY #42049 /* ~Убирайся. Я не хочу иметь ничего общего с тобой.~ [BD42049] */
  IF ~~ THEN DO ~ActionOverride("bdpfaug",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #42111 /* ~Мы позволим этой ведьме из Пламенного Кулака сопровождать нас? С таким же успехом можно просто прокричать о наших недостатках.~ [BD42111] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 13
END

IF ~~ THEN BEGIN 6 // from:
  SAY #42265 /* ~Четыре Красных Волшебника? Я едва могу вытерпеть одного.~ [BD42265] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 49
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 48
END

IF ~~ THEN BEGIN 7 // from:
  SAY #42267 /* ~Я едва знаю волшебника, но даже бы у меня хватает ума не предполагать такое.~ [BD42267] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 54
END

IF ~~ THEN BEGIN 8 // from:
  SAY #35753 /* ~Монетами тебя не купишь, <CHARNAME>. Я достаточно хорошо тебя знаю.~ [BD35753] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 38
END

IF ~~ THEN BEGIN 9 // from:
  SAY #46671 /* ~Я был в Дагерфорде. Это было... неприятно.~ */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 19
END

IF ~~ THEN BEGIN 10 // from:
  SAY #46691 /* ~Было бы разумнее опасаться того, что находится в этих стенах, а не за ними.~ [BD46691] */
  IF ~  !TimeOfDay(NIGHT)
~ THEN EXTERN ~BDELANDR~ 19
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 63
END

IF ~~ THEN BEGIN 11 // from:
  SAY #49507 /* ~Ты не можешь всерьёз рассчитывать, что я буду тратить энергию, чтобы вылечить этих кляч.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 5
END

IF ~~ THEN BEGIN 12 // from:
  SAY #49508 /* ~Возможно, даже найдётся один, который готов потратить своё время и энергию, чтобы исцелить пару болезненных кляч.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 5
END

IF ~~ THEN BEGIN 13 // from:
  SAY #49667 /* ~Шар упаси... ты на самом деле впал в краску, сын Селуны?~ [BD49667] */
  IF ~~ THEN EXTERN ~BDRASAAJ~ 28
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 2
END

IF ~~ THEN BEGIN 14 // from:
  SAY #50818 /* ~Я никогда не ела курицу, покинув Андердарк. Она очень похожа на каратрицу.~ [BD50818] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 5
END

IF ~~ THEN BEGIN 15 // from:
  SAY #47484 /* ~Что бы это ни было, нас это не касается.~ [BD47484] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 4
END

IF ~~ THEN BEGIN 16 // from:
  SAY #47792 /* ~Мои глаза меня обманывают? Ты правда флиртуешь с этим существом, <CHARNAME>?~ [BD47792] */
  IF ~~ THEN EXTERN ~BDDAMARR~ 14
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 78
END

IF ~~ THEN BEGIN 17 // from:
  SAY #52380 /* ~С чего начать?~ [BD52380] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 81
END

IF ~~ THEN BEGIN 18 // from:
  SAY #40067 /* ~Я тебе верю.~ [BD40067] */
  IF ~~ THEN EXTERN ~BDBSENT1~ 4
END

IF ~~ THEN BEGIN 19 // from:
  SAY #64034 /* ~Эта женщина присутствовала, когда Баал был убит Цириком. Слуги Тёмного Солнца, должно быть, заключили её в тюрьму много лет назад.~ [BD64034] */
  IF ~~ THEN EXTERN ~BDMADELE~ 2
END

IF ~~ THEN BEGIN 20 // from:
  SAY #42755 /* ~Они поплатятся за свою ересь, сначала кровью, потом своими душами.~ [BD42755] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #36599 /* ~Мне кажется, это не значит то, о чём ты думаешь.~ [BD36599] */
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN EXIT
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 14
END

IF ~~ THEN BEGIN 22 // from:
  SAY #36599 /* ~Мне кажется, это не значит то, о чём ты думаешь.~ [BD36599] */
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN EXIT
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 15
END

IF ~~ THEN BEGIN 23 // from:
  SAY #51524 /* ~Боги не всегда кричат в верующее ухо. Иногда они шепчут.~ [BD51524] */
  IF ~~ THEN EXTERN ~BDKJARVA~ 6
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 29
END

IF ~~ THEN BEGIN 24 // from:
  SAY #51526 /* ~Боги не всегда кричат в верующие уши. Иногда они шепчут.~ [BD51526] */
  IF ~~ THEN EXTERN ~BDKJARVA~ 5
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 222
END

IF ~~ THEN BEGIN 25 // from:
  SAY #57991 /* ~Решение проблем словами требует больше ума, чем решение проблем кулаками.~ [BD57991] */
  IF ~~ THEN EXTERN ~BDKHALID~ 62
END

IF ~~ THEN BEGIN 26 // from:
  SAY #37489 /* ~Хватит подлизываться, <CHARNAME>. Этот идиот должен благодарить тебя, а не наоборот.~ [BD37489] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 14
END

IF ~~ THEN BEGIN 27 // from:
  SAY #41247 /* ~Еще раз вниз в Андердарк. Будет странно возвращаться.~ [BD41247] */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 85
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDMURS~ 32
END

IF ~~ THEN BEGIN 28 // from:
  SAY #41728 /* ~Шапур. Давно не виделись.~ [BD41728] */
  IF ~~ THEN REPLY #41729 /* ~Вы друг друга знаете?~ */ DO ~SetGlobal("bd_sdd318_viconia_shapur","locals",1)
~ EXTERN ~BDSHAPUR~ 3
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #41730 /* ~Разве это не прекрасно? Давно разлученные подруги дроу случайно воссоединились в пещерах под Драконьем Копьем. Аж слезы наворачиваются.~ */ DO ~SetGlobal("bd_sdd318_viconia_shapur","locals",1)
~ EXTERN ~BDVOGHIJ~ 16
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #41730 /* ~Разве это не прекрасно? Давно разлученные подруги дроу случайно воссоединились в пещерах под Драконьем Копьем. Аж слезы наворачиваются.~ */ DO ~SetGlobal("bd_sdd318_viconia_shapur","locals",1)
~ EXTERN ~BDSHAPUR~ 3
  IF ~~ THEN REPLY #41731 /* ~Если ты знаешь эту женщину, Викония, то скажи ей, чтобы не стояла у нас на дороге.~ */ DO ~SetGlobal("bd_sdd318_viconia_shapur","locals",1)
~ EXTERN ~BDSHAPUR~ 3
END

IF ~~ THEN BEGIN 29 // from:
  SAY #41737 /* ~<CHARNAME>, не нужно. Ты только сделаешь хуже.~ [BD41737] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 4
END

IF ~~ THEN BEGIN 30 // from:
  SAY #41744 /* ~Ты пришла сюда не для спора о теологии, Шапур. Расскажи, зачем ты забралась так далеко от Андердарка.~ [BD41744] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 6
END

IF ~~ THEN BEGIN 31 // from:
  SAY #40333 /* ~Возможно, но я не вижу никаких веских причин. Ну, хорошо, позвольте взглянуть...~ [BD40333] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #40364 /* ~Да, это точно смертельный яд. У меня нет заклинания или припарки, чтобы помочь ему. Здесь требуется больше знаний, чем у меня.~ [BD40364] */
  IF ~~ THEN EXTERN ~BDPCRUS~ 6
END

IF ~~ THEN BEGIN 33 // from:
  SAY #66047 /* ~Правду говорят. Поверхность - не место для молодого дроу. Там вы не найдёте ничего, кроме гибели.~ [BD66047] */
  IF ~~ THEN EXTERN ~BDUMAR~ 4
END

IF ~~ THEN BEGIN 34 // from:
  SAY #41855 /* ~Я тоже решила покинуть Андердарк. Это далось нелегко.~ [BD41855] */
  IF ~~ THEN EXTERN ~BDKAELET~ 6
END

IF ~~ THEN BEGIN 35 // from:
  SAY #41857 /* ~Да, но заплатила высокую цену. В одно мгновение я потеряла семью и друзей. Мое прошлое, моя связь с моим народом исчезли.~ [BD41857] */
  IF ~~ THEN EXTERN ~BDUMAR~ 7
END

IF ~~ THEN BEGIN 36 // from:
  SAY #41859 /* ~Не сразу. Но меня до сих пор считают незваной гостьей на солнечном свете. Злобной дроу нельзя доверять. Я изгой и под землей и на поверхности.~ [BD41859] */
  IF ~~ THEN EXTERN ~BDKAELET~ 7
END

IF ~~ THEN BEGIN 37 // from:
  SAY #66068 /* ~Я надеюсь, они осознают правду вовремя, чтобы спасти их, конечно.~ [BD66068] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 30
END

IF ~~ THEN BEGIN 38 // from:
  SAY #49151 /* ~Мы должны уйти, сейчас же. Эта женщина носит святой символ Шевараша, охотника на дроу.~ [BD49151] */
  IF ~~ THEN EXTERN ~BDSINDRE~ 3
END

IF ~~ THEN BEGIN 39 // from:
  SAY #43975 /* ~Для освободителей. Пусть лучше они терпят её нытье, чем мы.~ [BD43975] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 37
END

IF ~~ THEN BEGIN 40 // from:
  SAY #37596 /* ~А риввин останутся идиотами.~ [BD37596] */
  IF ~~ THEN EXTERN ~BDBENCE~ 35
END

IF ~~ THEN BEGIN 41 // from:
  SAY #58629 /* ~Ты назвал им своё имя? Ради всего...~ [BD58629] */
  IF ~~ THEN EXTERN ~BDCRUM30~ 2
END

IF ~~ THEN BEGIN 42 // from:
  SAY #44106 /* ~Меня тошнит.~ [BD44106] */
  IF ~~ THEN EXTERN ~BDSKIE~ 52
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 31
END

IF ~~ THEN BEGIN 43 // from:
  SAY #44108 /* ~Меня стало ещё больше тошнить.~ [BD44108] */
  IF ~~ THEN EXTERN ~BDSKIE~ 52
END

IF ~~ THEN BEGIN 44 // from:
  SAY #50421 /* ~Ты позволишь этому троллю просто так взять еду?~ [BD50421] */
  IF ~~ THEN EXTERN ~BDBJARN~ 6
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 98
END

IF ~~ THEN BEGIN 45 // from:
  SAY #38678 /* ~Тьма ждет тебя, леди ссуссун.~ [BD38678] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 41
END

IF ~~ THEN BEGIN 46 // from:
  SAY #45114 /* ~Тени священны для Ночной Певуньи. Я попробую.~ [BD45114] */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #45115 /* ~Это существо насилия, которое стремиться уничтожить живых. Я могу направить его против багбиров, если хочешь.~ [BD45115] */
  IF ~~ THEN REPLY #45116 /* ~Да, пожалуйста.~ */ EXTERN ~BDSHADOW~ 4
  IF ~~ THEN REPLY #61793 /* ~Удобно. Да, спишем это на багбиров.~ */ EXTERN ~BDSHADOW~ 4
  IF ~~ THEN REPLY #45117 /* ~Нет, я сам убью это нечто.~ */ EXTERN ~BDSHADOW~ 3
END

IF ~~ THEN BEGIN 48 // from:
  SAY #62397 /* ~Ты и разведданные. Нет, я не понимаю.~ [BD62397] */
  IF ~~ THEN EXTERN ~BDSKIE~ 55
END

IF ~~ THEN BEGIN 49 // from:
  SAY #62270 /* ~Будь оптимистом, <CHARNAME>.~ [BD62270] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #38528 /* ~Вы уверены, капитан? Я считаю, нам нужно держаться от этого портала как можно дальше.~ */
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDDELANC~ 76
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 34
END

IF ~~ THEN BEGIN 51 // from:
  SAY #38757 /* ~Из огня да в... СЮДА. Отлично, <CHARNAME>, просто ОТЛИЧНО!~ [BD38757] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39827 /* ~Я не чей-то там приз. Считай тебе повезло, что я не принимаю в этом участия. Вы оба.~ [BD39827] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 58
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 59
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 60
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 61
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 53 // from:
  SAY #38997 /* ~А мне совсем не жалко.~ [BD38997] */
  IF ~~ THEN EXTERN ~BDRASAAJ~ 45
END

IF ~~ THEN BEGIN 54 // from:
  SAY #39014 /* ~Шар заберет твою душу, предате<PRO_SONDAUGHTER>!~ [BD39014] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 55 // from:
  SAY #39082 /* ~Ты поставил<PRO_HIMHER> мою жизнь на кон, предате<PRO_SONDAUGHTER>? МОЮ жизнь?~ [BD39082] */
  IF ~  !Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39083 /* ~Мне очень жаль, Викония. Сгоряча я поступил<PRO_HIMHER> неправильно по отношению к тебе. Я никогда не прощу себе этого.~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 56
  IF ~  Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39083 /* ~Мне очень жаль, Викония. Сгоряча я поступил<PRO_HIMHER> неправильно по отношению к тебе. Я никогда не прощу себе этого.~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 59
  IF ~  !Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39084 /* ~Ты действительно думала, что я позволю этому дьяволу забрать тебя, Викония? В самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 57
  IF ~  Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39084 /* ~Ты действительно думала, что я позволю этому дьяволу забрать тебя, Викония? В самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 59
  IF ~  !Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39085 /* ~Викония, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 58
  IF ~  Global("bd_thrix_mark_viconia","global",1)
~ THEN REPLY #39085 /* ~Викония, пойми и смирись с мыслью, что незаменимых не бывает. Я пожертвую кем угодно, чтобы достичь своей цели.~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",3)
~ GOTO 59
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #39086 /* ~В этом мы солидарны.~ [BD39086] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from: 55.2
  SAY #39087 /* ~Хорошо, если не так. Пока я приму это за оправдание. Но я не скоро забуду, что тут произошло.~ [BD39087] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from: 55.4
  SAY #39088 /* ~Я запомню это. И тебе стоит знать: я испытываю те же самые чувства по отношению к тебе.~ [BD39088] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 59 // from: 55.1 55.3 55.5
  SAY #69996 /* ~За время, проведённое на поверхности, я научился путешествовать не выделяясь. Я буду скрываться от этого дьявола столько, сколько получится. Если он меня найдёт, я не буду надеяться на твою помощь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from:
  SAY #39227 /* ~Паладин достаточно скоро узнает это сам.~ [BD39227] */
  IF ~~ THEN EXTERN ~BDAUN~ 11
END

IF ~~ THEN BEGIN 61 // from:
  SAY #39240 /* ~Твое понимание очевидного не уступает твоему постоянству, <CHARNAME>.~ [BD39240] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 75
END

IF ~~ THEN BEGIN 62 // from:
  SAY #39329 /* ~Шар благоволит тебе, <CHARNAME>. Не знаю почему.~ [BD39329] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #39396 /* ~Я не подозревала, что это сидит в тебе, <CHARNAME>. Знала, что в тебе что-то есть, но такое? Нет.~ [BD39396] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #40130 /* ~У нас есть дела и поважнее, чем спасать тех, кого перехитрили растения.~ [BD40130] */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 74
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDCHORST~ 0
END

IF ~~ THEN BEGIN 65 // from:
  SAY #48652 /* ~Она священник Темпуса, бога битв. Ей мало от этого толку. Ты завоюешь её уважение через насилие.~ [BD48652] */
  IF ~~ THEN EXTERN ~BDMIZHEN~ 68
END

IF ~~ THEN BEGIN 66 // from:
  SAY #40700 /* ~Такая резня... чистая катриль.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN EXTERN ~BDDORNJ~ 77
END

IF ~~ THEN BEGIN 67 // from:
  SAY #40799 /* ~Даже тебе должно быть это понятно.~ [BD40799] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 222
END

IF ~  Global("bd_ViconiaRomance1","GLOBAL",1)
~ THEN BEGIN 68 // from:
  SAY #53769 /* ~И снова наши судьбы переплетаются. По-видимому, я не могу сделать и шага, не будучи вынужденной выносить компанию наземника.~ [BD53769] */
  IF ~~ THEN REPLY #53770 /* ~Мне хотелось бы надеяться, что моя компания не настолько противна, как ты думаешь.~ */ DO ~SetGlobal("bd_ViconiaRomance1","GLOBAL",2)
~ GOTO 69
  IF ~~ THEN REPLY #53771 /* ~Признай это. Тебе нравится со мной путешествовать. Я забавный!~ */ DO ~SetGlobal("bd_ViconiaRomance1","GLOBAL",2)
~ GOTO 70
  IF ~~ THEN REPLY #53772 /* ~Ты можешь уйти, когда пожелаешь.~ */ DO ~SetGlobal("bd_ViconiaRomance1","GLOBAL",2)
~ GOTO 71
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #53773 /* ~Необходимость твоей компании вот, что выбивает меня из колеи.~ [BD53773] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 68.1
  SAY #53774 /* ~Если бы я жаждала забавы, я бы осталась одна в этой враждебной стране.~ [BD53774] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 71 // from: 68.2
  SAY #53775 /* ~Серьёзно? Ты хочешь сказать, что никакие цепи меня не держут, и это правда. Однако, выбрать свободу, значит обречь себя на смерть.~ [BD53775] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 69.0 70.0 71.0
  SAY #53776 /* ~Жители поверхности, в лучшем случае, опасаются дроу. В худшем случае, они нападают, как только увидят. Хотя я доказала свою верность некоторым, и всё же они мне не доверяют.~ [BD53776] */
  IF ~~ THEN REPLY #53777 /* ~Что привело тебя сюда в первую очередь?~ */ GOTO 73
  IF ~~ THEN REPLY #53778 /* ~Тех, которых я называю союзниками - хорошие, Викония. Они не причинят тебе вреда.~ */ GOTO 76
  IF ~~ THEN REPLY #53779 /* ~Я должен вернуться к своим обязанностям. Прошу извинить меня.~ */ GOTO 80
END

IF ~~ THEN BEGIN 73 // from: 72.0 76.3
  SAY #53780 /* ~Это длинная история. Которую я расскажу тебе в другой раз, если понадобится. Достаточно сказать, что я была вынуждена покинуть своё последнее место пребывания и искать новое место, чтобы осесть.~ [BD53780] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #53781 /* ~Я пришла сюда по своим причинам, но их больше недостаточно, чтобы задерживаться здесь. Я думала... уже не важно, что я думала.~ [BD53781] */
  IF ~~ THEN REPLY #53782 /* ~Ты выглядишь расстроенной.~ */ GOTO 75
  IF ~~ THEN REPLY #53783 /* ~Ты можешь не сомневаться, что тех, которых я называю союзниками, благородны. Они не причинят тебе вреда.~ */ GOTO 76
  IF ~~ THEN REPLY #53784 /* ~Это всё очень интересно, но мне нужно вернуться к своим обязанностям.~ */ GOTO 80
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #53785 /* ~Мужчины думают, что они крутые, когда затаскивают женщину в свою кровать, но они быстро становятся пешками. Я выживаю легче, когда мужчины обслуживают меня.~ [BD53785] */
  IF ~~ THEN REPLY #53786 /* ~Я ценю твой прагматизм. Ты сильная женщина, Викония.~ */ GOTO 81
  IF ~~ THEN REPLY #53787 /* ~Поверить не могу, что ты так легко отказываешь от своего расположения.~ */ GOTO 79
  IF ~~ THEN REPLY #53788 /* ~У этого мужчины есть и другие, которых он должен обслужить в данный момент. Прошу извинить меня.~ */ GOTO 80
END

IF ~~ THEN BEGIN 76 // from: 72.1 74.1
  SAY #53789 /* ~Благородность значит совсем другое для жителей поверхности, чем для меня. Мог бы ты заявить, что тут нет никого, кто считал бы, что пытать и убивать дроу благородно?~ [BD53789] */
  IF ~~ THEN REPLY #53790 /* ~Да, могу. Я верю в этих мужчин и женщин.~ */ GOTO 77
  IF ~~ THEN REPLY #53791 /* ~Полагаю, что нет. Многие из моих сородичей считают дроу монстрами. Надеюсь, ты знаешь, что я нет.~ */ GOTO 78
  IF ~~ THEN REPLY #53792 /* ~Твой народ злой и развращённый. Если мне не нужны были бы твои таланты, я бы не держал тебя рядом.~ */ GOTO 79
  IF ~~ THEN REPLY #53793 /* ~Ты поднимаешь больную тему. Давай поговорим о чём-нибудь другом. Что привело тебя сюда?~ */ GOTO 73
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #53794 /* ~Бедное дитя, такой невинное - здесь, в дикой природе. Следи за тем, чтобы твои поверхностные животные не разорвали тебя на куски.~ [BD53794] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from: 76.1
  SAY #53795 /* ~Я давно научилась выжить сама. Мне легче путешествовать с тобой, поэтому я и здесь. Но я тебе не доверяю, нет. Я не могу.~ [BD53795] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 79 // from: 75.1 76.2
  SAY #53796 /* ~Я вижу, ты ничем не отличаешься от этих остальных жителей поверхности. Я запомню это оскорбление.~ [BD53796] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 80 // from: 72.2 74.2 75.2
  SAY #53797 /* ~Как пожелаешь.~ [BD53797] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 81 // from: 75.0
  SAY #53798 /* ~Я рада, что ты это так видишь. Не так уж часто жители поверхности понимают мышление дроу.~ [BD53798] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ViconiaRomance2","GLOBAL",1)
~ THEN BEGIN 82 // from:
  SAY #53799 /* ~Так много офицеров Пламенного Кулака вокруг. Они навевают неприятные воспоминания.~ [BD53799] */
  IF ~~ THEN REPLY #53800 /* ~Помнишь времена, когда мы встретились?~ */ DO ~SetGlobal("bd_ViconiaRomance2","GLOBAL",2)
~ GOTO 83
  IF ~~ THEN REPLY #53801 /* ~Они здесь, чтобы защитить всех нас.~ */ DO ~SetGlobal("bd_ViconiaRomance2","GLOBAL",2)
~ GOTO 84
  IF ~~ THEN REPLY #53802 /* ~Не будь трусом, Викония. Мне нужно, чтобы ты сохраняла ясный ум.~ */ DO ~SetGlobal("bd_ViconiaRomance2","GLOBAL",2)
~ GOTO 89
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #53803 /* ~Да. Собака наёмников охотилась за мной уже несколько дней перед тем, как я встретила тебя. Мне повезло, что ты заинтересовался моей судьбой.~ [BD53803] */
  IF ~~ THEN REPLY #53804 /* ~Ты не заслуживаешь того, чтобы за тобой охотились так. Я рад, что смог помочь.~ */ GOTO 85
  IF ~~ THEN REPLY #53805 /* ~У тебя были бы большие неприятности без меня. Я удивлён, что ты вообще выжила самостоятельно.~ */ DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ GOTO 89
  IF ~~ THEN REPLY #53806 /* ~Пламенный Кулак - это кучка хулиганов, у которых чересчур много свободного времени. Они трусы, которые только нападают на тех, где уверены, что могут их победить.~ */ GOTO 87
END

IF ~~ THEN BEGIN 84 // from: 82.1
  SAY #53807 /* ~О, неужели? Я буду гораздо крепче спать, зная, что они здесь, чтобы защитить меня, а не убежать при первой же возможности.~ [BD53807] */
  IF ~~ THEN REPLY #53808 /* ~Это был сарказм, да?~ */ GOTO 86
  IF ~~ THEN REPLY #53809 /* ~Они делают свою работу, Викония. Они могут с подозрением относиться к тебе, но их намерения чисты.~ */ GOTO 88
  IF ~~ THEN REPLY #53810 /* ~Я знаю, что солдаты Пламенного Кулака временами могут быть тупоголовыми... даже хулиганами. Они могут быть трусливыми и злыми и получать удовольствие от того, что наносят боль невинным... к чему это я?~ */ GOTO 87
END

IF ~~ THEN BEGIN 85 // from: 83.0
  SAY #53811 /* ~Если бы я не встретила тебя, я бы нашла другой способ, чтобы выжить. Я привыкла держаться за свою жизнь обеими руками.~ [BD53811] */
  IF ~~ THEN REPLY #53812 /* ~Я в этом не сомневаюсь. Ты одна из самых упорных женщин, которых я знаю.~ */ GOTO 90
  IF ~~ THEN REPLY #53813 /* ~Ха! Этот наёмник убил бы тебя на месте, если бы не я.~ */ GOTO 89
  IF ~~ THEN REPLY #53814 /* ~Я знаю только, что произошло, и я рад, что я был рядом.~ */ GOTO 90
END

IF ~~ THEN BEGIN 86 // from: 84.0
  SAY #53815 /* ~Твой ум остаётся острым, как острие меча, риввил.~ [BD53815] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 83.2 84.2
  SAY #53816 /* ~Твои попытки пошутить время от времени забавляют, аббан. Да, они трусливы в глубине души, и мы разберёмся с ними, если они пойдут против нас.~ [BD53816] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 88 // from: 84.1
  SAY #53817 /* ~Да заберёт их тьма! Ты действительно веришь в свою собственную болтовню?~ [BD53817] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 89 // from: 82.2 83.1 85.1
  SAY #53818 /* ~Я вижу, ты ничем не отличаешься от этих остальных жителей поверхности. Я запомню это оскорбление.~ [BD53818] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from: 85.0 85.2
  SAY #53819 /* ~Я ценю твоё внимание. Продолжим?~ [BD53819] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ViconiaRomance3","GLOBAL",1)
InParty("Khalid")
~ THEN BEGIN 91 // from:
  SAY #53820 /* ~Он всё ещё остается преданным своей жене после стольких лет.~ [BD53820] */
  IF ~~ THEN REPLY #53821 /* ~Кто, Кхалид?~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 92
  IF ~~ THEN REPLY #53822 /* ~О чём ты говоришь?~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 92
  IF ~~ THEN REPLY #53823 /* ~Некоторые из нас способны строить прочные отношения, Викония.~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 94
END

IF ~~ THEN BEGIN 92 // from: 91.0 91.1 93.0 93.1
  SAY #53824 /* ~Кхалид... хотя он и неуклюжий слабак во многих отношениях, но он предан.~ */
  IF ~~ THEN REPLY #53825 /* ~Я не согласен с оценкой его, но да, он по-прежнему предан Джахейре.~ */ GOTO 96
  IF ~~ THEN REPLY #53826 /* ~Если бы он перестал любить Джахейру, у него ничего бы не осталось.~ */ GOTO 96
  IF ~~ THEN REPLY #53827 /* ~Это тебя удивляет?~ */ GOTO 96
END

IF ~  Global("bd_ViconiaRomance3","GLOBAL",1)
!InParty("Khalid")
~ THEN BEGIN 93 // from:
  SAY #53828 /* ~Этот трусливый полуэльф, который когда-то путешествовал с тобой. Он всё ещё предан своей жене?~ [BD53828] */
  IF ~~ THEN REPLY #53829 /* ~Кто, Кхалид?~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 92
  IF ~~ THEN REPLY #53830 /* ~О чём ты говоришь?~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 92
  IF ~~ THEN REPLY #53831 /* ~Некоторые из нас способны строить прочные отношения, Викония.~ */ DO ~SetGlobal("bd_ViconiaRomance3","GLOBAL",2)
~ GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 91.2 93.2
  SAY #53832 /* ~Стрела свистит! Ты собираешься терзать меня своими банальными словами?~ [BD53832] */
  IF ~~ THEN REPLY #53833 /* ~Я просто имел в виду, что для странников, таких как мы, может быть сложно создавать долговременную преданность.~ */ GOTO 96
  IF ~~ THEN REPLY #53834 /* ~Если это поможет мне избавиться от твоей болтовни, тогда да.~ */ GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 94.1
  SAY #53835 /* ~Я вижу, ты ничем не отличаешься от этих остальных жителей поверхности. Я запомню это оскорбление.~ [BD53835] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 92.0 92.1 92.2 94.0
  SAY #53836 /* ~Странно думать о романтике во время войны. Скажи мне, есть ли кто-нибудь, кто завоевал твоё сердце?~ [BD53836] */
  IF ~  Global("bd_neera_romanceactive","global",1)
Global("bd_NeeraRomance2","GLOBAL",2)
~ THEN REPLY #53837 /* ~Вообще-то, меня тянет к Нире.~ */ GOTO 97
  IF ~  Global("bd_corwin_romanceactive","global",1)
Global("bd_CorwinRomance3","GLOBAL",2)
~ THEN REPLY #53838 /* ~Честно говоря, Корвин часто в моих мыслях.~ */ GOTO 97
  IF ~  Global("bd_glint_romanceactive","global",1)
Global("bd_GlintRomance1","GLOBAL",2)
~ THEN REPLY #53839 /* ~Мы с Глинтом теперь больше, чем друзья.~ */ GOTO 97
  IF ~  Global("bd_dorn_romanceactive","global",1)
Global("bd_DornRomance2","GLOBAL",2)
~ THEN REPLY #53840 /* ~Дорн - единственный, кто претендует на моё сердце.~ */ GOTO 97
  IF ~  Global("bd_safana_romanceactive","global",1)
Global("bd_SafanaRomance3","GLOBAL",2)
~ THEN REPLY #53841 /* ~Я нахожу Сафану очень вызывающей.~ */ GOTO 97
  IF ~~ THEN REPLY #53842 /* ~Нет никого, кроме тебя, Викония.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ GOTO 98
  IF ~~ THEN REPLY #53843 /* ~Никого определённого.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ GOTO 99
END

IF ~~ THEN BEGIN 97 // from: 96.0 96.1 96.2 96.3 96.4
  SAY #53844 /* ~Серьёзно? Я бы не догадалась. Желаю удачи тебе в ухаживание.~ [BD53844] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 98 // from: 96.5
  SAY #53845 /* ~Идиот! Меня не интересует твоё сердце. Ты слишком много себе позволяешь, житель поверхности.~ [BD53845] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from: 96.6
  SAY #53846 /* ~Понятно. Возможно, кто-нибудь ещё завоюет сердце отпрыска Баала.~ [BD53846] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ViconiaRomance4","GLOBAL",1)
~ THEN BEGIN 100 // from:
  SAY #53847 /* ~Нам стоит двигаться быстрее, аббил. Мне не нравится быть под землёй.~ [BD53847] */
  IF ~~ THEN REPLY #53848 /* ~Я думал, тебе нравится темнота.~ */ DO ~SetGlobal("bd_ViconiaRomance4","GLOBAL",2)
~ GOTO 102
  IF ~~ THEN REPLY #53849 /* ~Боишься, Викония?~ */ DO ~SetGlobal("bd_ViconiaRomance4","GLOBAL",2)
~ GOTO 101
  IF ~~ THEN REPLY #53850 /* ~Мы движемся так быстро, как только можем. Мы скоро уйдём, обещаю.~ */ DO ~SetGlobal("bd_ViconiaRomance4","GLOBAL",2)
~ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.1 100.2
  SAY #53851 /* ~Идиот! Я не настолько самоуверена, чтобы думать, что мне нечего бояться от Королевы Пауков. Я отвернулась от неё, и всё прошло не так гладко.~ [BD53851] */
  IF ~~ THEN REPLY #53852 /* ~Ты теперь поклоняешься Шар, не так ли?~ */ GOTO 102
  IF ~~ THEN REPLY #53853 /* ~Тогда отбрось в сторону свой страх и сосредоточься на миссии. Ты заставляешь всех нервничать.~ */ GOTO 109
  IF ~  Global("bd_sdd318_viconia_shapur","locals",1)
~ THEN REPLY #53854 /* ~Думаешь, нам правда угрожает опасность?~ */ GOTO 106
  IF ~  !Global("bd_sdd318_viconia_shapur","locals",1)
~ THEN REPLY #53854 /* ~Думаешь, нам правда угрожает опасность?~ */ GOTO 105
END

IF ~~ THEN BEGIN 102 // from: 100.0 101.0
  SAY #53855 /* ~Да. Я теперь верю в Шар, Ночную Певунью. Темнота... успокаивает меня. Тени напоминают мне о сладком забвении после смерти.~ [BD53855] */
  IF ~~ THEN REPLY #53856 /* ~Это звучит... умиротворённо.~ */ GOTO 103
  IF ~~ THEN REPLY #53857 /* ~Почему ты поменяла веру?~ */ GOTO 104
  IF ~~ THEN REPLY #53858 /* ~Это очень интересно, но сейчас у нас нет времени на разговоры. Продолжим путь.~ */ GOTO 110
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #53859 /* ~Чтобы тот, кто так долго бегал, прятался, царапался и скрёбся, чтобы поддерживать жизнь и душу в себе, тишина вечной тьмы после смерти покажется и правду очень умиротворённой.~ [BD53859] */
  IF ~~ THEN REPLY #53860 /* ~Почему ты поменяла веру?~ */ GOTO 104
  IF ~  Global("bd_sdd318_viconia_shapur","locals",1)
~ THEN REPLY #53854 /* ~Думаешь, нам правда угрожает опасность?~ */ GOTO 106
  IF ~  !Global("bd_sdd318_viconia_shapur","locals",1)
~ THEN REPLY #53854 /* ~Думаешь, нам правда угрожает опасность?~ */ GOTO 105
  IF ~~ THEN REPLY #53858 /* ~Это очень интересно, но сейчас у нас нет времени на разговоры. Продолжим путь.~ */ GOTO 110
END

IF ~~ THEN BEGIN 104 // from: 102.1 103.0
  SAY #53863 /* ~Это долгая история, мне не хочется пересказывать. Достаточно сказать, что Королева Пауков требовала от меня больше, чем я могла бы дать. Когда я потеряла всё и обнаружила себя брошенной в темноте, тогда я и услышала шёпот Шар.~ [BD53863] */
  IF ~~ THEN REPLY #53864 /* ~Королева пауков может отправить своих миньонов за нами, но мы достаточно сильны, чтобы победить любой вызов.~ */ GOTO 107
  IF ~~ THEN REPLY #53865 /* ~Поторопимся тогда. Я не хотел бы встретиться с миньонами Королевы пауков здесь внизу. Нас бы точно убили, или ещё хуже.~ */ GOTO 108
  IF ~~ THEN REPLY #53866 /* ~Какая утомительная история. Если ты закончила прыгать в тень, давайте двигаться дальше.~ */ GOTO 109
END

IF ~~ THEN BEGIN 105 // from: 101.3 103.2
  SAY #53867 /* ~Мы всегда в опасности, аббил. Опасность наступает нам на пятки. Отправит ли Королева пауков агентов за нами? Возможно.~ [BD53867] */
  IF ~~ THEN REPLY #53864 /* ~Королева пауков может отправить своих миньонов за нами, но мы достаточно сильны, чтобы победить любой вызов.~ */ GOTO 107
  IF ~~ THEN REPLY #53865 /* ~Поторопимся тогда. Я не хотел бы встретиться с миньонами Королевы пауков здесь внизу. Нас бы точно убили, или ещё хуже.~ */ GOTO 108
  IF ~~ THEN REPLY #53866 /* ~Какая утомительная история. Если ты закончила прыгать в тень, давайте двигаться дальше.~ */ GOTO 109
END

IF ~~ THEN BEGIN 106 // from: 101.2 103.1
  SAY #53868 /* ~Мы всегда в опасности, аббил. Опасность наступает нам на пятки. Отправит ли Королева пауков агентов за нами? Возможно. Мы уже встречались с некоторыми её слугами. Она знает меня.~ [BD53868] */
  IF ~~ THEN REPLY #53864 /* ~Королева пауков может отправить своих миньонов за нами, но мы достаточно сильны, чтобы победить любой вызов.~ */ GOTO 107
  IF ~~ THEN REPLY #53865 /* ~Поторопимся тогда. Я не хотел бы встретиться с миньонами Королевы пауков здесь внизу. Нас бы точно убили, или ещё хуже.~ */ GOTO 108
  IF ~~ THEN REPLY #53866 /* ~Какая утомительная история. Если ты закончила прыгать в тень, давайте двигаться дальше.~ */ GOTO 109
END

IF ~~ THEN BEGIN 107 // from: 104.0 105.0 106.0
  SAY #53869 /* ~Я восхищаюсь твоей храбростью, <CHARNAME>. Да, давай продолжим.~ [BD53869] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from: 104.1 105.1 106.1
  SAY #53870 /* ~Твоя храбрость так быстро ослабела, мужчина. Это заставляет меня улыбаться, видя, когда ты дрожишь, как мышь.~ [BD53870] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 109 // from: 101.1 104.2 105.2 106.2
  SAY #53871 /* ~Я вижу, ты ничем не отличаешься от этих остальных жителей поверхности. Я запомню это оскорбление.~ [BD53871] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 110 // from: 102.2 103.3
  SAY #53872 /* ~Как пожелаешь.~ [BD53872] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ViconiaRomance5","GLOBAL",1)
~ THEN BEGIN 111 // from:
  SAY #53873 /* ~Ибилит! Мои ботинки стёрлись уже до пяток из-за того, что мы так долго ходим.~ [BD53873] */
  IF ~~ THEN REPLY #53874 /* ~Ты хорошо справляешься, Викония. Я впечатлён твоей стойкостью.~ */ DO ~SetGlobal("bd_ViconiaRomance5","GLOBAL",2)
~ GOTO 112
  IF ~~ THEN REPLY #53875 /* ~Мы бы не достигли всего этого, если бы не ты. Спасибо тебе.~ */ DO ~SetGlobal("bd_ViconiaRomance5","GLOBAL",2)
~ GOTO 112
  IF ~~ THEN REPLY #53876 /* ~Время бы шло быстрее, если бы ты перестала жаловаться каждые три шага.~ */ DO ~SetGlobal("bd_ViconiaRomance5","GLOBAL",2)
~ GOTO 115
END

IF ~~ THEN BEGIN 112 // from: 111.0 111.1
  SAY #53877 /* ~Не пытайся успокаивать меня пустыми комплиментами!~ [BD53877] */
  IF ~~ THEN REPLY #53878 /* ~Это был не пустой комплимент. Я говорил на полном серьёзе.~ */ GOTO 113
  IF ~~ THEN REPLY #53879 /* ~Я бы спросил «что-то не так»?, но довольно очевидно, что что-то не так.~ */ GOTO 113
  IF ~~ THEN REPLY #53880 /* ~Прошу прощения, Викония. Я не хотел тебя обидеть.~ */ GOTO 115
  IF ~~ THEN REPLY #53881 /* ~Если ты так думаешь, я могу пообещать тебе, что ни один комплимент больше никогда не сорвётся с моих губ.~ */ GOTO 114
END

IF ~~ THEN BEGIN 113 // from: 112.0 112.1
  SAY #53882 /* ~Чего ты пытаешься добиться со своей лестью?~ [BD53882] */
  IF ~~ THEN REPLY #53883 /* ~Я не буду отвечать на это. Злись, если хочешь, но я не буду извиняться за то, что высказал своё мнение.~ */ GOTO 116
  IF ~~ THEN REPLY #53884 /* ~Моя гнусная цель состоит в том, чтобы «поддержать разговор» и одновременно «любезным с тобой». Подло, не так ли?~ */ GOTO 116
  IF ~~ THEN REPLY #53885 /* ~Сразу видно, что я обидел тебя. Что бы я ни сделал, прошу прощения.~ */ GOTO 115
  IF ~~ THEN REPLY #53886 /* ~Ты смешна. Если ты так думаешь, я буду молчать весь остаток пути.~ */ GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 112.3 113.3
  SAY #53887 /* ~Чудесно! Этот мужчина учится!~ [BD53887] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 115 // from: 111.2 112.2 113.2
  SAY #53888 /* ~Хватит ныть. От тебя тошнит, щенок.~ [BD53888] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 116 // from: 113.0 113.1
  SAY #53889 /* ~Я бы предпочла, если мы просто прекратили разговор на время. Я больше не буду жаловаться о своих ногах.~ [BD53889] */
  IF ~~ THEN DO ~SetGlobal("bd_viconia_romanceactive","global",2)
~ EXIT
END

IF ~  Global("bd_ViconiaRomance6","GLOBAL",1)
~ THEN BEGIN 117 // from:
  SAY #53890 /* ~Если нам нужно пройти через мир извергов и огня, я рада, что это один из них.~ [BD53890] */
  IF ~~ THEN REPLY #53891 /* ~Ты РАДА, что мы идём в Девять Кругов Ада?~ */ DO ~SetGlobal("bd_ViconiaRomance6","GLOBAL",2)
~ GOTO 118
  IF ~~ THEN REPLY #53892 /* ~Есть ещё другой ад, в который мы могли бы пойти?~ */ DO ~SetGlobal("bd_ViconiaRomance6","GLOBAL",2)
~ GOTO 118
  IF ~~ THEN REPLY #53893 /* ~Сейчас не время для разговоров, Викония. Сейчас время для действий.~ */ DO ~SetGlobal("bd_ViconiaRomance6","GLOBAL",2)
~ GOTO 128
END

IF ~~ THEN BEGIN 118 // from: 117.0 117.1
  SAY #53894 /* ~Поверь мне, я не рада, что столкнулась с этим порталом. Но если бы мы вошли в Бездну, Лолт сразила бы меня в мгновенье.~ [BD53894] */
  IF ~~ THEN REPLY #53895 /* ~Итак, если бы это была Бездна, мы были бы обречены, но поскольку это только Девять Кругов Ада, ты думаешь, что с нами всё будет в порядке?~ */ GOTO 119
  IF ~~ THEN REPLY #53896 /* ~Мне так кажется, что это оптимистичный взгляд на ситуацию.~ */ GOTO 119
  IF ~~ THEN REPLY #53897 /* ~Сейчас не время для разговоров, Викония. Сейчас время для действий.~ */ GOTO 128
END

IF ~~ THEN BEGIN 119 // from: 118.0 118.1
  SAY #53898 /* ~Если бы я находилась рядом с кем-то ещё, я бы считала себя потерянной независимо от того, что находится на другой стороне этого портала. Но благодаря тебе, я уверена.~ [BD53898] */
  IF ~~ THEN REPLY #53899 /* ~Это может быть самое приятное, что ты когда-либо говорила мне. Или, вообще, кто-нибудь.~ */ GOTO 120
  IF ~~ THEN REPLY #53900 /* ~То же самое я чувствую и по отношению к тебе, Викония.~ */ GOTO 121
  IF ~~ THEN REPLY #53901 /* ~Ты действительно думаешь, что мы добьёмся успеха?~ */ GOTO 122
END

IF ~~ THEN BEGIN 120 // from: 119.0
  SAY #53902 /* ~Не стоит ждать от меня ласковых слов.~ [BD53902] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 121 // from: 119.1
  SAY #53903 /* ~На данный момент у тебя нет другого выбора, кроме как полагаться на меня, поэтому ты пытаешься льстить мне. Тем не менее, я ценю этот комплимент.~ [BD53903] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 122 // from: 119.2
  SAY #53904 /* ~Ты может быть считаешь меня идиоткой, но на этот момент, да, думаю.~ [BD53904] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 120.0 121.0 122.0
  SAY #53905 /* ~Ты удивил меня, аббил. Я думала, что наш союз окажется утомительным, но ты проявил себя не таким уж плохо, как я думала.~ [BD53905] */
  IF ~~ THEN REPLY #53906 /* ~Спасибо?~ */ GOTO 125
  IF ~~ THEN REPLY #53907 /* ~Ты никогда не можешь ответить комплиментом на комплимент, не так ли, Викония? Всегда есть яд, скрывающийся под твоим мёдом.~ */ DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ GOTO 124
  IF ~~ THEN REPLY #53908 /* ~Я так польщён. Серьёзно, какой ошеломляющий комплимент. Дай мне минутку, чтобы сесть и всё это осмыслить.~ */ DO ~SetGlobal("bd_viconia_romanceactive","global",3)
~ GOTO 124
  IF ~~ THEN REPLY #53909 /* ~Я знаю, что ты не так часто делаешь искренних комплиментов другим, Викония. Я ценю твой комментарий.~ */ GOTO 125
END

IF ~~ THEN BEGIN 124 // from: 123.1 123.2 125.1
  SAY #53910 /* ~Стоит ли нам ссориться перед самими вратами ада? Довольно разговоров. Давай встретимся со своей судьбой.~ [BD53910] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 125 // from: 123.0 123.3
  SAY #53911 /* ~Мне иногда трудно высказывать своё мнение так, чтобы его понимали жители поверхности. Я не испытываю того, что вы испытываете. Я имею в виду заявление, которое бы польстило.~ [BD53911] */
  IF ~~ THEN REPLY #53912 /* ~Я понимаю. Спасибо тебе.~ */ GOTO 126
  IF ~~ THEN REPLY #53913 /* ~Это не так сложно сделать кому-то комплимент, Викония. Тебе стоит тренироваться чаще.~ */ GOTO 124
  IF ~~ THEN REPLY #53914 /* ~Кажется, что иногда мы говорим на разных языках. Тем не менее, я благодарю тебя за эти усилия.~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.0 125.2
  SAY #53915 /* ~Я тоже сожалею за свою внезапную вспышку гнева. Я была... напряжена.~ [BD53915] */
  IF ~~ THEN REPLY #53916 /* ~Не беспокойся об этом.~ */ GOTO 127
  IF ~~ THEN REPLY #53917 /* ~Мы все напряжены. Время от времени я могу простить маленькую раздражительность.~ */ GOTO 127
  IF ~~ THEN REPLY #53918 /* ~Ты должна сожалеть. Ты была невероятно груба. Давай забудем об этом и продолжим путь.~ */ GOTO 128
END

IF ~~ THEN BEGIN 127 // from: 126.0 126.1
  SAY #53919 /* ~По обычаю, я думаю, обменяться поцелуями на удачу?~ [BD53919] */
  IF ~~ THEN REPLY #53920 /* ~Я не уверен, чей это обычай, но я полностью согласен.~ */ GOTO 128
  IF ~~ THEN REPLY #53921 /* ~С удовольствием, Викония.~ */ GOTO 128
  IF ~~ THEN REPLY #53922 /* ~Я бы предпочёл сосредоточиться на битве. Давай-ка продолжим.~ */ GOTO 128
END

IF ~~ THEN BEGIN 128 // from: 117.2 118.2 126.2 127.0 127.1 127.2
  SAY #53923 /* ~Веди, аббил.~ [BD53923] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 129 // from:
  SAY #63885 /* ~Только не обещай, в каком состоянии мы его найдем. Дварфы не славятся благодарностью, когда получают плохие вести.~ [BD63885] */
  IF ~~ THEN EXTERN ~BDDEEP~ 31
END

IF ~~ THEN BEGIN 130 // from:
  SAY #51723 /* ~Интересно, ты чувствуешь то же самое к дроу, капитан?~ [BD51723] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 310
END

IF ~~ THEN BEGIN 131 // from:
  SAY #56485 /* ~В словах гоблина есть смысл.~ [BD56485] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 143
END

IF ~~ THEN BEGIN 132 // from:
  SAY #50201 /* ~Я бы использовала другое слово. Хорошо бы убраться отсюда, пока эти волшебники не поняли, что мы здесь.~ [BD50201] */
  IF ~~ THEN EXTERN ~BDDM01~ 2
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN EXTERN ~BDRASAAJ~ 128
END

IF ~~ THEN BEGIN 133 // from:
  SAY #50326 /* ~Каков источник этого неудержимого оптимизма?~ [BD50326] */
  IF ~~ THEN EXTERN ~BDHALAT~ 7
END

IF ~~ THEN BEGIN 134 // from:
  SAY #50379 /* ~Прекрати скулить, <CHARNAME>. Постарайся проявить немного уважения.~ [BD50379] */
  IF ~~ THEN EXTERN ~BDHALAT~ 15
END

IF ~~ THEN BEGIN 135 // from:
  SAY #48978 /* ~Чем быстрее эти бессмысленные занятия закончатся, тем лучше.~ [BD48978] */
  IF ~~ THEN EXTERN ~BDDENELD~ 13
END

IF ~~ THEN BEGIN 136 // from:
  SAY #48004 /* ~Все боятся смерти, малышка. Это естественное состояние смертных. Шар учит, что глупо преследовать надежду или планировать слишком много на будущее. В конце концов, смерть приходит ко всем нам. То, что мы делаем в данный момент, имеет значение.~ [BD48004] */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_hester_skill","global",2)
~ EXTERN ~BDHESTER~ 8
END

IF ~~ THEN BEGIN 137 // from:
  SAY #48007 /* ~Жизнь - это потеря. В конце, мы теряем нашу жизнь. Прими эту истину и двигайся вперёд.~ [BD48007] */
  IF ~~ THEN EXTERN ~BDHESTER~ 10
END

IF ~~ THEN BEGIN 138 // from:
  SAY #48169 /* ~Я теперь медсестра для жителей поверхности? Отлично. Если так надо.~ [BD48169] */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #48171 /* ~Мужчина весь горит. Обычные методы мало чем помогут против лихорадки. Я знаю одну мазь, которая, возможно, поможет снизить жар.~ [BD48171] */
  IF ~~ THEN REPLY #48172 /* ~Отличная работа, Викония.~ */ EXTERN ~BDXERRA~ 2
  IF ~~ THEN REPLY #58535 /* ~Спасибо богам за это.~ */ EXTERN ~BDXERRA~ 2
END

IF ~~ THEN BEGIN 140 // from:
  SAY #48197 /* ~У этого мужчины явные боли, но он также взволнован. Он тратит свою энергию. Нам нужно заставить его успокоиться. Мужчина, успокойся. Мы собираемся... подожди. Остановись! Он потерял контроль!~ [BD48197] */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
ActionOverride("bdyestim",Polymorph(FIGHTER_MALE_HUMAN))
ChangeSpecifics("bdyestim",THIEF)
ActionOverride("bdyestim",Enemy())
ActionOverride("bdyestim",Attack([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 141 // from:
  SAY #48224 /* ~Её симптомы гораздо более выраженные. Но почему...? Ах. Она находится в центре госпиталя. Близкий контакт с больными, возможно, ухудшил её состояние.~ [BD48224] */
  IF ~~ THEN EXTERN ~BDZIDRAN~ 2
END

IF ~~ THEN BEGIN 142 // from:
  SAY #48279 /* ~Кору дерева терновника можно использовать, чтобы заварить лекарство - если мы сможем найти его достаточно быстро, чтобы изменить ситуацию.~ [BD48279] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61438,QUEST)
~ EXTERN ~BDDOSIA~ 16
END

IF ~~ THEN BEGIN 143 // from:
  SAY #48690 /* ~Значит я тут должна оказывать услуги исцеления, да?~ [BD48690] */
  IF ~~ THEN EXTERN ~BDHYRETH~ 2
END

IF ~~ THEN BEGIN 144 // from:
  SAY #48702 /* ~Он говорит об Ильматере, боге страдания.~ [BD48702] */
  IF ~~ THEN EXTERN ~BDHYRETH~ 3
END

IF ~~ THEN BEGIN 145 // from:
  SAY #48735 /* ~Последователи Ильматера испытывают боль и потерю - они считают, что страдание - это средство для достижения более масштабной цели. Те, кто поклоняются Шар, знают правду: нет ничего благородного в страданиях без нужды. Этот мужчина должен принять исцеление и использовать свои силы в служении своим соратникам.~ [BD48735] */
  IF ~~ THEN EXTERN ~BDHYRETH~ 6
END

IF ~~ THEN BEGIN 146 // from:
  SAY #62062 /* ~Я запомню, что ты сказал, <CHARNAME>.~ [BD62062] */
  IF ~~ THEN EXTERN ~BDMKHIIN~ 11
END

IF ~~ THEN BEGIN 147 // from:
  SAY #65391 /* ~Наши таланты могут оказаться более полезными, чем кажется на первый взгляд. Я не возражаю, чтобы этот мужчина присоединился к нам.~ [BD65391] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 33
END

IF ~~ THEN BEGIN 148 // from:
  SAY #62081 /* ~Это хуже, чем дроу среди нас, капитан? Или дуэргар? Где провести черту того, что приемлемо?~ [BD62081] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 325
END

IF ~  Global("bd_viconia_reputation_warning","GLOBAL",1)
~ THEN BEGIN 149 // from:
  SAY #60576 /* ~Твои причуды начинают раздражать, <CHARNAME>. Тебя слишком заботит мнение других. Это делает тебя слабым.~ [BD60576] */
  IF ~~ THEN REPLY #60577 /* ~Меня мало волнует, что другие думают обо мне, но именно мне придётся расхлёбывать последствия своих деяний. Поэтому я делаю то, что считаю лучшим для себя и окружающих.~ */ DO ~SetGlobal("bd_viconia_reputation_warning","GLOBAL",2)
~ GOTO 151
  IF ~~ THEN REPLY #60578 /* ~Правильные поступки делают меня слабым?~ */ DO ~SetGlobal("bd_viconia_reputation_warning","GLOBAL",2)
~ GOTO 150
  IF ~~ THEN REPLY #60579 /* ~Думаешь, я слабак, Викония? Продолжай в том же духе, и я покажу тебе свою слабость.~ */ DO ~SetGlobal("bd_viconia_reputation_warning","GLOBAL",2)
~ GOTO 152
END

IF ~~ THEN BEGIN 150 // from: 149.1
  SAY #60580 /* ~Одно то, что ты спрашиваешь, уже доказывает мою правоту. Поступай как знаешь, <CHARNAME>, но знай, что я не стану слепо идти за тобой. Я наблюдаю за тем, что ты делаешь, и мне не нравится то, что я вижу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 151 // from: 149.0
  SAY #60581 /* ~Красивые речи не меняют фактов. Да, в тебе есть то, что позволит тебе достигнуть многого, но этого не случится, пока ты потворствуешь своему фальшивому «благородству».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 152 // from: 149.2
  SAY #60582 /* ~Хм. Возможно, я недооценивал тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 153 // from:
  SAY #57556 /* ~Я не буду тратить свою энергию на этого идиота. Всё равно ему не помочь - теперь его судьба в руках богов.~ [BD57556] */
  IF ~~ THEN EXTERN ~BDOPHYLL~ 38
END

IF ~~ THEN BEGIN 154 // from:
  SAY #63911 /* ~Нежный великан. Я никогда не видела таких.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("glint")
Global("BD_DOD_HELPED_SEMAHL_FIGHT","MYAREA",1)
~ THEN EXTERN ~BDGLINTJ~ 229
END

IF ~~ THEN BEGIN 155 // from:
  SAY #65822 /* ~Её так зовут не только те, кто её знает, это я могу обещать.~ */
  IF ~~ THEN EXTERN ~BDSAFANA~ 126
END

IF ~~ THEN BEGIN 156 // from:
  SAY #63815 /* ~И будет ещё хуже, если они перейдут Извилистую Реку - а они это сделают. Она не даст такому человеку, как ты, действовать без помех.~ */
  IF ~~ THEN EXTERN ~BDCOLDH~ 34
END
