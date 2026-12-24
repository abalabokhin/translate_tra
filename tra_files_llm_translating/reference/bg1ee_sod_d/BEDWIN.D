// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BEDWIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BEDWIN~

IF ~~ THEN BEGIN 0 // from:
  SAY #14424 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BDYNAH~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14426 /* ~Если будешь и дальше дразнить меня, ведьма, тебя уже ничто не спасет!~ [EDWIN28] */
  IF ~~ THEN EXTERN ~BDYNAH~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14427 /* ~Ее сила — ничто, без желания ее использовать! Довольно отговорок, давай покончим с этим прямо сейчас!~ [EDWIN29] */
  IF ~~ THEN EXTERN ~BMINSC~ 2
END

IF ~  InteractingWith("Alora")
RandomNum(2,1)
~ THEN BEGIN 3 // from:
  SAY #14428 /* ~Приятно, что ты не придираешься ко мне.~ [EDWIN30] */
  IF ~~ THEN EXTERN ~BALORA~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14429 /* ~Ее общество приятно, и это меня удивляет.~ [EDWIN31] */
  IF ~~ THEN EXTERN ~BALORA~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14524 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BDYNAH~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14525 /* ~Если будешь и дальше дразнить меня, ведьма, тебя уже ничто не спасет!~ [EDWIN28] */
  IF ~~ THEN EXTERN ~BDYNAH~ 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14526 /* ~Ее сила — ничто, без желания ее использовать! Довольно отговорок, давай покончим с этим прямо сейчас!~ [EDWIN29] */
  IF ~~ THEN EXTERN ~BDYNAH~ 10
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14530 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BDYNAH~ 11
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14533 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BDYNAH~ 13
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14535 /* ~Если будешь и дальше дразнить меня, ведьма, тебя уже ничто не спасет!~ [EDWIN28] */
  IF ~~ THEN EXTERN ~BDYNAH~ 14
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14538 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BMINSC~ 6
END

IF ~~ THEN BEGIN 12 // from:
  SAY #14541 /* ~Эта ведьма опутала тебя своей ложью! Говорю тебе, она само зло!~ [EDWIN27] */
  IF ~~ THEN EXTERN ~BALORA~ 5
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14408 /* ~Ее общество приятно, и это меня удивляет.~ [EDWIN31] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Alora")
~ THEN BEGIN 14 // from:
  SAY #14543 /* ~Приятно, что ты не придираешься ко мне.~ [EDWIN30] */
  IF ~~ THEN EXTERN ~BALORA~ 6
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14545 /* ~Ее общество приятно, и это меня удивляет.~ [EDWIN31] */
  IF ~~ THEN EXTERN ~BALORA~ 2
END
