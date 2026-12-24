// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE6~

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 0 // from:
  SAY #8128 /* ~Из того, что я знаю, тебя могут заинтересовать разве что слухи о заброшенной школе волшебства, к востоку отсюда. Не могу сказать точно, где она находится, но считается, что там должно быть полно магических сокровищ.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #8058 /* ~Школа волшебников.
Под воздействием очарования мужчина по имени Гальтеран рассказал мне, что к востоку от города находится заброшенная школа волшебников и там можно найти множество сокровищ.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8122 /* ~Что ж, здравствуй. Уж не знаю, что тебе хотелось тут обнаружить, но мне кажется, тебя по ошибке занесло не в тот дом. Меня зовут Гальтеран, и я решил тут немного прибраться, раз уж выдалось свободное время. Сейчас для такого простолюдина, как я, работы немного, караваны-то не ходят никуда. *вздыхает* Ах, ладно. Лучше уходи, пожалуйста.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 2 // from:
  SAY #8123 /* ~Не знаю, кто ты и что ты делаешь в моем доме, но я прошу тебя уйти. Извини, но я нынче не слишком терпелив. Караваны не осмеливаются выйти из города, так что для таких, как я, работы почти нет.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #8124 /* ~Во имя всех святых, кто ты и что ты делаешь в моем доме?! Немедленно уходи! Не хочу вызывать стражу, но я сделаю это, если придется!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalTimerExpired("Galteran","GLOBAL")
~ THEN BEGIN 4 // from:
  SAY #8127 /* ~Я уже просил тебя уйти. Если ты сейчас же этого не сделаешь, я позову стражу, которая выведет тебя отсюда силой.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Galteran","GLOBAL",30)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #9047 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
