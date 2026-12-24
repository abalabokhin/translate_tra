// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #911 /* ~Пожалуйста! Не убивай меня! Я скажу, где находятся шахты. Да, скажу, если ты пощадишь меня! Вход во внутреннем дворе с восточной стороны. Пожалуйста, сохрани мне жизнь.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #27173 /* ~Тайная база в Клоаквуде
Один из солдат Железного Трона сказал мне, что вход в шахты находится во внутреннем дворе форта с восточной стороны.~ */ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6264 /* ~Привет, <GIRLBOY>! Вход в шахты находится во дворе форта с восточной стороны.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27173 /* ~Тайная база в Клоаквуде
Один из солдат Железного Трона сказал мне, что вход в шахты находится во внутреннем дворе форта с восточной стороны.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9219 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
