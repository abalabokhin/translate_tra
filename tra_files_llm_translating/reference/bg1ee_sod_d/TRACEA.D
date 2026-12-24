// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TRACEA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TRACEA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #22968 /* ~А вот и ты. Полагаю, это было неизбежно. Тебе удалось выжить в Башне Дурлага, так что пробраться сквозь наши слабые укрепления — невеликий подвиг. Но это уже не важно. Через несколько мгновений такие существа, как ты, будут бессильны перед нами.~ */
  IF ~~ THEN REPLY #22969 /* ~Зачем ты делаешь это? Нельзя доверять той твари, которую ты собираешься высвободить!~ */ GOTO 1
  IF ~~ THEN REPLY #22970 /* ~Можешь трепаться, сколько угодно! Прежде чем ты закончишь, я уже буду стоять в луже твоей крови!~ */ GOTO 2
  IF ~~ THEN REPLY #22971 /* ~Разве нет другого пути? Ты ведь на самом деле не собираешься высвобождать это существо, верно?~ */ GOTO 3
  IF ~~ THEN REPLY #22973 /* ~Возможно, нам стоит объединиться? Тебе пригодятся могущественные союзники.~ */ GOTO 4
  IF ~~ THEN REPLY #22972 /* ~Во имя всего праведного и святого, тебе не удастся это сделать!~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22974 /* ~Скажи, откуда тебе это известно? Тобой были подготовлены ритуалы, произнесены заклинания? Мной — да, и плодами моих трудов стали заверения Аэк'Летека! Конечно, обитатели Нижних Планов склонны к обману, но лишь когда они имеют дело с глупыми и слабыми! Мы будем сильными и верными слугами нашего нового повелителя! Вот, я ломаю этот кинжал, и появляется наш новый владыка!~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_ar1002","GLOBAL",1)
SetGlobal("Spawn_TANAR","AR1002",1)
ActionOverride("cultd1",Enemy())
ActionOverride("cultd2",Enemy())
ActionOverride("cultd3",Enemy())
ActionOverride("cultd4",Enemy())
ActionOverride("cultd5",Enemy())
ActionOverride("cultd6",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22975 /* ~Весомые угрозы для существа, стоящего на пороге смерти. В следующей эпохе прольется много крови, гораздо больше, чем могут пролить твое жалкое оружие и заклинания. Аэк'Летек говорил со мной в моих видениях и уверил меня в своей силе, что находится за пределами нашего понимания! Твоя душа станет пищей для его возрождения! Кинжал сломан! Пусть высвободится новый владыка!~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_ar1002","GLOBAL",1)
SetGlobal("Spawn_TANAR","AR1002",1)
ActionOverride("cultd1",Enemy())
ActionOverride("cultd2",Enemy())
ActionOverride("cultd3",Enemy())
ActionOverride("cultd4",Enemy())
ActionOverride("cultd5",Enemy())
ActionOverride("cultd6",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #22984 /* ~Ты считаешь меня такой мелочной, что я откажусь от уготованной мне судьбы, лишь перекинувшись с тобой парой слов? Неужели ТВОИ СОБСТВЕННЫЕ убеждения так слабы? Я не испытываю жалости к таким, как ты! Тебя сметут в сторону! Уже слишком поздно, и восходит новая эпоха! Узри же Аэк'Летека! Он был рожден в Бездне, но ему было суждено прийти на Первичный План! Кинжал сломан! Узри нашего нового владыку и повелителя!~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_ar1002","GLOBAL",1)
SetGlobal("Spawn_TANAR","AR1002",1)
ActionOverride("cultd1",Enemy())
ActionOverride("cultd2",Enemy())
ActionOverride("cultd3",Enemy())
ActionOverride("cultd4",Enemy())
ActionOverride("cultd5",Enemy())
ActionOverride("cultd6",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #22994 /* ~Это верно, нам нужны могущественные союзники. Какое счастье, что мы как раз вызываем одного из них, и поэтому ты нам не понадобишься! Неужели ты думаешь, что сможешь укрыться от надвигающейся бури, просто притворившись, будто хочешь перейти на нашу сторону? Мы многие годы поклонялись нашему повелителю и готовились к этому дню, отказывая себе во всем! Ты просто капля в море и ничего не значишь! Твое время прошло! Аэк'Летек лишит тебя жизни! Кинжал сломан! Узри восхождение нового владыки!~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_ar1002","GLOBAL",1)
SetGlobal("Spawn_TANAR","AR1002",1)
ActionOverride("cultd1",Enemy())
ActionOverride("cultd2",Enemy())
ActionOverride("cultd3",Enemy())
ActionOverride("cultd4",Enemy())
ActionOverride("cultd5",Enemy())
ActionOverride("cultd6",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #22995 /* ~Во имя всего громкого и шумного, может, ты заткнешься?! Пыжься, сколько угодно, ты уже не сможешь ничего сделать! Новый владыка придет, несмотря на твои речи! Новый владыка придет, несмотря на твое жалкое оружие! Приди же новый владыка, Аэк'Летек! Рожденный в Бездне, тот, кто был заточен в темнице, придет на Первичный План! Кинжал сломан! Я освобождаю тебя!~ */
  IF ~~ THEN DO ~SetGlobal("bd_visited_ar1002","GLOBAL",1)
SetGlobal("Spawn_TANAR","AR1002",1)
ActionOverride("cultd1",Enemy())
ActionOverride("cultd2",Enemy())
ActionOverride("cultd3",Enemy())
ActionOverride("cultd4",Enemy())
ActionOverride("cultd5",Enemy())
ActionOverride("cultd6",Enemy())
Enemy()
~ EXIT
END
