// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BSKIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BSKIE~

IF ~  InteractingWith("Eldoth")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14490 /* ~Элдот, почему ты так плохо относишься к тем, кто рядом?~ [SKIEE27] */
  IF ~~ THEN EXTERN ~BELDOT~ 0
END

IF ~  InteractingWith("Eldoth")
RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #14491 /* ~Я люблю тебя, Элдот.~ [SKIEE28] */
  IF ~~ THEN EXTERN ~BELDOT~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14492 /* ~Почему ты всё время надо мной смеешься?! Ненавижу тебя! Убирайся!~ [SKIEE29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14493 /* ~Я хочу послушать твою музыку, Гаррик.~ [SKIEE30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14494 /* ~Элдот хороший парень. Он заботится обо мне, Гаррик.~ [SKIEE31] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14555 /* ~Я хочу послушать твою музыку, Гаррик.~ [SKIEE30] */
  IF ~~ THEN EXTERN ~BELDOT~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14556 /* ~Я хочу послушать твою музыку, Гаррик.~ [SKIEE30] */
  IF ~~ THEN EXTERN ~BMINSC~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14557 /* ~Я хочу послушать твою музыку, Гаррик.~ [SKIEE30] */
  IF ~~ THEN EXTERN ~BELDOT~ 10
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14558 /* ~Я хочу послушать твою музыку, Гаррик.~ [SKIEE30] */
  IF ~~ THEN EXTERN ~BELDOT~ 11
END

IF ~  InteractingWith("Eldoth")
RandomNum(3,3)
~ THEN BEGIN 9 // from:
  SAY #14615 /* ~Элдот, почему ты так плохо относишься к тем, кто рядом?~ [SKIEE27] */
  IF ~~ THEN EXTERN ~BELDOT~ 15
END

IF ~  InteractingWith("Eldoth")
~ THEN BEGIN 10 // from:
  SAY #14616 /* ~Элдот, почему ты так плохо относишься к тем, кто рядом?~ [SKIEE27] */
  IF ~~ THEN EXTERN ~BELDOT~ 16
END
