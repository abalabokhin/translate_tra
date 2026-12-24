// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVOGHIL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVOGHIL~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67451 /* ~Хо-хо! Невозможно так легко избавиться от Вохилна! Вместе мы уничтожим дьявола!~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 1 // from:
  SAY #57185 /* ~Ты хочешь прогнать из своей группы победителя Клана Кошмаров? В этом же нет никакого смысла.~ [BD57185] */
  IF ~~ THEN REPLY #57186 /* ~Оставайся тут и жди меня, я вернусь.~ */ GOTO 2
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("voghiln")
~ THEN REPLY #57187 /* ~Можешь вернуться в лагерь. Если ты будешь нужен, я найду тебя там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 3
  IF ~~ THEN REPLY #57188 /* ~У тебя есть что-нибудь выпить?~ */ GOTO 4
  IF ~~ THEN REPLY #57189 /* ~Прогоняешь меня? Из какого места ты достал эту затею?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57190 /* ~Пустяки. Я могу сделать это с закрытыми глазами. Раз уж мы об этом заговорили, вздремнуть, наверное, мне не помешает. Йа. Я останусь здесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #57191 /* ~С этим я справлюсь. Береги себя, друг мой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #57192 /* ~Правда, но потом, разве ты не знаешь? Я пошёл и напился. Такова жизнь, йа?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #57193 /* ~Что? Мне показалось... ну, это не так важно. Просто знай, что всё что тебе нужно <CHARNAME>... это я, Вогильн, гроза тундры, и я здесь для тебя.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #65650 /* ~Этот герой может кое-что узнать о том, каково это - быть героем, хо-хо. Оставь это Вогильну - одна ночь, и, скажем, три бочки эля - и я найду слова, достойные твоих поступков. Твою историю будут рассказывать вместе с историями о великих героях прошлого.~ [BD65650] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 1
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 7 // from:
  SAY #65660 /* ~Наши имена будут восхвалять скальды в предстоящие дни и годы, но если бы Каэлар победила, всё было бы иначе.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #65661 /* ~Ах! Вогильн не любитель размышлений. Особенно тогда, когда надо пить, хо-хо! Если ты увидишь бурдюк с вином, обязательно пошли его мне, йа?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_jaheira_join","global",0)
GlobalLT("bd_plot","global",240)
AreaCheck("bd7100")
~ THEN BEGIN 9 // from:
  SAY #42313 /* ~Приготовься к смерти, марионетка Каэлар!~ */
  IF ~~ THEN DO ~SetGlobal("bd_jaheira_join","global",-1)
Enemy()
Shout(ASSIST)
~ EXIT
  IF ~  Detect("jaheira")
!Dead("jaheira")
!InParty("jaheira")
~ THEN DO ~SetGlobal("bd_jaheira_join","global",1)
SetGlobal("bd_voghiln_join","global",1)
~ EXTERN ~BDJAHEIR~ 24
END

IF ~~ THEN BEGIN 10 // from:
  SAY #42315 /* ~Оу, йа, ты права. Кто ты, незнаком<PRO_MALEFEMALE>?~ */
  IF ~~ THEN REPLY #42316 /* ~Я <CHARNAME> из Врат Балдура. Сражаюсь с крестовым походом Каэлар.~ */ EXTERN ~BDJAHEIR~ 42
  IF ~~ THEN REPLY #42317 /* ~Джахейра? Это ты?~ */ EXTERN ~BDJAHEIR~ 25
END

IF ~~ THEN BEGIN 11 // from:
  SAY #42336 /* ~Значит <PRO_HESHE> и благородная Джахейра собираются уйти вместе? А что делать Вогильну?~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 34
END

IF ~~ THEN BEGIN 12 // from:
  SAY #58361 /* ~Нет, друг мой, нет. Как я могу оставить прекрасную Джахейру?~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 33
END

IF ~~ THEN BEGIN 13 // from:
  SAY #50467 /* ~Хо-хо! Вогильн будет сражаться с тобой, а потом, мы будем праздновать наши победы вином и песней! В основном вином, йа?~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
RemoveMapNote([3700.358],68675)
AddJournalEntry(59737,INFO)
ActionOverride("jaheira",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #42345 /* ~В этот лагерь, о котором ты говоришь, пускают всех, кто сражается против освободительного похода? И вино там можно будет найти?~ [BD42345] */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 41
END

IF ~~ THEN BEGIN 15 // from:
  SAY #64024 /* ~Тогда Вогильн с радостью присоединяется к твоей группе!~ [BD64024] */
  IF ~~ THEN DO ~AddJournalEntry(59736,INFO)
RemoveMapNote([3700.358],68675)
ActionOverride("jaheira",SetGlobal("bd_npc_camp","locals",1))
ActionOverride("jaheira",ChangeAIScript("bdparty",DEFAULT))
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #64025 /* ~Тогда в лагерь, чтобы повеселиться, пока не придет время вновь взяться за оружие!~ [BD64025] */
  IF ~~ THEN DO ~AddJournalEntry(59738,INFO)
RemoveMapNote([3700.358],68675)
ActionOverride("jaheira",SetGlobal("bd_npc_camp","locals",1))
ActionOverride("jaheira",ChangeAIScript("bdparty",DEFAULT))
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #42346 /* ~Хорошо! Скоро снова с тобой увидимся, йа?~ [BD42346] */
  IF ~~ THEN DO ~AddJournalEntry(59735,INFO)
RemoveMapNote([3700.358],68675)
ActionOverride("jaheira",JoinParty())
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~  Global("chapter","global",9)
Gender(Player1,FEMALE)
Global("bd_voghiln_mdd205","locals",0)
GlobalLT("bd_voghiln_join","global",2)
~ THEN BEGIN 18 // from:
  SAY #68403 /* ~Привет, девка!~ [BD68403] */
  IF ~~ THEN REPLY #68404 /* ~После этого разговор окончен.~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 32
  IF ~~ THEN REPLY #68405 /* ~Я разрешу тебе присоединиться ко мне, если ты пообещаешь никогда, никогда не называть меня девкой вновь.~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 19
  IF ~~ THEN REPLY #68406 /* ~Ты это мне?~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 33
  IF ~~ THEN REPLY #68407 /* ~Назови меня девкой ещё раз. Ещё один раз. Рискни.~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 28
  IF ~~ THEN REPLY #68408 /* ~Возможно, это будет кратчайшим временем между встречей с кем-то и решением убить его.~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.1 33.1
  SAY #68409 /* ~Ха-ха! У девк... леди есть дух, а Вогильн уважает дух в любом виде. Йа, я присоединюсь к тебе.~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.4
  SAY #68410 /* ~Ты не хочешь убивать старого Вогильна, девочка. По крайней мере до того, как узнаешь, что он может предложить.~ */
  IF ~~ THEN REPLY #68411 /* ~Тебе нечего предложить мне, фанфарон.~ */ GOTO 32
  IF ~~ THEN REPLY #68412 /* ~Хорошо. Оставайся пока со мной. Посмотрим, что ты сможешь предложить - если сможешь.~ */ GOTO 21
  IF ~~ THEN REPLY #68413 /* ~Что же это?~ */ GOTO 29
  IF ~~ THEN REPLY #68414 /* ~Что ты можешь мне предложить? Пару сломанных рёбер и сифилис?~ */ GOTO 22
  IF ~~ THEN REPLY #68415 /* ~Пару миль назад я видел несколько овец. Покажи им, что что у тебя есть.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.1 22.1 29.1
  SAY #68416 /* ~Ха-ха! Вогильн любит дух в любых проявлениях. Йа, я присоединюсь к тебе.~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.3 20.4 28.1 33.2
  SAY #68417 /* ~А вот теперь ты ранишь чувства Вогильна Могучего.~ */
  IF ~~ THEN REPLY #68418 /* ~Извини, но ты должен понять, что я не заинтересована.~ */ GOTO 30
  IF ~~ THEN REPLY #68419 /* ~Ты должен быть посильнее, если будешь драться на моей стороне - а я надеюсь ты будешь.~ */ GOTO 21
  IF ~~ THEN REPLY #68420 /* ~Ты страдал и похуже, я уверена.~ */ GOTO 30
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #68421 /* ~Я пораню не только твои чувства, если ты не пойдешь отсюда прямо сейчас.~ */ GOTO 23
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #68421 /* ~Я пораню не только твои чувства, если ты не пойдешь отсюда прямо сейчас.~ */ GOTO 30
END

IF ~~ THEN BEGIN 23 // from: 22.3
  SAY #68422 /* ~Ладно. Но пока я не ушел, скажи старому Вогильну... эта капитан Корвин, не знаешь, она с кем-нибудь встречается? ~ */
  IF ~~ THEN REPLY #68423 /* ~Корвин интересует столько её работа. Отвлекать её...? Не самая лучшая идея.~ */ GOTO 34
  IF ~~ THEN REPLY #68424 /* ~Лучше держать свои лапы подальше от неё - если они нравятся тебе присоединенными к телу.~ */ GOTO 24
  IF ~~ THEN REPLY #68425 /* ~Не знаю, да и мне все равно~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #68426 /* ~Потерять из было бы трагедией. Эти пальцы - легенда. Возможно однажды Вогильн покажет тебе почему...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 29.2
  SAY #68427 /* ~Вогильн может подождать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 28.2 29.3 33.3
  SAY #68428 /* ~Как пожелаешь. Вогильн терпелив.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 23.2 41.3
  SAY #68429 /* ~Интересно. Старый Вогильн любит тайны... и вызовы.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 18.3
  SAY #68430 /* ~Говоришь, ты не девка? Ты выглядишь как девка - а старый Вогильн в девках разбирается.~ */
  IF ~~ THEN REPLY #68431 /* ~Уверена так и есть. Но эта девка не заинтересована.~ */ GOTO 32
  IF ~~ THEN REPLY #68432 /* ~Эту ты никогда не узнаешь.~ */ GOTO 22
  IF ~~ THEN REPLY #68433 /* ~Старый Вогильн станет мертвым Вогильном, если не уйдет ПРЯМО СЕЙЧАС.~ */ GOTO 26
END

IF ~~ THEN BEGIN 29 // from: 20.2 30.0
  SAY #68434 /* ~Глянь на мои руки. Каждый палец - легенда, особенно вот этот мизинец. Давай покажу почему. ~ */
  IF ~~ THEN REPLY #68435 /* ~Поди нет, я имела вви... Спасибо за предложение, но... нет. Просто нет.~ */ GOTO 32
  IF ~~ THEN REPLY #68436 /* ~Сожми свои пальцы в кулак и возможно я найду им применение. Мне бы не помешал крепкий парень вроде тебя. Полностью одетой мне.~ */ GOTO 21
  IF ~~ THEN REPLY #68437 /* ~Возможно, в другой раз, после того, как я буду жестоко убит и никогда, никогда не смогу вылечиться.~ */ GOTO 25
  IF ~~ THEN REPLY #68438 /* ~Уходи сейчас же.~ */ GOTO 26
END

IF ~~ THEN BEGIN 30 // from: 22.0 22.2 22.4
  SAY #68439 /* ~Ты не осознаешь, что теряешь, детка.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68440 /* ~Работа и никаких развлечений? Плохой способ прожить жизнь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 18.0 20.0 28.0 29.0 33.0
  SAY #68441 /* ~Ты не осознаешь, что теряешь, детка.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 18.2
  SAY #68442 /* ~Да! В конце концов, ты девка. Старый Воггильн был прав. Вогильн разбирается в девках.~ */
  IF ~~ THEN REPLY #68443 /* ~Уверена так и есть. Но эта девка не заинтересована.~ */ GOTO 32
  IF ~~ THEN REPLY #68444 /* ~Я разрешу тебе присоединиться ко мне, но никогда, НИКОГДА не называй меня девкой. Понял?~ */ GOTO 19
  IF ~~ THEN REPLY #68445 /* ~Эту ты никогда не узнаешь.~ */ GOTO 22
  IF ~~ THEN REPLY #68446 /* ~Старый Вогильн станет мертвым Вогильном, если не уйдет ПРЯМО СЕЙЧАС.~ */ GOTO 26
END

IF ~~ THEN BEGIN 34 // from: 23.0
  SAY #68447 /* ~Не самая лучшая идея, говоришь? Ха-ха! Думаю, старый Вогильн проверит это самолично... ~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","global",9)
Gender(Player1,MALE)
Global("bd_voghiln_mdd205","locals",0)
GlobalLT("bd_voghiln_join","global",2)
~ THEN BEGIN 35 // from:
  SAY #68448 /* ~Привет, <CHARNAME>!~ [BD68448] */
  IF ~~ THEN REPLY #68449 /* ~Вогильн. Что я могу для тебя сделать?~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 38
  IF ~~ THEN REPLY #68450 /* ~Могучий Вогильн. Я хочу, чтобы ты стал членом моей партии. Что скажешь?~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 36
  IF ~~ THEN REPLY #68451 /* ~У меня нет эля.~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 46
  IF ~~ THEN REPLY #68452 /* ~Что ты хочешь?~ */ DO ~SetGlobal("bd_voghiln_mdd205","locals",1)
~ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #68453 /* ~Я бы сказал, что ты спросил как раз вовремя! Давай, друг мой, выпьем за эти новые рабочие отношения, йа? ~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.3
  SAY #68454 /* ~Ты можешь дать мне эля или информацию. Или и то, и то, если у тебя их в достатке, ха-ха!~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("corwin")
~ THEN GOTO 41
  IF ~  !Dead("jaheira")
~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 35.0 37.2
  SAY #68455 /* ~Друид, Джахейра. Она ведь замужем, йа? Как думаешь, она СОВСЕМ замужем, или только НЕМНОГО замужем?~ */
  IF ~~ THEN REPLY #68456 /* ~Она полностью предана своему мужу.~ */ GOTO 40
  IF ~  BeenInParty("corwin")
~ THEN REPLY #68457 /* ~Что касается тебя, она замужем достаточно, если ты меня понимаешь.~ */ GOTO 39
  IF ~  !BeenInParty("corwin")
~ THEN REPLY #68457 /* ~Что касается тебя, она замужем достаточно, если ты меня понимаешь.~ */ GOTO 48
  IF ~  Dead("jaheira")
~ THEN REPLY #68458 /* ~Она мертва.~ */ GOTO 40
  IF ~~ THEN REPLY #68459 /* ~Спроси ее и узнаешь.~ */ GOTO 47
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #68460 /* ~Хорошо, очень хорошо для нее. И для него, йа? Ха-ха! ~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 38.0 38.3
  SAY #68461 /* ~Ах. Какая жалость. Итак, чем я могу помочь?~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
  IF ~  BeenInParty("safana")
~ THEN GOTO 63
  IF ~  BeenInParty("neera")
~ THEN GOTO 61
  IF ~  BeenInParty("viconia")
~ THEN GOTO 58
  IF ~  BeenInParty("dynaheir")
~ THEN GOTO 55
  IF ~  BeenInParty("corwin")
~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 37.1 39.0 40.6
  SAY #68462 /* ~Это капитан Пламенного Кулака Шаэль Корвин, йа? Она занята, ты не знаешь?~ */
  IF ~~ THEN REPLY #68463 /* ~Единственный интерес Корвин - её работа. Отвлекать её от неё...? Не лучшая идея.~ */ GOTO 42
  IF ~~ THEN REPLY #68464 /* ~Держал бы ты свои лапы подальше от неё, потому что мне кажется, что тебе больше нравится, когда они объединены с твоим телом.~ */ GOTO 43
  IF ~  Dead("corwin")
~ THEN REPLY #68465 /* ~Она мертва.~ */ GOTO 54
  IF ~~ THEN REPLY #68466 /* ~Я не знаю и не желаю знать.~ */ GOTO 27
END

IF ~~ THEN BEGIN 42 // from: 41.0 55.0
  SAY #68467 /* ~Не лучшая идея, говоришь? Ха-ха! Может быть, старый Вогильн сам это выяснит...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.1
  SAY #68468 /* ~Потеря их была бы трагедией. Эти пальцы легендарные.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #68469 /* ~Капитан Корвин узнает почему, прежде чем это закончится, или я не Вогильн Могучий!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #68470 /* ~Тогда я сам это выясню. Старый Вогильн любит загадки.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 46 // from: 35.2
  SAY #68471 /* ~Эх. Было приятно с тобой пообщаться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 38.4
  SAY #68472 /* ~Ага. Да, это хорошая идея. Так и сделаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from: 38.2 61.3 63.4
  SAY #68473 /* ~Ха-ха-ха! Старый Вогильн хорошо тебя понимает! Хотя, если ты хочешь объяснить это подробнее, Старый Вогильн поймет...~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #68474 /* ~Нет? Ну ладно тогда.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 37.0 40.0 54.0 57.0 59.0 60.0 62.0 63.2 65.0 66.0
  SAY #68475 /* ~Где старый Воглин может найти для себя выпивки?~ */
  IF ~~ THEN REPLY #68476 /* ~Поговори с Белегармом. Он снабжает остальную часть каравана.~ */ GOTO 51
  IF ~~ THEN REPLY #68477 /* ~Присоединяйся ко мне. Мы быстро найдём тебе что-нибудь достойное, чтобы выпить.~ */ GOTO 53
  IF ~~ THEN REPLY #68478 /* ~Ты и так уже более, чем достаточно выпил, пьяный мужлан.~ */ GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #68479 /* ~Очень хорошо, ОЧЕНЬ хорошо. Я немедленно отыщу этого парня. Прощайте.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from: 50.2
  SAY #68480 /* ~Видимо, ответ - «нет» тогда. Мы ещё поговорим позже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from: 50.1
  SAY #68481 /* ~Вогильну нравится ход твоих мыслей. Йа, я присоединюсь к тебе. Теперь давай найдём немного эля и выпьем за наше новое единство!~ */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 41.2
  SAY #68482 /* ~Отчаянные времена требуют отчаянных мер. Но Вогильн ещё не совсем в отчаянии, ха-ха-ха!~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
  IF ~  BeenInParty("safana")
~ THEN GOTO 63
  IF ~  BeenInParty("neera")
~ THEN GOTO 61
  IF ~  BeenInParty("viconia")
~ THEN GOTO 58
  IF ~  BeenInParty("dynaheir")
~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 40.5 54.5
  SAY #68483 /* ~Темнокожая девка со странной манерой речи... её зовут Динахейр, йа? Она — пылкая, а Вогильну как раз прохладно, если ты понимаешь, о чём я.~ */
  IF ~~ THEN REPLY #68484 /* ~Найди кого-то другого, чтобы согреть себя, мой друг. Роман с Динахейр? Это не очень хорошая идея.~ */ GOTO 42
  IF ~~ THEN REPLY #68485 /* ~На данный момент, я просто предполагаю, что всё, что ты говоришь, ведёт лишь к одному. Я не думаю, что ты хочешь узнать, насколько огненной может быть Динахейр.~ */ GOTO 57
  IF ~  Dead("dynaheir")
~ THEN REPLY #68486 /* ~Боюсь, ты не получишь много тепла от неё. Она мертва.~ */ GOTO 57
  IF ~~ THEN REPLY #68487 /* ~Если ты её хочешь, почему ты говоришь со мной?~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.3 58.3
  SAY #68488 /* ~Это хороший вопрос. Действительно, почему?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from: 55.1 55.2
  SAY #68489 /* ~Какая жалость. Но жизнь продолжается, как и могучий Вогильн.~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
  IF ~  BeenInParty("safana")
~ THEN GOTO 63
  IF ~  BeenInParty("neera")
~ THEN GOTO 61
  IF ~  BeenInParty("viconia")
~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 40.4 54.4 57.4
  SAY #68490 /* ~Девка дроу, Викония. Она только и делает, что оскорбляет меня с тех пор, как мы встретились. Вогильн любит плохих девочек.~ */
  IF ~~ THEN REPLY #68491 /* ~Тебе не понравится настолько плохая.~ */ GOTO 59
  IF ~~ THEN REPLY #68492 /* ~Не думаю, что ты ей нравишься. И не думаю, что ты захочешь узнать, насколько сильно ты ей не нравишься.~ */ GOTO 60
  IF ~  Dead("viconia")
~ THEN REPLY #68493 /* ~Больше она тебя не оскорбит. Она мертва.~ */ GOTO 60
  IF ~~ THEN REPLY #68494 /* ~Если ты думаешь, что сможешь обратить на себя внимание Виконии, почему ты говоришь со мной?~ */ GOTO 56
END

IF ~~ THEN BEGIN 59 // from: 58.0 61.0
  SAY #68495 /* ~Похоже на то, что сегодня не день Вогильна.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 60 // from: 58.1 58.2
  SAY #68495 /* ~Похоже на то, что сегодня не день Вогильна.~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
  IF ~  BeenInParty("safana")
~ THEN GOTO 63
  IF ~  BeenInParty("neera")
~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 40.3 54.3 57.3 60.3
  SAY #68497 /* ~Дикий маг, Нира. Она немного меньше, чем любит Вогильн, но в шторм любая гавань хороша, йа? Эльфийка сойдёт на худой конец.~ */
  IF ~~ THEN REPLY #68498 /* ~С ней, это тоже самое, что играть с огнём. В прямом смысле. На твоём месте, я бы держался подальше от неё.~ */ GOTO 59
  IF ~~ THEN REPLY #68499 /* ~Она полуэльфийка. И она ничего не сделает или не подойдёт для тебя.~ */ GOTO 62
  IF ~  Dead("neera")
~ THEN REPLY #68500 /* ~Она мертва.~ */ GOTO 62
  IF ~~ THEN REPLY #68501 /* ~Ты и Нира? Вот это мне хотелось бы увидеть.~ */ GOTO 48
END

IF ~~ THEN BEGIN 62 // from: 61.1 61.2
  SAY #68502 /* ~Ну ладно, всё это неважно. В море полно рыбы.~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
  IF ~  BeenInParty("safana")
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 40.2 54.2 57.2 60.2 62.2
  SAY #68503 /* ~Вогильну нравится, как на него смотрит Сафана. Как будто говорит: «Подойди сюда». Я бы поставил на это свою жизнь.~ */
  IF ~~ THEN REPLY #68504 /* ~Будешь играть с Сафаной и, возможно, это произойдёт.~ */ GOTO 64
  IF ~  BeenInParty("mkhiin")
~ THEN REPLY #68505 /* ~Ты вполне может быть рискуешь своей жизнью, ухаживая за ней. Она... непредсказуемая.~ */ GOTO 66
  IF ~  !BeenInParty("mkhiin")
~ THEN REPLY #68505 /* ~Ты вполне может быть рискуешь своей жизнью, ухаживая за ней. Она... непредсказуемая.~ */ GOTO 50
  IF ~  Dead("safana")
~ THEN REPLY #68506 /* ~Она мертва.~ */ GOTO 65
  IF ~~ THEN REPLY #68507 /* ~У тебя, возможно, есть шанс с ней. Безусловно, её жизнь была гораздо хуже, чем твоя.~ */ GOTO 48
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #68508 /* ~Ха-ха! Что такое жизнь без риска? Не жизнь вовсе, скажу я. Да, я думаю, что поговорю с девкой. Это должно быть интересно...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from: 63.3
  SAY #68509 /* ~Ах! Что не так с девками в наши дни?~ */
  IF ~~ THEN GOTO 50
  IF ~  BeenInParty("mkhiin")
~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 40.1 54.1 57.1 60.1 62.1 63.1 65.1
  SAY #68510 /* ~Возможно я и гоблинка...? Нет. Есть границы, даже для Вогильна.~ */
  IF ~~ THEN GOTO 50
END

IF ~  Global("chapter","global",9)
GlobalGT("bd_bridgefort_plot","global",31)
GlobalLT("bd_voghiln_join","global",2)
~ THEN BEGIN 67 // from:
  SAY #42414 /* ~Ах, спасите<PRO_SONDAUGHTER> Врат Балдура... и спасите<PRO_SONDAUGHTER> Бриджфорта! Выпей со мной!~ [BD42414] */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #42415 /* ~Еще успеется, друг мой. Сейчас я хочу, чтобы ты присоединился ко мне в моих путешествиях.~ */ GOTO 71
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #42415 /* ~Еще успеется, друг мой. Сейчас я хочу, чтобы ты присоединился ко мне в моих путешествиях.~ */ GOTO 70
  IF ~  Global("bd_voghiln_join","global",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42416 /* ~Прости меня, друг мой. Не думаю, что мы знакомы.~ */ EXTERN ~BDJAHEIJ~ 19
  IF ~  Global("bd_voghiln_join","global",0)
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42416 /* ~Прости меня, друг мой. Не думаю, что мы знакомы.~ */ GOTO 69
  IF ~  Global("bd_voghiln_join","global",1)
~ THEN REPLY #42417 /* ~Я помню, что мы встречались, но я мало о тебе знаю.~ */ GOTO 69
  IF ~~ THEN REPLY #42418 /* ~Я пас и тебе советую.~ */ GOTO 72
END

IF ~  Global("chapter","global",9)
GlobalLT("bd_bridgefort_plot","global",32)
GlobalLT("bd_voghiln_join","global",2)
~ THEN BEGIN 68 // from:
  SAY #42419 /* ~Ах, спасите<PRO_SONDAUGHTER> Врат Балдура! Выпей со мной!~ [BD42419] */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #42420 /* ~Еще успеется, друг мой. Сейчас я хочу, чтобы ты присоединился ко мне в моих путешествиях.~ */ GOTO 71
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #42420 /* ~Еще успеется, друг мой. Сейчас я хочу, чтобы ты присоединился ко мне в моих путешествиях.~ */ GOTO 70
  IF ~  Global("bd_voghiln_join","global",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42421 /* ~Прости меня, друг мой. Не думаю, что мы знакомы.~ */ EXTERN ~BDJAHEIJ~ 19
  IF ~  Global("bd_voghiln_join","global",0)
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42421 /* ~Прости меня, друг мой. Не думаю, что мы знакомы.~ */ GOTO 69
  IF ~  Global("bd_voghiln_join","global",1)
~ THEN REPLY #42422 /* ~Я помню, что мы встречались, но я мало о тебе знаю.~ */ GOTO 69
  IF ~~ THEN REPLY #42423 /* ~У меня есть другие дела, требующие моего внимания... и у тебя, пожалуй, тоже.~ */ GOTO 73
END

IF ~~ THEN BEGIN 69 // from: 67.3 67.4 68.3 68.4
  SAY #42424 /* ~Ты имеешь честь разговаривать с Могучим Вогильном, убийцей клана Кошмаров, гордостью Десяти Городов!~ [BD42424] */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #42425 /* ~Рад встрече, Вогильн из Десяти Городов. Я пытаюсь победить Каэлар Аргент. Не хочешь присоединиться ко мне?~ */ GOTO 71
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #42425 /* ~Рад встрече, Вогильн из Десяти Городов. Я пытаюсь победить Каэлар Аргент. Не хочешь присоединиться ко мне?~ */ GOTO 70
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #42426 /* ~Возможно, ты захочешь добавить Драконье Копье к своим подвигам? Каэлар и ее крестовый поход ждут.~ */ GOTO 71
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #42426 /* ~Возможно, ты захочешь добавить Драконье Копье к своим подвигам? Каэлар и ее крестовый поход ждут.~ */ GOTO 70
  IF ~~ THEN REPLY #42427 /* ~Мы явно получаем удовольствие от совершенно разных вещей. Не буду мешать тебе веселиться.~ */ GOTO 73
END

IF ~~ THEN BEGIN 70 // from: 67.1 68.1 69.1 69.3
  SAY #42429 /* ~Вогильн любит хорошие сражения, и, похоже, у тебя их достаточно. Йа! Я присоединюсь к тебе... как только допью свою кружку.~ [BD42429] */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59740,INFO)
PlaySound("GULP")
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 67.0 68.0 69.0 69.2
  SAY #42430 /* ~Путешествовать с такой прекрасной женщиной очень понравится Вогильну. Но сначала тост, а затем, мы выступим против освободительного похода!~ [BD42430] */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59740,INFO)
PlaySound("GULP")
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 67.5
  SAY #42431 /* ~Тебе же хуже. Мне осталось не много, потому что я отправляюсь в Драконье Копьё вместе с Пламенным Кулаком. Мы будем выпивать в лагере, йа? Йа!~ [BD42431] */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59710,INFO)
~ EXIT
  IF ~  OR(2)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,CHAOTIC_NEUTRAL)
~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59739,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 73 // from: 68.5 69.4
  SAY #42433 /* ~Прощай, <PRO_GIRLBOY>.~ [BD42433] */
  IF ~~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59710,INFO)
~ EXIT
  IF ~  OR(2)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,CHAOTIC_NEUTRAL)
~ THEN DO ~SetGlobal("bd_voghiln_join","global",2)
AddJournalEntry(59739,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #42436 /* ~Не так хорошо, как мне бы хотелось. Ты Кхалид, йа? Не бойся, друг мой... честь справедливой Джахейры осталась барьером, через который мне не удалось проникнуть.~ [BD42436] */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 21
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_voghiln_romanceactive","global",2)
~ THEN BEGIN 75 // from:
  SAY #54132 /* ~Несмотря на то, что у нас у обоих были трудные времена, возможно, это станет самым сложным, йа?~ [BD54132] */
  IF ~~ THEN REPLY #54133 /* ~Сложным для меня, или для тебя? Ты выглядишь поникшим.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 76
  IF ~~ THEN REPLY #54134 /* ~Вогильн, я не убивала эту девочку. Я клянусь.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 80
  IF ~~ THEN REPLY #54135 /* ~Нет, я бы сказала, что ад был самым тяжёлым. Это сложно, но я справлюсь с этим.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #54136 /* ~Мне... грустно, друг мой. Я всегда был готов поднять настроение шуткой или песней, но сейчас... Вогильн Могучий пуст.~ [BD54136] */
  IF ~~ THEN GOTO 79
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 75.2
  SAY #54137 /* ~Всегда прагматичная, йа? Ты смотришь на свою ситуацию с такими ясными глазами. Но при виде тебя Могучему Вогильну становится печально.~ [BD54137] */
  IF ~~ THEN GOTO 79
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 76.1 77.1
  SAY #70309 /* ~Ты — победите<PRO_SONDAUGHTER>... спасите<PRO_SONDAUGHTER>! Ты защитил<PRO_HIMHER> Побережье Меча от Саревока, Каэлар, орд Девяти Кругов Ада! «Как кто-то может подозревать тебя в подобном преступлении?» говорю я, представляя дело Совету Четверых.~ */
  IF ~~ THEN GOTO 81
END

IF ~~ THEN BEGIN 79 // from: 76.0 77.0
  SAY #54138 /* ~Я должен знать, <CHARNAME>. Доказательства кажутся столь очевидны, но... ты убила Ски?~ [BD54138] */
  IF ~~ THEN REPLY #54139 /* ~Нет. Не убивала.~ */ GOTO 80
  IF ~~ THEN REPLY #54140 /* ~Разве мои слова буду что-то значит? Как ты уже сказал, доказательства столь очевидны.~ */ GOTO 82
  IF ~~ THEN REPLY #54141 /* ~Если бы я сказала да, ты мне поверил бы?~ */ GOTO 82
END

IF ~~ THEN BEGIN 80 // from: 75.1 79.0 83.1
  SAY #54142 /* ~От твоих слова будто груз с сердца Вогильна свалился. Я отказывался верить, что ты способна на такое.~ [BD54142] */
  IF ~~ THEN REPLY #54143 /* ~Ты можешь вытащить меня отсюда?~ */ GOTO 81
  IF ~~ THEN REPLY #54144 /* ~Тогда спи спокойно, потому что я невиновна. Однако, я всё ещё заперта.~ */ GOTO 81
  IF ~~ THEN REPLY #54145 /* ~От твоего сострадания и двух золотых можно купить только чашу вина. Что мне нужно, так это выбраться отсюда.~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 78.0 80.0 80.1 80.2
  SAY #54146 /* ~Увы, я всего лишь скальд. Конечно, могучий скальд, но Герцог Сильвершилд проигнорирует все мои милые слова.~ [BD54146] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 82 // from: 79.1 79.2
  SAY #54147 /* ~Я видел своими собственными глазами окровавленное тело девочки, йа? И кинжал был в твоей руке, когда ты стоял<PRO_HIMHER> над её трупом.~ [BD54147] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #54148 /* ~Ты способна на такое? Вогильн не хочет в это верить. Тем не менее, есть кто-то, кто говорит, что зло и хаос всегда будут жить в сердце отпрыска Баала.~ [BD54148] */
  IF ~~ THEN REPLY #54149 /* ~Тогда нам больше не о чем говорить.~ */ GOTO 88
  IF ~~ THEN REPLY #54150 /* ~Но я НЕВИНОВНА, Вогильн. Клянусь.~ */ GOTO 80
  IF ~~ THEN REPLY #54151 /* ~Если ты не можешь мне помочь, уходи. Мне не нужно, чтобы ты тут стоял и жалел себя, в то время как я гнию в этой камере.~ */ GOTO 88
END

IF ~~ THEN BEGIN 84 // from: 81.0
  SAY #54152 /* ~Хуже того, мои попытки освободить тебя навели бы подозрение на самого Вогильна! Ходят слухи, что я, возможно, помог тебе, что наша близость ослепила меня к твоей истинной сущности.~ [BD54152] */
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #54153 /* ~Тогда... тебе стоит убираться отсюда, Вогильн. Беги, пока тебя не бросили в соседнюю камеру.~ */ GOTO 86
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #54153 /* ~Тогда... тебе стоит убираться отсюда, Вогильн. Беги, пока тебя не бросили в соседнюю камеру.~ */ GOTO 85
  IF ~~ THEN REPLY #54154 /* ~Не будь трусом, Вогильн. Останься здесь и сражайся за меня!~ */ GOTO 85
  IF ~~ THEN REPLY #54155 /* ~Я не удивлена. Эти сплетни в суде уже какое-то время ходят из-за этих новостей.~ */ GOTO 87
END

IF ~~ THEN BEGIN 85 // from: 84.1 84.2 87.0
  SAY #54156 /* ~Мне нужно идти. Я не смогу помочь тебе, если я тоже окажусь за решёткой. Но никогда не сомневайся, леди - ты останешься в моих мыслях. Навсегда.~ [BD54156] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 86 // from: 84.0 87.1
  SAY #70310 /* ~Никогда не сомневайтесь, леди, что вы останетесь в моих мыслях. Навсегда.~ [BD70310] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 84.3
  SAY #54157 /* ~Боюсь, мне пора. Меня также подозревают. Ходят слухи, что я, возможно, помог тебе, что наша близость ослепила меня к твоей истинной сущности.~ [BD54157] */
  IF ~~ THEN GOTO 85
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 86
END

IF ~~ THEN BEGIN 88 // from: 83.0 83.2
  SAY #54158 /* ~Мне нужно идти, но никогда не сомневайся — ты останешься в моих мыслях. Ты оставил свой след в жизни Вогильна, йа? Навсегда.~ [BD54158] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_safana_romanceactive","global",1)
Global("bd_SafanaRomance4","GLOBAL",0)
Global("bd_SafanaRomance3Voghiln","GLOBAL",1)
~ THEN BEGIN 89 // from:
  SAY #53611 /* ~Я услышал, что тебе может понадобиться услуги скальда, йа? Ты должен сочинить поэму для прекрасной Сафаны?~ [BD53611] */
  IF ~~ THEN DO ~SetGlobal("bd_SafanaRomance3Voghiln","GLOBAL",2)
~ GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #53613 /* ~Красивый стих для прекрасной леди! Это отличная задача, и ты можешь быть уверен в этом.~ [BD53613] */
  IF ~~ THEN REPLY #53614 /* ~Не мог бы ты написать её для меня? Сафане не навредит то, чего она не знает.~ */ GOTO 91
  IF ~~ THEN REPLY #53615 /* ~Я надеялся, что ты дашь мне несколько советов.~ */ GOTO 91
  IF ~~ THEN REPLY #53616 /* ~Забудь, я сам постараюсь во всём разобраться.~ */ GOTO 98
END

IF ~~ THEN BEGIN 91 // from: 90.0 90.1
  SAY #53617 /* ~Чернила будут течь из моего пера, когда я буду писать о такой, как она. Эти волосы... эти губы. Она - женщина, которую нужно держать обеими руками.~ [BD53617] */
  IF ~~ THEN REPLY #53618 /* ~Да, точно, она ещё тот подарок.~ */ GOTO 92
  IF ~~ THEN REPLY #53619 /* ~Не мог бы ты написать поэму для меня? Просто убедись, что Сафана не узнает; она будет в ярости.~ */ GOTO 93
  IF ~~ THEN REPLY #53620 /* ~Не мог бы ты помочь мне написать поэму?~ */ GOTO 95
END

IF ~~ THEN BEGIN 92 // from: 91.0
  SAY #53621 /* ~Вот, видишь? Ты уже писатель! Ха!~ [BD53621] */
  IF ~~ THEN REPLY #53619 /* ~Не мог бы ты написать поэму для меня? Просто убедись, что Сафана не узнает; она будет в ярости.~ */ GOTO 93
  IF ~~ THEN REPLY #53620 /* ~Не мог бы ты помочь мне написать поэму?~ */ GOTO 95
  IF ~~ THEN REPLY #53622 /* ~Забудь, я сам постараюсь во всём разобраться.~ */ GOTO 98
END

IF ~~ THEN BEGIN 93 // from: 91.1 92.0
  SAY #53623 /* ~Считай, что это уже сделано, мой друг. Я пишу поэму любви больше, чем кто-либо другой подобный. Позволь мне взять перо и бумагу и...~ [BD53623] */
  IF ~~ THEN GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #53624 /* ~Вот! Ода для пышногрудой красавицы! С этим в руке ты обязательно покоришь её.~ [BD53624] */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC27",Player1,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 91.2 92.1
  SAY #53625 /* ~Всё, что тебе нужно сделать, это заглянуть внутрь своего сердца. Что оно говорит тебе? Что оно шепчет о твоей возлюбленной?~ [BD53625] */
  IF ~~ THEN REPLY #53626 /* ~Она не моя возлюбленная.~ */ GOTO 96
  IF ~~ THEN REPLY #53627 /* ~Мое сердце часто тёмное. Я не думаю, что я должен внимательно прислушиваться.~ */ GOTO 96
  IF ~~ THEN REPLY #53628 /* ~В этом нет смысла.~ */ GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 95.0 95.1 95.2
  SAY #53629 /* ~Я не могу сказать тебе, что писать. Она сразу узнает мои слова. Пиши, что ты действительно чувствуешь, и это будет поэма.~ [BD53629] */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #53630 /* ~О, и не заканчивай ни одной из своих строк «апельсином». Плохая идея.~ [BD53630] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 98 // from: 90.2 92.2
  SAY #53631 /* ~Как пожелаешь, мой компаньон.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 99 // from:
  SAY #57167 /* ~Говори, <CHARNAME>. Чем Лусканский Лев может быть полезен на данный момент?~ [BD57167] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #57168 /* ~Мне пригодились бы твои таланты в моей группе, Вогильн. Присоединишься ко мне?~ */ GOTO 101
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #57168 /* ~Мне пригодились бы твои таланты в моей группе, Вогильн. Присоединишься ко мне?~ */ GOTO 100
  IF ~~ THEN REPLY #57169 /* ~Я рад, что ты предложил это. Мне как раз сейчас нужно найти человека, который любит драться и пить, и по вполне очевидным причинам, уверен что он неотразим для женщин. Тебе он никого не напоминает?~ */ GOTO 102
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #57170 /* ~Честно говоря, пока что ты ничем не можешь быть мне полезен, Вогильн.~ */ GOTO 106
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #57170 /* ~Честно говоря, пока что ты ничем не можешь быть мне полезен, Вогильн.~ */ GOTO 105
  IF ~~ THEN REPLY #57171 /* ~Тогда уходи. Сейчас же.~ */ GOTO 106
END

IF ~~ THEN BEGIN 100 // from: 99.1 102.1 103.1
  SAY #57172 /* ~Старый Вогильн редко отказывает дамам. Йа! Я присоединюсь к тебе. А у тебя случайно нет эля? Или вина, Вогильн не придирчив, хо-хо!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 101 // from: 99.0 102.0 103.0
  SAY #57173 /* ~Йа, йа, Вогильн присоединится к тебе. А у тебя случайно нет ничего выпить?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 102 // from: 99.2
  SAY #57174 /* ~Вогхлину нравятся хорошие драки и он любит крепкие напитки. И увы, на самом деле дамы не могут устоять передо мной.~ */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #57175 /* ~Два из трёх, недурно. Не желаешь присоединится ко мне?~ */ GOTO 101
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #57175 /* ~Два из трёх, недурно. Не желаешь присоединится ко мне?~ */ GOTO 100
  IF ~~ THEN REPLY #57176 /* ~Ты в самом деле в это веришь?~ */ GOTO 103
  IF ~~ THEN REPLY #57177 /* ~Я ухожу прямо сейчас.~ */ GOTO 104
END

IF ~~ THEN BEGIN 103 // from: 102.2
  SAY #57178 /* ~Непроста жизнь Вогильна. Девушки, дамы, женщины, ох.~ */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #57179 /* ~Что ж, всё равно присоединяйся ко мне.~ */ GOTO 101
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #57179 /* ~Что ж, всё равно присоединяйся ко мне.~ */ GOTO 100
  IF ~~ THEN REPLY #57180 /* ~Да, разговор закончен.~ */ GOTO 104
  IF ~~ THEN REPLY #57181 /* ~Больше мне нечего тебе сказать.~ */ GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 102.3 103.2 103.3
  SAY #57182 /* ~Это хорошо. От всей этой болтовни у меня во рту пересохло. Время для выпивки... но когда время не для неё? Хо хо!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from: 99.4
  SAY #57183 /* ~Как скажешь... но ты не понимаешь от чего отказываешься. Хо хо!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from: 99.3 99.5
  SAY #57184 /* ~Хо-хо. Ты дразнишь старика Вогильна. Йа, очень хорошо. Хо-хо-хо!~ */
  IF ~~ THEN EXIT
END
