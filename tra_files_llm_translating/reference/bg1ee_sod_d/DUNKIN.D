// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DUNKIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DUNKIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #2392 /* ~Эй! Скажи всё как есть, Марл.~ [DUNKN01] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2393 /* ~Ты получил, что хотел, Марл! Шутки шутками, но зря ты кидаешься на всех подряд, уже ничего не изменишь. У твоего сына с рождения было шило в заднице...~ */
  IF ~~ THEN EXTERN ~MARL~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2394 /* ~Тот новый плуг, что ты приобрел в прошлом году, ведь куплен на золото, которое твой сын заработал, помогая уничтожить кобольдов возле Бороды Улгота. Он хотел изменить мир к лучшему, сделать Королевства немного безопаснее. Точно так же, как и все искатели приключений.~ */
  IF ~~ THEN EXTERN ~MARL~ 12
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2395 /* ~Пожалуй, тебе лучше поскорее убраться отсюда, пока он не вспылил, или тебе случайно не пришлось брякнуть чего лишнего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2418 /* ~Что ж, за последнюю неделю я впервые вижу его таким спокойным. Но тебе всё же лучше уйти. Марл не отличается терпением.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  False()
~ THEN BEGIN 5 // from:
  SAY #2429 /* ~Марл, хватит уже.~ */
  IF ~~ THEN EXTERN ~MARL~ 15
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2430 /* ~МАРЛ! ДОВОЛЬНО! Ты уже пояснил свою, э-э... точку зрения. Прекрати. Это не вернет твоего сына.~ */
  IF ~~ THEN EXTERN ~MARL~ 16
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2431 /* ~Лучше уходи. Марл последнее время как с цепи сорвался. Да и вообще, не заходи сюда больше... он тут постоянно сидит.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #5795 /* ~Просто будь умнее и послушай, ладно?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #8497 /* ~Извини, <GIRLBOY>, но я ничего не знаю, кроме того, что происходит в этом баре.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #8498 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  !Dead("Marl")
~ THEN BEGIN 11 // from:
  SAY #15595 /* ~Не думаю, что ты нравишься моему другу Марлу. Будет разумнее всего, если ты уйдешь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Dead("Marl")
~ THEN BEGIN 12 // from:
  SAY #14837 /* ~Кровожадная сволочь! Пламенный Кулак разберется с тобой!~ */
  IF ~~ THEN EXIT
END
