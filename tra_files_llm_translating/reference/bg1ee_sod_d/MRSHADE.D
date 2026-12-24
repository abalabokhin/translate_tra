// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MRSHADE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MRSHADE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11508 /* ~У тебя есть это?~ */
  IF ~~ THEN REPLY #11509 /* ~Прошу прощения? Что ты имеешь в виду?~ */ GOTO 2
  IF ~~ THEN REPLY #11510 /* ~Э-э... конечно. Ты чем-нибудь торгуешь?~ */ GOTO 1
  IF ~~ THEN REPLY #11513 /* ~Могу я... доверять тебе?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1 3.2 5.1 11.1
  SAY #11511 /* ~Да, и еще много чего. Лучше нам больше не болтать, а то так до ночи проговорим.~ */
  IF ~~ THEN REPLY #11514 /* ~Верно. Никогда ведь нельзя пренебрегать осторожностью?~ */ GOTO 6
  IF ~~ THEN REPLY #11515 /* ~Извиняюсь, но к чему ты клонишь?~ */ GOTO 2
  IF ~~ THEN REPLY #11532 /* ~В самом деле? Может, перейдем к делу?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.1 3.1 4.0 5.2 6.1 7.1 8.0
  SAY #11512 /* ~Хм... проехали. Не тебя я тут ожидал.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #11516 /* ~Кому же еще, как не мне? А я тебе?~ */
  IF ~~ THEN REPLY #11517 /* ~Эм... понимаю ли я тебя? Давай продолжим.~ */ GOTO 4
  IF ~~ THEN REPLY #11518 /* ~Я не очень хорошо понимаю, что здесь происходит.~ */ GOTO 2
  IF ~~ THEN REPLY #11527 /* ~А если всё идет... хорошо?~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #11519 /* ~Нам ведь это и нужно. Место готово?~ */
  IF ~~ THEN REPLY #11520 /* ~Место? Теперь ты запутал меня.~ */ GOTO 2
  IF ~~ THEN REPLY #11521 /* ~Готово насколько это возможно.~ */ GOTO 6
  IF ~~ THEN REPLY #11522 /* ~Оно когда-нибудь бывает готово?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.2 7.0
  SAY #11523 /* ~А мне-то откуда знать? Какое у тебя задание?~ */
  IF ~~ THEN REPLY #11524 /* ~Всё идет по плану.~ */ GOTO 8
  IF ~~ THEN REPLY #11525 /* ~Мое задание — это мое дело.~ */ GOTO 1
  IF ~~ THEN REPLY #11526 /* ~Извиняюсь, но я кажется не из тех, о ком ты... э-э... подумал.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 1.0 4.1 7.2 8.2 12.2
  SAY #11528 /* ~Почему ты так говоришь?~ */
  IF ~~ THEN REPLY #11529 /* ~Э-э... Ты же знаешь правила.~ */ GOTO 8
  IF ~~ THEN REPLY #11530 /* ~Я... я не знаю. Что тут вообще происходит?~ */ GOTO 2
  IF ~~ THEN REPLY #11531 /* ~А почему бы и нет?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #11533 /* ~Так я и думал. Перейдем к делу?~ */
  IF ~~ THEN REPLY #11534 /* ~Правда? И что ты на это скажешь?~ */ GOTO 5
  IF ~~ THEN REPLY #11535 /* ~Я... полностью в недоумении. О чём ты толкуешь?~ */ GOTO 2
  IF ~~ THEN REPLY #11536 /* ~Ты... так считаешь?~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.0
  SAY #11537 /* ~Значит, договорились?~ */
  IF ~~ THEN REPLY #11538 /* ~Что? Извини, но я просто дурачусь.~ */ GOTO 2
  IF ~~ THEN REPLY #11548 /* ~Э-э... конечно!~ */ GOTO 9
  IF ~~ THEN REPLY #11549 /* ~Не думаю.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #11550 /* ~Ну, хорошо.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #11551 /* ~Эм...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #11552 /* ~Ты ведь понятия не имеешь, о чём мы говорим, да?~ */
  IF ~~ THEN REPLY #11553 /* ~Э-э... нет, я просто дурачусь.~ */ GOTO 12
  IF ~~ THEN REPLY #11554 /* ~Конечно, имею! Это, э-э... дела, как и всегда!~ */ GOTO 1
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #11556 /* ~Понятно... Значит, ты блефуешь на протяжении всего разговора, не имея ни малейшего представления о том, что происходит?~ */
  IF ~  PartyHasItem("MISC47")
~ THEN REPLY #11557 /* ~Вообще-то, да. Просто не хотелось уходить от темы. Что всё это значило?~ */ GOTO 14
  IF ~  !PartyHasItem("MISC47")
~ THEN REPLY #11559 /* ~Эм... да. Какой смысл был во всём этом?~ */ GOTO 13
  IF ~~ THEN REPLY #11560 /* ~Конечно же, нет. Дела, как обычно?~ */ GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #11561 /* ~Я, хм... забыл. Эм... до свидания.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #11565 /* ~Я должен был встретить владельца золотых панталон. Может и тебя, но только это не ты. Ты не обладате<SONDAUGHTER> этих панталон, потому что совершенно очевидно, что они были тобой УКРАДЕНЫ. Надежный план выявления был провален, поскольку тебе не хватило ума сохранить панталоны у себя. Я их заберу, и ты останешься без награды. Это научит тебя скрываться с панталонами, которые были заработаны тяжким трудом!~ */
  IF ~~ THEN DO ~TakePartyItem("MISC47")
EscapeArea()
~ EXIT
END
