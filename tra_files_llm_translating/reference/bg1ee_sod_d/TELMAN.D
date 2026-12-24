// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TELMAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TELMAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #1118 /* ~Джебадо прав! Это лишь вопрос времени прежде, чем мы... мы...~ */
  IF ~~ THEN EXTERN ~SONNER~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1119 /* ~Это всё та сука, жрица Амберли! Это всё она!~ */
  IF ~~ THEN EXTERN ~SONNER~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1120 /* ~Еще 20 золотых! Справедливо, не так ли?!~ */
  IF ~~ THEN REPLY #1801 /* ~Пожалуй, я всё-таки это сделаю.~ */ DO ~IncrementGlobal("FisherPrice","GLOBAL",20)
~ EXTERN ~SONNER~ 5
  IF ~~ THEN REPLY #1802 /* ~Я не меняю своих решений. Поищите себе кого-нибудь еще.~ */ EXTERN ~JEBADO~ 4
END

IF WEIGHT #4 /* Triggers after states #: 12 11 10 8 even though they appear after this state */
~  Global("HelpJebadoh","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #1121 /* ~Тебе удалось сделать это?! Та сука мертва?~ */
  IF ~  Dead("Tenya")
~ THEN REPLY #1803 /* ~Она вас больше не побеспокоит.~ */ DO ~EraseJournalEntry(27440)
EraseJournalEntry(27439)
EraseJournalEntry(27441)
EraseJournalEntry(27442)
EraseJournalEntry(27443)
EraseJournalEntry(27444)
EraseJournalEntry(27445)
EraseJournalEntry(27446)
~ SOLVED_JOURNAL #27439 /* ~Рыбаки и жрица
Я согласился помочь рыбакам, живущим к северу от гостиницы «Дружеская рука», избавиться от жрицы Амберли. Они утверждали, что эта жрица досаждает им и уже убила нескольких из них. Она живет к востоку от моста, ведущего к Вратам Балдура.~ */ GOTO 7
  IF ~  Global("ReturnedToTelman","GLOBAL",0)
Global("TenyaStory","GLOBAL",1)
~ THEN REPLY #1804 /* ~Эта жрица многое рассказала о вас.~ */ DO ~SetGlobal("ReturnedToTelman","GLOBAL",1)
~ GOTO 4
  IF ~  Global("ReturnedToTelman","GLOBAL",0)
Global("TenyaStory","GLOBAL",1)
~ THEN REPLY #1805 /* ~Она намного могущественнее, чем вы сказали. Но если вы подсластите дельце...~ */ DO ~SetGlobal("ReturnedToTelman","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #1806 /* ~Я больше не собираюсь в этом участвовать! Я не верю никому из вас!~ */ EXTERN ~SONNER~ 13
  IF ~~ THEN REPLY #16577 /* ~Нет, пока еще нет.~ */ GOTO 14
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #1122 /* ~Она знает, что мы послали тебя? Проклятье, она убьет всех нас за...~ */
  IF ~~ THEN EXTERN ~SONNER~ 11
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #1123 /* ~Во имя Талоса, еще 50 золотых! Только иди и СДЕЛАЙ ЭТО!~ */
  IF ~~ THEN EXTERN ~JEBADO~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1124 /* ~Ну, вот и всё! Нас раскусили, да?~ */
  IF ~~ THEN EXTERN ~JEBADO~ 6
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #1125 /* ~Хвала Талосу, наконец-то я снова могу спать спокойно.~ */
  IF ~~ THEN EXTERN ~SONNER~ 18
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #6924 /* ~В последнее время юная жрица Амберли доставила мне и моим друзьям много проблем. Похоже, она очень хочет отомстить нам за убийство своей матери. Ну да, мы были вынуждены это сделать. Жрец Талоса пообещал нам свое покровительство, если мы это сделаем. А теперь мы оказались между двумя богами. И ты, кстати, тоже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9004 /* ~Оставь меня в покое!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 10 // from:
  SAY #768 /* ~Проклятье, Джебадо, так не может продолжаться вечно! У нас не будет прежних уловов, если мы боимся подойти к сетям. Прошу прощения, а ты кто?~ */
  IF ~~ THEN DO ~ActionOverride("Jebadoh",SetNumTimesTalkedTo(1))
ActionOverride("Sonner",SetNumTimesTalkedTo(1))
~ EXTERN ~JEBADO~ 0
END

IF WEIGHT #2 ~  NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 11 // from:
  SAY #866 /* ~Проклятье, Джебадо, так не может продолжаться вечно! У нас не будет прежних уловов, если мы боимся подойти к сетям. Прошу прощения, а ты кто?~ */
  IF ~~ THEN DO ~ActionOverride("Jebadoh",SetNumTimesTalkedTo(1))
ActionOverride("Sonner",SetNumTimesTalkedTo(1))
~ EXTERN ~JEBADO~ 1
END

IF WEIGHT #3 ~  NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 12 // from:
  SAY #959 /* ~Проклятье, Джебадо, так не может продолжаться вечно! У нас не будет прежних уловов, если мы боимся подойти к сетям. Прошу прощения, а ты кто?~ */
  IF ~~ THEN DO ~ActionOverride("Jebadoh",SetNumTimesTalkedTo(1))
ActionOverride("Sonner",SetNumTimesTalkedTo(1))
~ EXTERN ~JEBADO~ 2
END

IF WEIGHT #5 ~  Global("HelpJebadoh","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #1032 /* ~Что тебе нужно?~ */
  IF ~~ THEN EXTERN ~SONNER~ 9
END

IF ~~ THEN BEGIN 14 // from: 3.4
  SAY #16578 /* ~Что ж, возвращайся, когда сделаешь это.~ */
  IF ~~ THEN EXIT
END
