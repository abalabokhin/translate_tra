// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL13.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL13~

IF ~~ THEN BEGIN 0 // from:
  SAY #8255 /* ~Тише! Не надо нарушать церемонию!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8256 /* ~Тс-с! Саревок не из тех, кого стоит прерывать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8257 /* ~Это печальное событие. Прошу тебя, воздержись от грубостей.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8258 /* ~Стража! Злоумышленники!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8259 /* ~Здесь ходит немало слухов. Большинство из них о Саревоке. Это вполне очевидно, что он станет следующим Великим Герцогом, но главная новость, что он задумал войну... с Амном.~ */
  IF ~~ THEN JOURNAL #8245 /* ~На церемонии во Дворце ходит множество слухов. Большинство присутствующих считает, что Саревок станет следующим Великим Герцогом. Кроме того, они полагают, что его первым действием, как герцога, будет объявление войны Амну.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9143 /* ~Убирайся прочь!~ */
  IF ~~ THEN EXIT
END
