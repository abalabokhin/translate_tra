// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LOWLGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LOWLGU~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  Global("LOWLGU","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #1573 /* ~Что тебе здесь нужно?~ */
  IF ~~ THEN REPLY #1578 /* ~Хочу насладиться теми удовольствиями, которые вы предлагаете.~ */ GOTO 1
  IF ~  Global("BrielbaraMove","GLOBAL",1)
~ THEN REPLY #1579 /* ~Я ищу Яго. Он мой друг.~ */ GOTO 2
  IF ~  Global("BrielbaraMove","GLOBAL",1)
~ THEN REPLY #1580 /* ~Я представляю Пламенный Кулак, я здесь, чтобы арестовать Яго.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #1574 /* ~Цена 6 золотых за вход. Надеюсь, тебе здесь понравится.~ */
  IF ~  PartyGoldGT(0)
NumInPartyAlive(1)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(1)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGoldGT(1)
NumInPartyAliveGT(1)
NumInPartyAliveLT(3)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(2)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGoldGT(2)
NumInPartyAliveGT(2)
NumInPartyAliveLT(4)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(3)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGoldGT(3)
NumInPartyAliveGT(3)
NumInPartyAliveLT(5)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(4)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGoldGT(4)
NumInPartyAliveGT(4)
NumInPartyAliveLT(6)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(5)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGoldGT(5)
NumInPartyAlive(6)
~ THEN REPLY #466 /* ~Конечно.~ */ DO ~SetGlobal("LOWLGU","LOCALS",1)
TakePartyGold(6)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  PartyGold(0)
~ THEN REPLY #7582 /* ~Мне это не по карману. Пожалуй, я лучше пойду.~ */ EXIT
  IF ~~ THEN REPLY #70 /* ~Меня это не интересует.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1575 /* ~Яго сказал, что он никого не желает видеть.~ */
  IF ~~ THEN REPLY #1581 /* ~В таком случае мне хотелось бы зайти ради собственного удовольствия.~ */ GOTO 1
  IF ~~ THEN REPLY #1582 /* ~Для меня очень важно с ним встретиться.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #1576 /* ~Как я уже сказал, Яго сейчас никого не желает видеть. Я вынужден попросить тебя уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #1577 /* ~И ты думаешь, я в это поверю? Уходи, пока я не вызвал настоящий Пламенный Кулак.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  OR(2)
StateCheck(Myself,STATE_CHARMED)
Global("LOWLGU","LOCALS",1)
~ THEN BEGIN 5 // from:
  SAY #6291 /* ~Заходи, <GIRLBOY>! Наслаждайся яствами, вином и другими прелестями жизни.~ */
  IF ~~ THEN EXIT
  IF ~  Global("LOWLGU","LOCALS",0)
~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("LOWLGU","LOCALS",1)
MoveToPoint([3537.3031])
Face(NE)
DialogueInterrupt(TRUE)
~ EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 6 // from:
  SAY #9188 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END
