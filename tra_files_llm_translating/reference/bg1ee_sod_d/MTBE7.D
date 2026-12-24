// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE7~

IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8132 /* ~Если ищешь работу, можешь отправляться домой. Извини, но в ближайшее время караванов не будет. Все торговцы отказались участвовать, говорят, это слишком опасно. Видимо, мы, простолюдины, остаемся неудел. Я сообщу, если ситуация изменится к лучшему. До свидания.~ */
  IF ~~ THEN JOURNAL #27280 /* ~Неприятности в регионе
Торговцы боятся путешествовать из-за большого числа бандитов на дорогах.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",3)
~ THEN EXIT
END

IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8133 /* ~Боюсь, сейчас я не в настроении ни с кем разговаривать, особенно, если ты здесь насчет работы! В ближайшее время караванов не будет, так что и работы тоже нет. Долбаные бандиты! Так перепугали всех торговцев, что они теперь с места не двигаются. Можешь тут не задерживаться, работы всё равно нет.~ */
  IF ~~ THEN JOURNAL #27280 /* ~Неприятности в регионе
Торговцы боятся путешествовать из-за большого числа бандитов на дорогах.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",3)
~ THEN EXIT
END

IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8134 /* ~Я не в настроении разговаривать! Лучше уходи отсюда, пока я еще могу приветствовать тебя более-менее вежливо.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8137 /* ~Ну, если ты действительно считаешь меня своим другом, ради меня ты перебьешь этих проклятых бандитов, которые заполонили весь Прибрежный Путь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9054 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
