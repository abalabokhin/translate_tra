// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7570 /* ~Ладно, <GIRLBOY>, если хочешь насладиться прелестями Нижнего Погреба, тебе придется заплатить 10 золотых за вход. И тогда весь черный лотос и все женщины, которых ты пожелаешь, будут твоими на эту ночь.~ */
  IF ~~ THEN REPLY #7575 /* ~Я просто хочу здесь осмотреться.~ */ GOTO 1
  IF ~  PartyGoldGT(9)
~ THEN REPLY #7576 /* ~Хорошо, вот твои деньги.~ */ GOTO 4
  IF ~~ THEN REPLY #7577 /* ~Цена что-то высоковата. Не мог бы ты ее немного снизить?~ */ GOTO 2
  IF ~~ THEN REPLY #7578 /* ~Нет, спасибо, я уже ухожу.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7571 /* ~Извини, нет денег — нет входа.~ */
  IF ~  PartyGoldGT(9)
~ THEN REPLY #7579 /* ~Хорошо, вот твои сраные деньги.~ */ GOTO 4
  IF ~~ THEN REPLY #7580 /* ~Ну и ладно. Я уже ухожу.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #7572 /* ~Я не собираюсь ничего снижать. А теперь, давай деньги или проваливай.~ */
  IF ~  PartyGoldGT(9)
~ THEN REPLY #7581 /* ~Держи.~ */ GOTO 4
  IF ~~ THEN REPLY #7582 /* ~Мне это не по карману. Пожалуй, я лучше пойду.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from:
  SAY #7574 /* ~Вали с глаз моих.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.0 2.0
  SAY #7585 /* ~Спасибо, <GIRLBOY>.~ */
  IF ~~ THEN DO ~TakePartyGold(10)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8854 /* ~Я наемник. В моей работе не нужно быть умным, чтобы охранять это место.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9259 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 1.1 2.1
  SAY #11248 /* ~Эй, <GIRLBOY>, погоди! Ладно, можешь тут осмотреться и не платить за вход. Только никому не говори об этом.~ */
  IF ~~ THEN EXIT
END
