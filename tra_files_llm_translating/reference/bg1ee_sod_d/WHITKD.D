// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WHITKD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WHITKD~

IF ~~ THEN BEGIN 0 // from:
  SAY #9280 /* ~Эй, ты! Помоги мне избавиться от этого чудовища! Его род просто чума здешних мест!~ */
  IF ~~ THEN EXTERN ~OGRED~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9281 /* ~Не верь его словам! Эти твари с рождения злобные! Это всем известно! Хороший огр — мертвый огр!~ */
  IF ~~ THEN EXTERN ~VOICE~ 15
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9282 /* ~Это правильный выбор! Создания из плоти не меняются. От судьбы не уйдешь. Тебе лучше это запомнить! Вот, это твое!~ */
  IF ~~ THEN EXTERN ~VOICE~ 17
END
