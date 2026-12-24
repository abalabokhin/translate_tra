// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SUNIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SUNIN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18951 /* ~Ворюга! Сегодня тебе не повезло с выбором дома, тебе не стоило вламываться сюда. Ты осмеливаешься грабить не какого-то простого торговца, а великого мага СУНИНА! Я не приму твоих оправданий! Сейчас ты умрешь, грабите<SONDAUGHTER>!~ */
  IF ~~ THEN REPLY #18952 /* ~Я знаю, ты сказал, что не примешь оправданий, но у меня есть одно, которое действительно заслуживает внимания.~ */ GOTO 1
  IF ~~ THEN REPLY #18953 /* ~Умри, маг!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18954 /* ~Разумеется, я не стану убивать тебя в одиночку. Мои слуги помогут мне в этом. Они всего лишь в одной телепортации отсюда.~ */
  IF ~~ THEN DO ~CreateCreature("JOULAR",[494.355],S)
CreateCreature("MAKA",[773.386],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18955 /* ~Какая ярость!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
