// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SEWERC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SEWERC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8526 /* ~*шмыгает носом* Тебе здесь не место. Небезопасно, если не знаешь куда идти. Да и запах этот не каждый выдержит.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #8527 /* ~Там внизу много тварей, так что будь осторожней. Меня они не трогают, потому что я воняю так же, как и они.~ */
  IF ~~ THEN REPLY #8529 /* ~Кто ты? И почему ты бродишь по этой канализации?~ */ GOTO 3
  IF ~~ THEN REPLY #8530 /* ~Отвали!~ */ GOTO 4
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8528 /* ~Если ты и правда считаешь меня своим другом, вылечи меня от насморка своей магией.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #8531 /* ~Я чистильщик канализации. Моя работа — вычищать заторы из стоков.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #9084 /* ~Надеюсь, монстры тебя сожрут!~ */
  IF ~~ THEN EXIT
END
