// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NILA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NILA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8246 /* ~Привет. Тоже пытаешься смыться с церемонии, да? Все эти званые вечера такие скучные, но мама ни за что не позволит мне пропустить хотя бы один. И Саревок этот мне совсем не нравится. Что-то с ним... не то. Похоже, там довольно шумно, но всё равно, ужасно скучно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8247 /* ~Ой! Я так напугалась из-за тебя. Пытаешься смыться с этой скучной церемонии, да? И я тоже. Я едва знала герцога Эльтана, и есть что-то... не то в этом Саревоке. Погоди, ты выглядишь не как остальные гости... ТЫ ЗДЕСЬ ТАЙКОМ! ХА! Это ТАК здорово! Но тебе лучше побыстрее уйти отсюда. Если стража тебя здесь поймает, тебя четвертуют.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8248 /* ~О, нет, теперь ты просто напрашиваешься на неприятности. Здесь всё тщательно охраняется. Будет забавно, если тебе удастся уйти, но если нет, тебя подвесят, как белье в прачечной.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #8249 /* ~Я же ПРЕДУПРЕЖДАЛА тебя, разве нет? Теперь тебе лучше быстрее уходить отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8250 /* ~Что ты... Что ты делаешь? ОЙ! Ты же ВОРЮГА, да?! Как это ЗДОРОВО! Мама в обморок упала бы, если бы узнала, что ты здесь. Так, дай-ка я попробую.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8251 /* ~Ну вот. Я ГОВОРИЛА им, что замок был сломан, но они меня никогда не слушали. Иди забирай. Теперь наверняка переполох поднимется, но мне, в общем-то, наплевать. Я сделаю всё, лишь бы этот жуткий Саревок перестал быть темой дня. Теперь тебе лучше уходить. Не хочу, чтобы они тебя здесь обнаружили.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8252 /* ~А-а-а! Стража! Мама!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 9 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 7 // from:
  SAY #8253 /* ~Ты всё еще здесь? Шутки шутками, но тебе нужно уматывать отсюда и побыстрее.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 9 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 8 // from:
  SAY #8254 /* ~Эта церемония всё еще продолжается? Удивительно, что они еще не заснули на месте.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #9148 /* ~Я бы показала тебе здесь всё, <GIRLBOY>, но мне лучше не высовываться. Эти скучные щеголи тут же меня поймают, и придется слушать их болтовню. Впрочем, ты вполне можешь остаться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #9149 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
