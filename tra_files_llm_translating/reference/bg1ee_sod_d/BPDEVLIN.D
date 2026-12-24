// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPDEVLIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPDEVLIN~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 19.3
  SAY #29391 /* ~Ч-что за... Ох! Е-е-еще кого-то занесло. Ладно, я, э-э... я... я предоставлю тебе всё необходимое. Меня зовут Де-Де-Де-Де-Девлин Таралон. Я имею дело в основном с д-дистанционным оружием. Ч-что я могу предложить тебе?~ [BPJ101] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
StartStore("BPDEVL01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29393 /* ~Как ты тут оказался, эльф?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #29394 /* ~Т-т-так какова твоя ис-с-стория?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #29395 /* ~Мне... мне л-л-лучше не тратить время на р-р-разговоры с тобой. Баэлот сделает мне е-е-е... е-е-е-еще больнее. Я раб его воли, <GIRLBOY>. П-п-пожалуйста, не привлекай ко мне его в-в-внимание.~ [BPJ102] */
  IF ~~ THEN REPLY #29396 /* ~Всё в порядке. Я не хочу создавать тебе лишние проблемы.~ */ GOTO 2
  IF ~~ THEN REPLY #29397 /* ~Ты какой-то нервозный, дружище. Что Баэлот с тобой сделал?~ */ GOTO 2
  IF ~~ THEN REPLY #29398 /* ~Прояви свой характер, эльф!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #29399 /* ~З-з-забудь всё, что я сказал! П-п-просто... купи что-нибудь, пока он не по-подошел. Я... я больше не хочу сердить его...~ [BPJ103] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~StartStore("BPDEVL01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 3 // from: 19.4
  SAY #29400 /* ~Ты... ты... тебе удалось выжить! Как? Б-Б-Баэлот уже должен был уничтожить тебя! Или... или в-возможно он просто з-забавляется с тобой...~ [BPJ201] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPDEVL02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29401 /* ~Может, это я с ним забавляюсь. Может, тебе стоит задуматься над этим и рассказать, что ты знаешь о его слабостях.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 4
  IF ~~ THEN REPLY #29402 /* ~Я знаю, ты боишься, но если мы объединимся, он не сможет нас всех контролировать.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #29403 /* ~Но-но-но... но ты же не будешь мучить меня, как он, п-правда?~ [BPJ202] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.0
  SAY #29404 /* ~Н-н-нет! Я не осмелюсь перечить ему снова. Его ж-ж-ж-жестокость не знает... не знает границ. Пожалуйста, побыстрее... бери, что тебе... тебе... тебе нужно, пока он не увидел, как мы р-разговариваем!~ [BPJ203] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~StartStore("BPDEVL02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29405 /* ~Почему его должно волновать, что мы с тобой разговариваем?~ */ GOTO 6
  IF ~~ THEN REPLY #29406 /* ~Прямо сейчас мне ничего не нужно. Пока.~ */ EXIT
  IF ~~ THEN REPLY #29407 /* ~Я вернусь, когда ты перестанешь быть таким бесхребетным.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #29408 /* ~Дело н-н-не в тебе, а во м-м-мне. У этого з-з-злодея Баэлота есть одно особое место, чтобы пытать меня. Он с удовольствием использует любой повод, чтобы поместить меня в... в... в... в... в комнату боли.~ [BPJ204] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~StartStore("BPDEVL02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29409 /* ~Звучит скверно. Теперь понятно, почему ты напуган.~ */ GOTO 7
  IF ~~ THEN REPLY #31482 /* ~Возьми себя в руки, Девлин! Или эльф воспрянет духом, или останется заикой. Не будь таким трусом.~ */ GOTO 7
  IF ~~ THEN REPLY #29410 /* ~У меня нет на это времени.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1 6.2
  SAY #29411 /* ~П-п-пожалуйста, просто с-с-скажи, что тебе нужно и у-у-у-уходи.~ [BPJ205] */
  IF ~~ THEN REPLY #29392 /* ~Мне нужно дистанционное оружие и боеприпасы. Что у тебя есть на продажу?~ */ DO ~StartStore("BPDEVL02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29412 /* ~Как же жалко ты выглядишь.~ */ EXIT
  IF ~~ THEN REPLY #15320 /* ~До свидания.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 8 // from: 19.5
  SAY #29413 /* ~Ура! На этот раз Баэлот должен усвоить, что не стоит тебя недооценивать. Думаю, ты сможешь пройти все бои до самого конца.~ [BPJ301] */
  IF ~~ THEN REPLY #29414 /* ~Ты стал меньше заикаться?~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 9
  IF ~~ THEN REPLY #29415 /* ~Все бои до самого конца?~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 10
  IF ~~ THEN REPLY #29416 /* ~Спасибо. А теперь покажи, что у тебя есть на продажу.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #29417 /* ~В-в-возможно. Да, думаю, так и есть. Забавно, я... я и не заметил.~ [BPJ302] */
  IF ~~ THEN REPLY #29418 /* ~Тем лучше для тебя, Девлин. А теперь покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29419 /* ~Почему ты так считаешь?~ */ GOTO 11
  IF ~~ THEN REPLY #29420 /* ~Бу!~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #29421 /* ~Лишь н-немногие участники выигрывали десять боев. И прежде т-только однажды кто-то прошел все пятнадцать. Тогда сам Б-Баэлот выступил, чтобы покончить с чередой побед.~ [BPJ303] */
  IF ~~ THEN REPLY #29422 /* ~Это полезная информация. Мне нужен шанс победить Баэлота раз и навсегда.~ */ GOTO 14
  IF ~~ THEN REPLY #29423 /* ~Как ты оцениваешь мои шансы низвергнуть Баэлота?~ */ GOTO 14
  IF ~~ THEN REPLY #29424 /* ~Приятно слышать. А теперь покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #29425 /* ~Раз уж тебе удалось выиграть столько б-боев, у меня появилась надежда, что этим «р-развлечениям» скоро наступит конец.~ [BPJ304] */
  IF ~~ THEN REPLY #29426 /* ~Таков мой план. Только продержись подольше, и я освобожу всех нас.~ */ GOTO 14
  IF ~~ THEN REPLY #29427 /* ~Эй, говори тише. Я не хочу, чтобы кто-то предупредил Баэлота, пока у меня всё не будет готово.~ */ GOTO 15
  IF ~~ THEN REPLY #29424 /* ~Приятно слышать. А теперь покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #29428 /* ~А-а-а! З-за... за... зачем ты так д-д-де-делаешь?!~ [BPJ305] */
  IF ~~ THEN REPLY #29429 /* ~Прости, я не нарочно. Может, просто покажешь, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29430 /* ~Не теряй бдительность, как сейчас, Девлин. Всё может произойти в любой момент. Ты должен быть готов.~ */ GOTO 13
  IF ~~ THEN REPLY #29431 /* ~Угомонись, трус. Показывай, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #29432 /* ~Я... я сом... я сом... я... я сомневаюсь, что меня х-хватит на-на-на-на-надолго.~ [BPJ306] */
  IF ~~ THEN REPLY #29433 /* ~Просто покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29434 /* ~Я дам тебе немного времени, чтобы прийти в себя.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.0 10.1 11.0
  SAY #29435 /* ~Если кто и сможет это с-с-сделать, только ты!~ [BPJ307] */
  IF ~~ THEN REPLY #29436 /* ~Спасибо за доверие. Лучше бы так оно и было.~ */ EXIT
  IF ~~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.1
  SAY #29438 /* ~Бо-бо-бо-больше ни слова!~ [BPJ308] */
  IF ~~ THEN REPLY #7069 /* ~Прощай.~ */ EXIT
  IF ~~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("TIER","GLOBAL",3)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 16 // from: 19.6
  SAY #29439 /* ~Никогда бы не п-подумал, что этот день настанет снова. Ох, теперь Баэлоту точно придется с тобой сразиться.~ [BPJ401] */
  IF ~~ THEN REPLY #29440 /* ~Когда я одолею его, ты и все остальные будете свободны.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 17
  IF ~~ THEN REPLY #29441 /* ~Когда в прошлый раз настал такой день, не все пошло как надо, верно?~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 17
  IF ~~ THEN REPLY #29442 /* ~Покажи, что у тебя есть в наличии.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #7069 /* ~Прощай.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #29443 /* ~Ты поступаешь даже л-лучше, чем предыдущий ч-чемпион. Ты не т-т-только... вояка бойцовых ям с большой буквы, ты еще и обладаешь достойнейшими геройскими качествами!~ [BPJ402] */
  IF ~~ THEN REPLY #29444 /* ~Спасибо, что веришь в меня, Девлин. Я постараюсь оправдать твои ожидания.~ */ EXIT
  IF ~~ THEN REPLY #29445 /* ~Ладно, и так сойдет. Только никаких объятий и автографов.~ */ EXIT
  IF ~~ THEN REPLY #29442 /* ~Покажи, что у тебя есть в наличии.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #29446 /* ~Ты лучше всех, <CHARNAME>! До твоего прихода я... я даже не осознавал, насколько Баэлот пошатнул мое мужество. Отныне я буду стараться следовать твоему примеру и уверенно смотреть в глаза всем с-своим трудностям.~ [BPTZ106] */
  IF ~~ THEN DO ~SmallWait(15)
CreateVisualEffectObject("spdimndr","BPDEVLIN")
PlaySound("EFF_M13")
SmallWait(45)
Deactivate("BPDEVLIN")
~ EXTERN ~BPBELLOW~ 28
END

IF ~  True()
~ THEN BEGIN 19 // from:
  SAY #32146 /* ~А, это с-с-снова ты.~ */
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL02",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalGT("OPENING","LOCALS",2)
~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPDEVL03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 3
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 8
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 16
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
END
