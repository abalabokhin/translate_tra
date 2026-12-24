// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL51.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL51~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #63239 /* ~С твоей помощью мы осилим этих дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #63240 /* ~Вы уже нашли этих беглецов?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #63241 /* ~Ситуация здесь становится напряженной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #63242 /* ~Эти проклятые дроу больше не убьют никого из нас!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #63243 /* ~Еще пару минут и мы бы победили.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #63244 /* ~Если ты разрешишь этот бардак дипломатически, мы будем благодарны.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #63245 /* ~Боги, ненавижу пауков. Ненавижу!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #63246 /* ~Ну и повезло же нам наткнуться на дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #63247 /* ~Не уверен, сколько еще это ничья продлится.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #63248 /* ~Эти дроу просто выжидают момент, чтобы убить нас!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #63249 /* ~Дроу пожалеют, что помешали слугам Сияющей Леди.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #63250 /* ~Ты ищещ беглецов, не так ли?? Быстрее!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #63251 /* ~Ты собираешься что-то делать или просто стоять здесь?~ */
  IF ~~ THEN EXIT
END
