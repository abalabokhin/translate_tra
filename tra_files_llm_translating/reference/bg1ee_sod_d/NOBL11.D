// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL11~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7489 /* ~Привет. Ты, похоже, играешь. Попытаешь удачу за моим столом? Давай же, будь смелее!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #7490 /* ~Да будет тебе осторожничать. Испытай удачу за этим столом. Похоже, Тимора улыбалась всем, кто приходил сюда до этого.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,9,GOLD)
~ THEN BEGIN 2 // from:
  SAY #7491 /* ~Вот, <GIRLBOY>! Если у тебя нет денег, возьми эти 10 золотых.~ */
  IF ~~ THEN DO ~GivePartyGold(10)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9145 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
