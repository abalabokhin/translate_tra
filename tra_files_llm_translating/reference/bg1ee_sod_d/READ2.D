// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : READ2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~READ2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #3348 /* ~Эй! Нет времени болтать. Мне еще нужно перемыть кучу посуды.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6369 /* ~Знаешь, я ведь начинающий писатель. Я только что закончил писать рассказ, основанный на реальных событиях! Он повествует о подвигах великого, но ни кем не понятого Дриззта До'Урдена. Если у тебя будет время, я прочту тебе пару отрывков.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9097 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
