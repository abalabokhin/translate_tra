// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ULRAUN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ULRAUN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #263 /* ~Что привело тебя сюда, дитя Гориона? Я очень занят и вынужден попросить тебя прийти в другой раз.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #31525 /* ~Кто беспокоит меня?! У меня нет времени разговаривать с тобой, <CHARNAME>. Не принимай это близко к сердцу, просто я очень занятой человек.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #1 /* ~Зачем ты тревожишь меня? Тебя плохо воспитали? Убирайся!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("Arrested","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #2 /* ~Итак, <CHARNAME>, ты запятнал имя своего отца, осквернив его дом и нарушив мир, который длился столетиями. Я презираю тебя и твоих друзей. Вы понесете суровое наказание за содеянные грехи. Я официально обвиняю тебя в убийстве Бруноса Костака и Риелтара Анчева.~ */
  IF ~  PartyHasItem("RING25")
~ THEN REPLY #6 /* ~Но я не сделал ничего плохого! Почему ты обвиняешь меня в этом?~ */ GOTO 4
  IF ~~ THEN REPLY #7 /* ~Ну и ладно. Делай, что хочешь, старый глупец.~ */ GOTO 6
  IF ~  !PartyHasItem("RING25")
~ THEN REPLY #8 /* ~Но я не сделал ничего плохого! Почему ты обвиняешь меня в этом?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #3 /* ~Почему я обвиняю тебя? Тебя видели убегающим с места преступления. В твоих личных вещах Коверас нашел кольцо ассасина Теневых Воров, а также золото, отчеканенное в Амне. Я думаю, что это достаточно веские доказательства, чтобы тебя обвинить.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #4 /* ~Наш гость по имени Коверас заметил тебя в момент бегства с места, где произошло убийство.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.1 4.0 5.0
  SAY #5 /* ~Исходя из того, что мы увидели и узнали, нетрудно определить, какова была твоя цель. Мне сообщили, что ты пытался возложить ответственность за все невзгоды Побережья Меча на плечи Железного Трона. Полагаю, что ты и твои друзья — ассасины на службе Амна. Возможно, тебя послали на север, чтобы посеять смуту в этом регионе перед вторжением Амна. Впрочем, это не имеет значения, тебя и твоих друзей отправят во Врата Балдура, где вы понесете заслуженное наказание.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("ch6cut03",FALSE)
~ UNSOLVED_JOURNAL #26976 /* ~Возвращение в Кендлкип
Кто-то приложил немало усилий к тому, чтобы Улраунт думал, что именно на мне лежит ответственность за убийство руководителей Железного Трона. Кто же хотел от них избавиться... кроме меня, естественно, кто?~ */ EXIT
END
