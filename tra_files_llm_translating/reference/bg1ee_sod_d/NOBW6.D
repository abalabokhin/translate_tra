// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBW6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBW6~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #8263 /* ~Какие манеры! И на таком событии! Убирайся, деревенщина.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #8264 /* ~Разве тебе не стоит сосредоточить свое внимание на Саревоке? В конце концов, именно из-за него мы собрались здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8265 /* ~Что-то... что-то не так с этим здоровяком. Может, у меня просто лихорадка, но явно что-то не так...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8266 /* ~На помощь! Какое злодейство!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8267 /* ~Здесь ходит немало слухов. Большинство из них о Саревоке. Это вполне очевидно, что он станет следующим Великим Герцогом, но главная новость, что он задумал войну... с Амном.~ */
  IF ~~ THEN JOURNAL #8245 /* ~На церемонии во Дворце ходит множество слухов. Большинство присутствующих считает, что Саревок станет следующим Великим Герцогом. Кроме того, они полагают, что его первым действием, как герцога, будет объявление войны Амну.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9128 /* ~Не смей больше подходить ко мне!~ */
  IF ~~ THEN EXIT
END
