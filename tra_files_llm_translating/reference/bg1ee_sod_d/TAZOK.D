// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TAZOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TAZOK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 29 even though they appear after this state */
~  False()
NumTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",5)
~ THEN BEGIN 0 // from:
  SAY #1901 /* ~В каком смысле, пленник?! Никто не должен знать о лагере! НИКТО!~ */
  IF ~~ THEN EXTERN ~RAIKEN~ 14
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1902 /* ~Тем более <PRO_HISHER> надо убить! Мне за это голову оторвут! Убейте <PRO_HISHER>, сейчас же! Хотя нет, я лучше сделаю это сам! Вам, идиотам, ничего нельзя доверить!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1903 /* ~Хочешь — молчи, хочешь — говори, делай что угодно. Ты всё равно умрешь!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 29 even though they appear after this state */
~  False()
NumTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #1904 /* ~Новобранцы?! У нас тайная операция, а ты нанимаешь тех, кого грабишь?! Во имя Нижних Планов, мы платим Черным Когтям за прикрытие, а ты развел сигнальный костер!~ */
  IF ~~ THEN EXTERN ~RAIKEN~ 15
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1905 /* ~ТЕБЕ НЕ НАДО ДУМАТЬ! ДУМАЮ ЗДЕСЬ Я! Я сам <PRO_HISHER> допрошу, и если выяснится, что ты ошибался на счет н<PRO_HISHER>, ты тоже умрешь!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #1906 /* ~Скажу прямо: ты мне не нравишься! Назови мне хоть одну причину, почему мне не сварить тебя заживо, а кожу не пустить на пеленки для своих малышей? Кто ты, и с чего я должен позволить тебе вступить в наши ряды?!~ */
  IF ~~ THEN REPLY #2321 /* ~Я из простого торгового сословия. Твои бандиты напали на меня по пути во Врата Балдура, а поскольку мне не по силам было с ними справиться, то лучшим вариантом оставалось присоединиться к ним.~ */ GOTO 6
  IF ~~ THEN REPLY #2322 /* ~Эй, иди и пугай школьниц. Я могу понаставить тебе таких синяков, что мало не покажется, поэтому-то тебе и нужны такие, как я!~ */ GOTO 7
  IF ~~ THEN REPLY #2323 /* ~У меня достаточно навыков, хорошее вооружение, и я всегда использую любую возможность, которая подвернется! И какая работа мне подойдет? Ползать по подземельям? Это удел дураков!~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #1907 /* ~Никогда еще не встречал «обычных» торговцев вооруженных до зубов! Больше похоже, что ты надираешь задницы, а не торгуешь побрякушками! Я думаю, ты лжешь! Я ДУМАЮ, ТЫ УМРЕШЬ!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #1908 /* ~Ты хвастаешься! Пожалуй, ты даже СЛИШКОМ сильно хвастаешься! Думаю, нам стоит проверить, кто тут круче! Доставай оружие и закрой рот, пока я САМ не заткнул его тебе!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 29 even though they appear after this state */
~  Global("FindBandits","GLOBAL",0)
HPPercentLT(Myself,50)
Global("FoughtTazok","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #1909 /* ~Ого! А ты неплохо дерешься. Похоже, ты умеешь за себя постоять. Думаю, разбойн<MANWOMAN> из тебя выйдет на славу. Ладно, можешь свободно перемещаться по лагерю. У меня есть кое-какие дела, но Арденор и Таургоз будут следить за тобой!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
ClearAllActions()
SetGlobal("BeatTazok","GLOBAL",1)
ChangeEnemyAlly(Myself,NEUTRAL)
SetGlobal("FoughtTazok","GLOBAL",1)
~ JOURNAL #27469 /* ~Тазок и бандиты
Тазок позволил мне остаться в лагере бандитов, но велел своим подчиненным не спускать с меня глаз.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #1910 /* ~Хм-м-м. В твоих словах есть смысл, но у меня и так много неплохих воинов. Зачем мне ты?!~ */
  IF ~~ THEN REPLY #2324 /* ~Ты же должен понимать, что тебе нужна любая помощь, которую ты можешь получить, особенно после потери Мулахея в шахтах Нашкеля.~ */ GOTO 10
  IF ~~ THEN REPLY #2325 /* ~Ты ведь не станешь довольствоваться малым, если можешь получить намного больше?~ */ GOTO 11
  IF ~~ THEN REPLY #2326 /* ~Мне что, надо всё разжевывать?! Неужели твоя тупая полуогрова голова не видит моих очевидных талантов? Ты просто дурак, раз не хочешь брать меня!~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #1911 /* ~НИКТО ОБ ЭТОМ НЕ ЗНАЕТ! Раз ты знаешь, значит это твоих рук дело! Я заберу твою голову, чтобы проверить, узнает ли тебя кто-нибудь!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #1912 /* ~А? Не сомневаюсь, на словах тебе нет равных. Но лучше бы так было и в бою, потому что в противном случае, ты умрешь. Можешь свободно перемещаться по лагерю. Но если я услышу хоть ОДНУ жалобу на тебя от Арденора или Таургоза, я лично скормлю твою печень воронам!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #1913 /* ~Может, я и не самый умный, но болтливых хвастунов чую за версту! На твоем месте я бы не стал злить очень большого и вспыльчивого полуогра! Доставай оружие и закрой пасть, пока я САМ не заткнул ее тебе!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 29 even though they appear after this state */
~  Global("BeatTazok","GLOBAL",1)
~ THEN BEGIN 13 // from: 8.0 11.0
  SAY #1914 /* ~Я забираю патруль, и сегодня вечером отправляюсь в шахты! Как следует присматривайте за торговыми маршрутами, и когда дело будет сделано, все получат дополнительную плату! Я ухожу.~ */
  IF ~~ THEN DO ~EndCutSceneMode()
SetGlobal("BeatTazok","GLOBAL",1)
ActionOverride("Bandit2",EscapeArea())
ActionOverride("Bandit4",EscapeArea())
ActionOverride("Bandcap",EscapeArea())
ActionOverride("Teven",EscapeArea())
ActionOverride("Raiken",EscapeArea())
ActionOverride("Banditcr",EscapeArea())
EscapeArea()
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #1916 /* ~Тупица! Ты, видимо, совсем без мозгов раз нападаешь на меня, когда вокруг полно моих ребят! В атаку! Я хочу видеть <HISHER> труп!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #2164 /* ~Тем более <PRO_HISHER> надо убить! Мне за это голову оторвут! Убейте <PRO_HISHER>, сейчас же! Хотя нет, я лучше сделаю это сам! Вам, идиотам, ничего нельзя доверить!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #2165 /* ~Хочешь — молчи, хочешь — говори, делай что угодно. Ты всё равно умрешь!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 29 even though they appear after this state */
~  False()
NumTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #2166 /* ~Новобранцы?! У нас тайная операция, а ты нанимаешь тех, кого грабишь?! Во имя Нижних Планов, мы платим Черным Когтям за прикрытие, а ты развел сигнальный костер!~ */
  IF ~~ THEN EXTERN ~TEVEN~ 16
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 12
END

IF ~~ THEN BEGIN 18 // from:
  SAY #2167 /* ~ТЕБЕ НЕ НАДО ДУМАТЬ! ДУМАЮ ЗДЕСЬ Я! Я сам <PRO_HISHER> допрошу, и если выяснится, что ты ошибался на счет н<PRO_HISHER>, ты тоже умрешь!~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #2168 /* ~Скажу прямо: ты мне не нравишься! Назови мне хоть одну причину, почему мне не сварить тебя заживо, а кожу не пустить на пеленки для своих малышей? Кто ты, и с чего я должен позволить тебе вступить в наши ряды?!~ */
  IF ~~ THEN REPLY #2327 /* ~Я из простого торгового сословия. Твои бандиты напали на меня по пути во Врата Балдура, а поскольку мне не по силам было с ними справиться, то лучшим вариантом оставалось присоединиться к ним.~ */ GOTO 20
  IF ~~ THEN REPLY #2328 /* ~Эй, иди и пугай школьниц. Я могу понаставить тебе таких синяков, что мало не покажется, поэтому-то, тебе и нужны такие, как я!~ */ GOTO 21
  IF ~~ THEN REPLY #2329 /* ~У меня достаточно навыков, хорошее вооружение, и я всегда использую любую возможность, которая подвернется! И какая работа мне подойдет? Ползать по подземельям? Это удел дураков!~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #2169 /* ~Никогда еще не встречал «обычных» торговцев вооруженных до зубов! Больше похоже, что ты надираешь задницы, а не торгуешь побрякушками! Я думаю, ты лжешь! Я ДУМАЮ, ТЫ УМРЕШЬ!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #2170 /* ~Ты хвастаешься! Пожалуй, ты даже СЛИШКОМ сильно хвастаешься! Думаю, нам стоит проверить, кто тут круче! Доставай оружие и закрой рот, пока я САМ не заткнул его тебе!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #2171 /* ~Ого! А ты неплохо дерешься. Похоже, ты умеешь за себя постоять. Думаю, разбойн<MANWOMAN> из тебя выйдет на славу. Ладно, можешь свободно перемещаться по лагерю. У меня есть кое-какие дела, но Арденор и Таургоз будут следить за тобой!~ */
  IF ~~ THEN DO ~SetGlobal("BeatTazok","GLOBAL",1)
ChangeEnemyAlly(Myself,NEUTRAL)
~ JOURNAL #27469 /* ~Тазок и бандиты
Тазок позволил мне остаться в лагере бандитов, но велел своим подчиненным не спускать с меня глаз.~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 19.2
  SAY #2172 /* ~Хм-м-м. В твоих словах есть смысл, но у меня и так много неплохих воинов. Зачем мне ты?!~ */
  IF ~~ THEN REPLY #2330 /* ~Ты же должен понимать, что тебе нужна любая помощь, которую ты можешь получить, особенно после потери Мулахея в шахтах Нашкеля.~ */ GOTO 24
  IF ~~ THEN REPLY #2331 /* ~Ты ведь не станешь довольствоваться малым, если можешь получить намного больше?~ */ GOTO 25
  IF ~~ THEN REPLY #2332 /* ~Мне что, надо всё разжевывать?! Неужели твоя тупая полуогрова голова не видит моих очевидных талантов? Ты просто дурак, раз не хочешь брать меня!~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #2173 /* ~НИКТО ОБ ЭТОМ НЕ ЗНАЕТ! Раз ты знаешь, значит это твоих рук дело! Я заберу твою голову, чтобы проверить, узнает ли тебя кто-нибудь!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #2174 /* ~А? Не сомневаюсь, на словах тебе нет равных. Но лучше бы так было и в бою, потому что в противном случае, ты умрешь. Можешь свободно перемещаться по лагерю. Но если я услышу хоть ОДНУ жалобу на тебя от Арденора или Таургоза, я лично скормлю твою печень воронам!~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #2175 /* ~Может, я и не самый умный, но болтливых хвастунов чую за версту! На твоем месте я бы не стал злить очень большого и вспыльчивого полуогра! Доставай оружие и закрой рот, пока еще можешь это сделать!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 22.0 25.0
  SAY #2176 /* ~Я забираю патруль, и сегодня вечером отправляюсь в шахты! Как следует присматривайте за торговыми маршрутами, и когда дело будет сделано, все получат дополнительную плату! Я ухожу.~ */
  IF ~~ THEN DO ~EndCutSceneMode()
SetGlobal("BeatTazok","GLOBAL",1)
ActionOverride("Bandit2",EscapeArea())
ActionOverride("Bandit4",EscapeArea())
ActionOverride("Bandcap",EscapeArea())
ActionOverride("Teven",EscapeArea())
ActionOverride("Raiken",EscapeArea())
ActionOverride("Banditcr",EscapeArea())
EscapeArea()
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #2178 /* ~Тупица! Ты, видимо, совсем без мозгов раз нападаешь на меня, когда вокруг полно моих ребят! В атаку! Я хочу видеть <HISHER> труп!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 29 // from:
  SAY #5764 /* ~Я принадлежу к Черным Когтям. Я знаю только, что нас нанял Зентарим, чтобы срывать поставки железа по всему Прибрежному Пути.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #8928 /* ~Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #8935 /* ~Бесполезная магия! Тазок смеется над тобой!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #8936 /* ~Бесполезная магия! Тазок смеется над тобой!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  False()
NumTimesTalkedTo(0)
Global("JoinedBandits","GLOBAL",4)
~ THEN BEGIN 33 // from:
  SAY #955 /* ~В каком смысле, пленн<PRO_MANWOMAN>?! Никто не должен знать о лагере! НИКТО!~ */
  IF ~~ THEN EXTERN ~TEVEN~ 15
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 12
END

IF ~~ THEN BEGIN 34 // from:
  SAY #32785 /* ~А? Ты кто?~ */
  IF ~~ THEN EXTERN ~KIVANJ~ 13
END

IF ~~ THEN BEGIN 35 // from:
  SAY #32787 /* ~Э-э, я много кого убил. Как ее звали?~ */
  IF ~~ THEN EXTERN ~KIVANJ~ 14
END

IF ~~ THEN BEGIN 36 // from:
  SAY #32789 /* ~А-а... теперь вспомнил. По мне, ты выглядишь непривычно без порезов и синяков! Вернулся за добавкой?~ */
  IF ~~ THEN EXTERN ~KIVANJ~ 15
END

IF ~~ THEN BEGIN 37 // from:
  SAY #32791 /* ~Ха! Удачи, жалкий эльф! Возможно, ты скоро встретишься со своей драгоценной подружкой!~ */
  IF ~~ THEN EXTERN ~KIVANJ~ 16
END

IF WEIGHT #7 ~  HPPercentLT(Myself,50)
Global("FoughtTazok","GLOBAL",0)
~ THEN BEGIN 38 // from:
  SAY #32892 /* ~Ого! А ты неплохо дерешься. Где же ты раньше был, эльф? Но хватит, у меня есть дела... я забираю патруль и отправляюсь в шахты. Мои бандиты тут разберутся.~ */
  IF ~~ THEN DO ~AddJournalEntry(32894,QUEST_DONE)
EraseJournalEntry(27212)
EraseJournalEntry(32760)
ChangeEnemyAlly(Myself,NEUTRAL)
SetGlobal("JoinedBandits","GLOBAL",0)
SetGlobal("FoughtTazok","GLOBAL",1)
ActionOverride("Bandit2",Enemy())
ActionOverride("Bandit4",Enemy())
ActionOverride("Bandcap",Enemy())
ActionOverride("Teven",Enemy())
ActionOverride("Raiken",Enemy())
ActionOverride("Banditcr",Enemy())
EscapeArea()
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
  IF ~  Global("bd_kivans_revenge","GLOBAL",1)
~ THEN DO ~AddJournalEntry(32893,QUEST_DONE)
EraseJournalEntry(27212)
EraseJournalEntry(32760)
ChangeEnemyAlly(Myself,NEUTRAL)
SetGlobal("JoinedBandits","GLOBAL",0)
SetGlobal("FoughtTazok","GLOBAL",1)
ActionOverride("Bandit2",Enemy())
ActionOverride("Bandit4",Enemy())
ActionOverride("Bandcap",Enemy())
ActionOverride("Teven",Enemy())
ActionOverride("Raiken",Enemy())
ActionOverride("Banditcr",Enemy())
EscapeArea()
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 17
END
