// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPDINGUE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPDINGUE~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 21.1
  SAY #29447 /* ~...день скоро наступит, и тогда Баэлот заплатит! Что такое? Очередное плененное ничтожество Темных Копей? Ты здесь, чтобы купить мои свитки?~ [BPG101] */
  IF ~~ THEN REPLY #29448 /* ~Мне нужны магические свитки, что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29449 /* ~Не подслушать твое бормотание с самим собой было выше моих сил.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #29450 /* ~Похоже, это один из тех неловких моментов, когда я чувствую, что лучше просто пойти мимо.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #29451 /* ~Я не бормочу! Я планирую. Я замышляю. И выжидаю своего часа.~ [BPG102] */
  IF ~~ THEN REPLY #29452 /* ~Для чего?~ */ GOTO 2
  IF ~~ THEN REPLY #29453 /* ~Вот теперь это разговор. Если у тебя есть план побега, я с тобой.~ */ GOTO 3
  IF ~~ THEN REPLY #29454 /* ~А между тем, может, просто продашь мне несколько свитков?~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #29455 /* ~Чтобы отомстить, конечно же! Заклятие обета Баэлота не может длиться вечно, что бы он там не говорил. Как только я буду волен делать то, что пожелаю, он заплатит за мое порабощение.~ [BPG103] */
  IF ~~ THEN REPLY #29456 /* ~Ты не единственный, кого он поработил.~ */ GOTO 4
  IF ~~ THEN REPLY #29457 /* ~Ты действительно думаешь, что сможешь справиться с ним сам?~ */ GOTO 4
  IF ~~ THEN REPLY #29458 /* ~Прекрасно. А теперь как насчет свитков?~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #29459 /* ~План побега? Я не говорил о побеге. Я намерен отомстить этому ужасному дроу.~ [BPG104] */
  IF ~~ THEN REPLY #29460 /* ~Превосходно. Я в деле.~ */ GOTO 5
  IF ~~ THEN REPLY #29461 /* ~Без обид, но я что-то не замечаю выстроившегося позади тебя войска.~ */ GOTO 4
  IF ~~ THEN REPLY #29462 /* ~Удачи тебе. А теперь по поводу свитков...~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1 3.1
  SAY #29463 /* ~Мне плевать на остальных. Я буду тем, кто выдавит последнюю каплю жизни из шеи этого волшебника, и горе тем, кто попытается незаметно украсть мою месть.~ [BPG105] */
  IF ~~ THEN REPLY #29464 /* ~Тогда не стану вмешиваться в твои дела.~ */ EXIT
  IF ~~ THEN REPLY #29465 /* ~Ты явно кажешься одержимым. Или возможно ты и ЕСТЬ одержимый. В любом случае давай сменим тему на свитки.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29466 /* ~Ты упоминал о каких-то свитках.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #29467 /* ~Мне не нужна помощь! Эта ярость копилась во мне так долго, что если я, наконец, дам ей волю, меня уже ничто не остановит.~ [BPG106] */
  IF ~~ THEN REPLY #29468 /* ~Дай-ка взглянуть на некоторые из свитков.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29469 /* ~Мне пора идти.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 6 // from: 21.2
  SAY #29470 /* ~Будь осторожнее, <CHARNAME>. С каждым боем ты всё больше злишь Баэлота. Вскоре он выставит против тебя непобедимого врага.~ [BPG201] */
  IF ~~ THEN REPLY #29448 /* ~Мне нужны магические свитки, что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29471 /* ~Это не беда. Кого бы он ни выставил против меня, я всех одолею.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 7
  IF ~~ THEN REPLY #29472 /* ~Возможно, если я перебью кучу его монстров, он так разозлится, что сам выйдет против меня.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 8
  IF ~~ THEN REPLY #29367 /* ~Мне пора идти.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1 9.2
  SAY #29473 /* ~Хвастовства тебе не занимать. Но это мало чем тебе поможет против безграничного запаса врагов Баэлота.~ [BPG202] */
  IF ~~ THEN REPLY #29448 /* ~Мне нужны магические свитки, что у тебя есть на продажу?~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29474 /* ~Было приятно провести с тобой время. Но на этом хватит.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #29475 /* ~Нет, это не будет никогда. Ни за что! Если кому-то из нас и суждено сразить в бою этого ненавистного дроу, это должно выпасть мене!~ [BPG203] */
  IF ~~ THEN REPLY #29448 /* ~Мне нужны магические свитки, что у тебя есть на продажу?~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29476 /* ~Кажется, тебе со своей яростью лучше где-нибудь уединиться. Так что оставлю вас одних.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 9 // from: 21.3
  SAY #29477 /* ~Я начинаю завидовать тебе, чужезем<MALEFEMALE>. Пока я незаметно вынашивал свою месть, тебе уже удалось пристыдить Баэлота на арене. Только смотри, не переусердствуй, а то еще невзначай накинешься на дроу прямо здесь.~ [BPG301] */
  IF ~~ THEN REPLY #29478 /* ~Хватит болтать. Покажи свои магические свитки.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29479 /* ~Что значит, не переусердствуй? Мне казалось, ты будешь рад, если кто-нибудь покарает Баэлота за его преступления.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 10
  IF ~~ THEN REPLY #29480 /* ~Ты слишком много говоришь для раздутого продавца. Я буду поступать так, как посчитаю нужным.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 7
  IF ~~ THEN REPLY #29643 /* ~Сейчас мне не нужны твои товары. Всего хорошего.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #29481 /* ~Баэлот заслужил моей мести еще задолго до того, как пересеклись ваши с ним пути. Если кому и суждено отомстить ему, это должно выпасть мене.~ [BPG302] */
  IF ~~ THEN REPLY #29478 /* ~Хватит болтать. Покажи свои магические свитки.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29482 /* ~«Это должно выпасть мне».~ */ GOTO 11
  IF ~~ THEN REPLY #29483 /* ~Скучно с тобой.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #29484 /* ~Это должно выпасть мене!~ [BPG303] */
  IF ~~ THEN REPLY #29478 /* ~Хватит болтать. Покажи свои магические свитки.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29485 /* ~Нет, ты не понял. «Это должно выпасть мне».~ */ GOTO 12
  IF ~~ THEN REPLY #29486 /* ~Мозгов у тебя не хватит для мести.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #29487 /* ~Нет, это ТЫ не понимаешь. Это должно выпасть МЕНЕ!~ [BPG304] */
  IF ~~ THEN REPLY #29478 /* ~Хватит болтать. Покажи свои магические свитки.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29488 /* ~Нет, видишь ли, как ты это произносишь, так уже давно не говорят. «Это должно выпасть мне».~ */ GOTO 13
  IF ~~ THEN REPLY #29489 /* ~*вздыхает*~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #29490 /* ~Не надо угрожать мне своими премудрыми словами!~ [BPG305] */
  IF ~~ THEN REPLY #29491 /* ~*вздыхает* Показывай свои магические свитки. Я исправлю грамматические ошибки.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29492 /* ~Знаешь что? Мне насрать.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("TIER","GLOBAL",3)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 14 // from: 21.4
  SAY #29493 /* ~Ты, наверное, очень гордишься собой. Что ж, долго это не продлится! Баэлот тебя на куски порвет!~ [BPG401] */
  IF ~~ THEN REPLY #29494 /* ~Я еще удивлю тебя.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 15
  IF ~~ THEN REPLY #29495 /* ~Ты говоришь так, будто получишь удовольствие от этого зрелища.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 15
  IF ~~ THEN REPLY #29496 /* ~Заткнись и показывай свои товары.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1
  SAY #29497 /* ~Посягать на земли дуэргаров у тебя не больше прав, чем у этого мерзкого дроу. Ничто не доставит мне большего удовольствия, чем убить вас обоих!~ [BPG402] */
  IF ~~ THEN REPLY #29498 /* ~Ты ведь сам помогал мне подобраться ближе к Баэлоту, чтобы убить его.~ */ GOTO 16
  IF ~~ THEN REPLY #29499 /* ~Это худшая реклама товаров, которую мне когда-либо доводилось слышать.~ */ GOTO 16
  IF ~~ THEN REPLY #29500 /* ~У меня нет на это времени. Показывай свои товары.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #29501 /* ~Если Баэлот умрет, то только от моих рук и только от моих. Я не позволю ни тебе, ни кому-либо еще украсть у меня месть.~ [BPG403] */
  IF ~~ THEN REPLY #29502 /* ~А почему бы тебе не помочь мне сразить его?~ */ GOTO 17
  IF ~~ THEN REPLY #29503 /* ~Дерзай, Динги! Разберись с ним!~ */ GOTO 18
  IF ~~ THEN REPLY #29504 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #29505 /* ~Помочь тебе?! Пришлому отродью?! Прокляни меня Ладугвер, если я когда-нибудь протяну руку помощи кому-то твоей расы!~ [BPG404] */
  IF ~~ THEN REPLY #29506 /* ~Раз ты так считаешь, нет смысла с тобой разговаривать.~ */ EXIT
  IF ~~ THEN REPLY #29507 /* ~Или, быть может, ты просто подкупишь его своим несравненным очарованием и дипломатией. Ох, уже столько времени. Мне пора идти.~ */ EXIT
  IF ~~ THEN REPLY #29504 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #29508 /* ~Ты же знаешь, что я не могу сразиться с ним, пока меня связывает заклятие обета. Гори ты адским пламенем за то, что дразнишь меня так!~ [BPG405] */
  IF ~~ THEN REPLY #29509 /* ~Я и не дразню... А, забудь.~ */ GOTO 19
  IF ~~ THEN REPLY #29510 /* ~Как уж тут было устоять? Для тебя же это так просто.~ */ GOTO 19
  IF ~~ THEN REPLY #29504 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1
  SAY #29511 /* ~Скоро ты пожалеешь о своем хвастовстве. Баэлот столь же коварен, как и безумен. Тебе не выжить в бою против него. Он никогда не вступит с тобой в честный поединок.~ [BPG406] */
  IF ~~ THEN REPLY #29512 /* ~Тогда я просто удивлю его, так же как и тебя.~ */ EXIT
  IF ~~ THEN REPLY #29513 /* ~В таком случае, мне нужно самое лучшее оснащение, которое только можно купить за деньги. Показывай, что у тебя есть.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
~ THEN BEGIN 20 // from:
  SAY #29514 /* ~Нет! Нет! Я этого так не оставлю! Это я должен был быть тем, кто убьет Баэлота, а не какое-то там жалкое пришлое отродье!~ [BPTZ112] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("BPDINGUE",ApplySpell("BPBAELOT",WIZARD_MIRROR_IMAGE))
ActionOverride("BPDINGUE",ApplySpell("BPBAELOT",WIZARD_STONE_SKIN))
~ EXIT
END

IF ~  True()
~ THEN BEGIN 21 // from:
  SAY #32143 /* ~Да? ДА? Ну, выкладывай!~ */
  IF ~~ THEN REPLY #29504 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPDING01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 6
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 9
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 14
  IF ~~ THEN REPLY #29492 /* ~Знаешь что? Мне насрать.~ */ EXIT
END
