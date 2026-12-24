// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON8~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #4301 /* ~Это из-за тебя, сволочь, провалилась наша операция по добыче руды. Ну, так тебя занесло не туда, <GIRLBOY>. Я тот злобный сукин сын, что тебе все кости пересчитает.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6268 /* ~Ты здесь, очевидно, по важному делу, <GIRLBOY>. Если хочешь увидеть Даваэорна, то он на четвертом уровне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27172 /* ~Затопление шахт Клоаквуда
Стражник Железного Трона сказал мне, что Даваэорна можно найти на четвертом уровне шахт Клоаквуда.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9212 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
