// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM2~

IF ~  NumTimesTalkedTo(0)
!Dead("Viconia")
~ THEN BEGIN 0 // from:
  SAY #537 /* ~Отойди, путн<MANWOMAN>! Я — представитель Пламенного Кулака! Женщина, которую ты укрываешь, разыскивается за ужасное убийство. Она темная эльфийка, и должно быть понятно, что она — воплощение зла.~ */
  IF ~~ THEN EXTERN ~VICONI~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #538 /* ~Убить ее, конечно же.~ */
  IF ~~ THEN REPLY #545 /* ~Я не могу этого допустить. Сначала тебе придется разобраться со мной.~ */ GOTO 4
  IF ~~ THEN REPLY #546 /* ~Ну, если она убийца, значит, она этого заслуживает. Ты вправе забрать ее.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #539 /* ~Не глупи, я представляю закон в этом регионе. Защищая ее, ты взвалишь на себя ее вину.~ */
  IF ~~ THEN REPLY #548 /* ~Похоже, мне не повезло.~ */ GOTO 4
  IF ~~ THEN REPLY #549 /* ~Тоже верно, ты вправе забрать ее.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1
  SAY #540 /* ~Мудрое решение, можешь продолжить свой путь.~ */
  IF ~~ THEN EXTERN ~VICONI~ 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #541 /* ~Глупое решение! За укрывательство убийцы я приговариваю тебя к смерти!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6932 /* ~Я гордый представитель Пламенного Кулака. Наша штаб-квартира находится во Вратах Балдура, хотя мы также действуем в Берегосте и на территории при гостинице «Дружеская рука». Задача нашего отряда, выследить эльфийку-дроу, которая убила фермера, его жену и детей. Это было очень жестокое убийство, но чего еще ожидать от дроу?~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27084 /* ~Ужаснейшее убийство
Под воздействием очарования солдат Пламенного Кулака рассказал мне, что его отряд был послан, чтобы выследить эльфийку-дроу, которая убила целую семью.~ */ EXIT
END

IF ~  Dead("Viconia")
!See([ENEMY])
~ THEN BEGIN 6 // from:
  SAY #9010 /* ~Мне надо заняться другими делами. Всего хорошего.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
