// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL12.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL12~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8236 /* ~Этот Саревок иногда кажется немного грубым, но, возможно, это именно то, что нам нужно. Твердая рука, которая сможет вести нас в эти нелегкие времена. Хотя, всякое может быть...~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8237 /* ~Тебе следовало бы уделить больше внимания своей внешности, прежде чем приходить сюда. Это событие года, а ты выглядишь так, будто тебе пришлось драться со стражей, чтобы сюда попасть. Позор.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8238 /* ~Здесь ходит немало слухов. Большинство из них о Саревоке. Это вполне очевидно, что он станет следующим Великим Герцогом, но главная новость, что он задумал войну... с Амном.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27327 /* ~Возвышение Саревока
На церемонии во Дворце ходит множество слухов. Большинство присутствующих считает, что Саревок станет следующим Великим Герцогом. Кроме того, они полагают, что его первым действием, как герцога, будет объявление войны Амну.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9144 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
