// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSOTDAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSOTDAR~

IF ~~ THEN BEGIN 0 // from:
  SAY #47346 /* ~М'Кхиин? М'Кхиин Грубдоублер?~ [BD47346] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47359 /* ~Она не настощий гоблин. Что-то не так внутри её.~ [BD47359] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 27
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47361 /* ~Что за гоблин на такое способен? Никакой, вот что!~ [BD47361] */
  IF ~~ THEN REPLY #47363 /* ~Это правда, M'Хиин? Ты правда покинула своё племя?~ */ EXTERN ~BDMKHIIJ~ 29
  IF ~~ THEN REPLY #47364 /* ~Или самый выдающийся. Ты покинула собственный народ, M'Кхиин? Ты обладаешь гораздо большей силой, чем я подозревал.~ */ EXTERN ~BDMKHIIJ~ 31
  IF ~~ THEN REPLY #47365 /* ~Я больше не собираюсь терпеть, как вы принебрегаете своим явлением. Отправь их обратно, М'Кхиин. Ты не должна это терпеть.~ */ EXTERN ~BDMKHIIJ~ 34
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47376 /* ~Скажи им, Дурной Глаз. Расскажи им, как мы оказались мёртвыми.~ [BD47376] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47379 /* ~Ты бы больше ничего и не увидел. Дурной Глаз расколол твой череп довольно хорошо.~ [BD47379] */
  IF ~~ THEN REPLY #47380 /* ~То есть вы убили друг друга?~ */ EXTERN ~BDDMAKGR~ 4
  IF ~~ THEN REPLY #47381 /* ~Ауч. Это должно быть больно.~ */ EXTERN ~BDDMAKGR~ 4
  IF ~~ THEN REPLY #47383 /* ~Я уже достаточно услышал от этого сброда. Отправь их обратно в ад, из которого ты их вытащила, М'Кхиин.~ */ EXTERN ~BDMKHIIJ~ 34
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47392 /* ~Вот почему он убил меня и Дурной глаз. Наверное, мы причинили ему больше боли и подумал, что он тоже мёртв.~ [BD47392] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 6
END
