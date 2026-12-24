// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8179 /* ~Кто ты? Нет, не отвечай, потому что мне на самом деле всё равно. Ты вламываешься и топчешься на моей кухне, хотя тебя сюда никто не звал, да и дверь была закрыта! Лучше бы тебе уйти, иначе тебя может ожидать нечто похуже, нежели то, что тебя заберет стража, они просто могут не успеть спасти тебя от меня! Вон!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8180 /* ~Брысь!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8181 /* ~Не заставляй меня ломать ноги о твою задницу! Вали отсюда!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8182 /* ~Если желаешь, я могла бы провести для тебя полный курс по кулинарии. Но знаю, искатели приключений, вроде тебя, подолгу на одном месте не задерживаются.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9061 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
