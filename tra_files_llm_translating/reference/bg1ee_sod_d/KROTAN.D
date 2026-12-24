// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KROTAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KROTAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #3303 /* ~Что?! Итак, похоже, у меня кто-то в гостях. Входи. Это про н<HISHER> ты упоминал ранее?~ */
  IF ~~ THEN EXTERN ~HOBGOD~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3304 /* ~Как здорово! Самому не придется никого искать! Ах, Элдот... Мне следовало ожидать предательства от предателя. Не важно. Ты был полезным орудием в моих руках. А следующим моим полезным орудием станет твой череп!~ */
  IF ~~ THEN EXTERN ~ELDOTD~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3305 /* ~Тебе больше не придется никого убивать! Теперь Я буду убивать! УБИТЬ! ВСЕХ УБИТЬ, И ЦИТАДЕЛЬ БУДЕТ НАШЕЙ!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3306 /* ~Что?! Итак, похоже, у меня кто-то в гостях. Входи. Это про н<HISHER> ты упоминал ранее?~ */
  IF ~~ THEN EXTERN ~ELDOTD~ 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #3307 /* ~Как здорово! Самому не придется никого искать!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3308 /* ~Он не слышит тебя. Но он был орудием в моих руках, и ХОРОШИМ орудием. Со слабой волей. И еще более слабым ЧЕРЕПОМ!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #3309 /* ~Больше мне не нужны марионетки! Сейчас мы нанесем удар! УБИТЬ! ВСЕХ УБИТЬ, И ЦИТАДЕЛЬ БУДЕТ НАШЕЙ!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #3310 /* ~Что?! Итак, похоже, у меня кто-то в гостях. Входи. Это про н<HISHER> ты упоминал ранее?~ */
  IF ~~ THEN EXTERN ~HOBGOD~ 1
END

IF ~~ THEN BEGIN 8 // from:
  SAY #3311 /* ~Как здорово! Самому не придется никого искать! Тебе не занимать ума, раз тебе удалось зайти так далеко. И я тоже умен, раз позволил тебе это! А теперь ты умрешь здесь, без шума и пыли. Завтра цитадель будет моей! ВСЕХ УБИТЬ!~ */
  IF ~~ THEN EXIT
END
