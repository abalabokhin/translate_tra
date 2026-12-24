// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CATTAC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CATTAC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #206 /* ~Хи-хи, ха-ха! Твоя не драться! Твоя драться, твоя умирать! Твоя отдать всё золото и железо или твоя умирать! Простой выбор! Твоя делать, что моя говорить, или умирать! Умирать, умирать, УМИРАТЬ!~ [CATTC01] */
  IF ~~ THEN REPLY #210 /* ~Я ни за что вам не сдамся, жадные мародеры!~ */ GOTO 2
  IF ~~ THEN REPLY #211 /* ~Я не собираюсь сражаться. На самом деле, я хочу присоединиться к вашей группе.~ */ GOTO 1
  IF ~~ THEN REPLY #212 /* ~Мне не нужны неприятности. Забирайте всё, что хотите, и оставьте меня в покое.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #207 /* ~Твоя не присоединяться к Вызывающим Дрожь! Даже не смешно! Твоя умирать за это оскорбление!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
Attack(NearestEnemyOf(Myself))
~ JOURNAL #6426 /* ~Мне повстречалась группа бандитов, состоящая из одних хобгоблинов! Им было нужно железо и золото.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #208 /* ~Твоя иметь храброе сердце! Мы вырвать его, чтобы твоя его видеть! Вызывающие Дрожь, нападать!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
Attack(NearestEnemyOf(Myself))
~ JOURNAL #6426 /* ~Мне повстречалась группа бандитов, состоящая из одних хобгоблинов! Им было нужно железо и золото.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #209 /* ~Хитрюга! Твоя жить, чтобы убегать! Стоять спокойно, или Вызывающие Дрожь убивать!~ */
  IF ~~ THEN DO ~TakePartyGold(2000000000)
Shout(2)
EscapeArea()
~ JOURNAL #6426 /* ~Мне повстречалась группа бандитов, состоящая из одних хобгоблинов! Им было нужно железо и золото.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #5783 /* ~Моя Каттак, моя принадлежать к Вызывающим Дрожь. Вызывающим Дрожь приказано нападать на всех толстяков с железом. Мы это делать, нам казаться, что это забавно. Мы приходить из бандитского лагеря на востоке.~ */
  IF ~~ THEN JOURNAL #6426 /* ~Мне повстречалась группа бандитов, состоящая из одних хобгоблинов! Им было нужно железо и золото.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8932 /* ~Ты умрешь за это! УМРИ!~ */
  IF ~~ THEN EXIT
END
