// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HALFTR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HALFTR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5373 /* ~Путн<MANWOMAN>! Постой на минутку. Я хочу поговорить с тобой. Ты же искате<SONDAUGHTER> приключений, верно?~ */
  IF ~~ THEN REPLY #5374 /* ~Да, а тебе какое дело?~ */ GOTO 2
  IF ~~ THEN REPLY #5375 /* ~Нет, это не так.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #5376 /* ~Извини. Похоже, я ошибся. Что ж, тогда я пойду.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #5377 /* ~Отлично! Видишь ли, я сам искатель приключений, но я не очень люблю все эти сражения. Мне больше нравится расхищать руины и логова монстров, находя там разные интересные штуки, и я всегда стараюсь избегать кровопролития. Так вот, у меня есть кое-что, что может тебя заинтересовать. Это драгоценный камень, причем магический. Мне он не нужен, но я никак не могу продать его за подходящую цену. Возможно, тебе будет это интересно?~ */
  IF ~~ THEN REPLY #5378 /* ~Извини, но меня не интересуют магические драгоценности.~ */ DO ~EscapeArea()
~ GOTO 6
  IF ~~ THEN REPLY #5379 /* ~Конечно, почем отдашь?~ */ GOTO 3
  IF ~~ THEN REPLY #5380 /* ~Может, расскажешь, что такого особенного в этом камне?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #5381 /* ~Его цена — каких-то жалких 1000 золотых. Он позволяет видеть истину во всём, можно сказать, что это драгоценный камень истинного видения. Думаю, это справедливое предложение.~ */
  IF ~~ THEN REPLY #5382 /* ~Это слишком дорого, извини.~ */ GOTO 6
  IF ~~ THEN REPLY #5383 /* ~Почему бы тебе не продать его подешевле?~ */ GOTO 5
  IF ~  PartyGoldGT(999)
~ THEN REPLY #5384 /* ~Беру, вот 1000 золотых.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #5385 /* ~Само собой! Это драгоценный камень истинного видения. Он позволяет видеть истину во всём. Так что, он нужен тебе? Я продаю его за 1000 золотых, ни больше, ни меньше.~ */
  IF ~~ THEN REPLY #5386 /* ~Извини, это слишком дорого.~ */ GOTO 6
  IF ~~ THEN REPLY #5388 /* ~Может, скинешь цену?~ */ GOTO 5
  IF ~  PartyGoldGT(999)
~ THEN REPLY #5394 /* ~Конечно, я беру его.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.1
  SAY #5397 /* ~Я не могу продать такой драгоценный камень дешевле, чем 1000 золотых!~ */
  IF ~  PartyGoldGT(999)
~ THEN REPLY #5413 /* ~Ладно, я беру его за 1000 золотых.~ */ GOTO 7
  IF ~~ THEN REPLY #5416 /* ~Мне это не по карману. Так что, до свидания.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 3.0 4.0 5.1
  SAY #6991 /* ~Жаль, что тебе не удалось разглядеть очевидной ценности этого драгоценного камня. Думаю, мне пора.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2 4.2 5.0
  SAY #6992 /* ~Хорошо, хорошо! Вот драгоценный камень, а теперь я пойду.~ */
  IF ~~ THEN DO ~GiveItem("MISC19",LastTalkedToBy)
TakePartyGold(1000)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #6995 /* ~Я торговец-полурослик, потративший последние деньги на этот бесполезный драгоценный камень. Видишь ли, он проклят, и теперь я должен найти способ, как от него избавиться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9299 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
