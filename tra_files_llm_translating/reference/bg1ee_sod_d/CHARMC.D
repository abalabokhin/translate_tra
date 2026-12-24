// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CHARMC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CHARMC~

IF ~~ THEN BEGIN 0 // from:
  SAY #2031 /* ~Эх, ребята, думаю, нам не стоит идти дальше.~ */
  IF ~~ THEN EXTERN ~SIL~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2032 /* ~Да, отличная идея. Мы лучше пойдем.~ */
  IF ~~ THEN EXTERN ~SIL~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2033 /* ~Да, я не хочу, чтобы с ними что-нибудь случилось. Лучше я заставлю их уйти!~ */
  IF ~~ THEN EXTERN ~SIL~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2034 /* ~Сволочи! А ведь мне казалось, что они друзья мне!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2035 /* ~Прекрасный день для прогулки.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2036 /* ~Да, мы уходим.~ */
  IF ~~ THEN EXIT
END
