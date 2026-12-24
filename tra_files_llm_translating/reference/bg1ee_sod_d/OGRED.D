// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OGRED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OGRED~

IF ~~ THEN BEGIN 0 // from:
  SAY #9277 /* ~Моя не чудовище! Моя не хотеть драться! Уходи!~ */
  IF ~~ THEN EXTERN ~WHITKD~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9278 /* ~Сверкающий человек нападать на МЕНЯ! Моя хороший, а он драться! Он хотеть убить меня ни за что!~ */
  IF ~~ THEN EXTERN ~VOICE~ 16
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9279 /* ~Твоя не трогать меня, моя не трогать тебя! Моя не виноват, что родиться таким! Моя быть хороший, если захотеть! Твоя тоже... помни. Твоя родиться ОЧЕНЬ плохой. Может быть, и твоя стать хороший, если захотеть.~ */
  IF ~~ THEN EXTERN ~VOICE~ 18
END
