// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SILVGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SILVGU~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #1518 /* ~Что ты здесь делаешь? Стой, где стоишь! Вторжение! У нас в поместье нарушители!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6395 /* ~Я всего лишь наемный стражник и за знания мне не платят. Извиняй, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9082 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
