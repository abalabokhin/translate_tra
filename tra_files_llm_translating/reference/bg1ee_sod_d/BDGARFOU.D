// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARFOU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARFOU~

IF ~~ THEN BEGIN 0 // from:
  SAY #47335 /* ~Заткни его, «Отрыжка», ты огромная расщелина! Я хочу знать, что происходит.~ [BD47335] */
  IF ~~ THEN EXTERN ~BDDMAKGR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47340 /* ~Кто хочет знать?~ [BD47340] */
  IF ~~ THEN REPLY #47341 /* ~<CHARNAME>, герой Врат Балдура.~ */ EXTERN ~BDMKHIIJ~ 25
  IF ~~ THEN REPLY #47342 /* ~Ты говоришь с М'Кхиин, гоблин.~ */ EXTERN ~BDSOTDAR~ 0
  IF ~~ THEN REPLY #47343 /* ~Она задала тебе вопрос. Отвечай.~ */ EXTERN ~BDSOTDAR~ 3
  IF ~~ THEN REPLY #47344 /* ~Не я. Давайте оставим этих и продолжим.~ */ EXTERN ~BDMKHIIJ~ 26
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47347 /* ~Сучка Грубдоублер? Ты смеешь вызывать наших призраков? Даже говорить с нами?~ [BD47347] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47354 /* ~Да, мы знаем её. Мы слышали истории. Никогда в них не верили, но вот она, детёныш-монстр Грубдоублер! Как ты могла сделать то, что сделала? Скажи мне! Как?~ [BD47354] */
  IF ~~ THEN REPLY #47355 /* ~Ты назвал М'Кхиин монстром?~ */ EXTERN ~BDSOTDAR~ 1
  IF ~~ THEN REPLY #47356 /* ~Горшок, повстречал котёл. Приятно познакомиться, котёл. Ой, но твой бок поражает своей темнотой.~ */ EXTERN ~BDSOTDAR~ 1
  IF ~~ THEN REPLY #47357 /* ~О чём он говорит, М'Кхиин? Что ты сделала?~ */ EXTERN ~BDMKHIIJ~ 27
  IF ~~ THEN REPLY #47358 /* ~Ты ответишь на её вопросы, гоблин. А не наоборот.~ */ EXTERN ~BDSOTDAR~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47377 /* ~Я ничего им не расскажу.~ [BD47377] */
  IF ~~ THEN EXTERN ~BDDMAKGR~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47385 /* ~Ах, нет, Д'мак, нет, нет, нет...~ [BD47385] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 33
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47387 /* ~Ну, да, хорошо, я убил тебя. Но ты сам в этом виноват, знаешь, стоял там, как ведьмак, позади меня и так далее...~ [BD47387] */
  IF ~~ THEN REPLY #47388 /* ~Невероятно. Я в шоке. Вы сражались вместе. Вы должны были быть друзьями.~ */ EXTERN ~BDRGOSZ~ 5
  IF ~~ THEN REPLY #47389 /* ~Друзья - лучшая мишень, не так ли? Они никогда не ожидают...~ */ EXTERN ~BDRGOSZ~ 5
  IF ~~ THEN REPLY #47390 /* ~Ты достаточно услышала, М'Кхиин. Отправь этих негодяев обратно туда, откуда они пришли.~ */ EXTERN ~BDMKHIIJ~ 34
END
