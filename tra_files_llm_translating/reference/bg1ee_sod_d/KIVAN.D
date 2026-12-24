// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KIVAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KIVAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #401 /* ~Что завело тебя так далеко от цивилизации?~ */
  IF ~~ THEN REPLY #411 /* ~Это тебя не касается, незнакомец.~ */ GOTO 4
  IF ~~ THEN REPLY #412 /* ~Я странствую в поисках приключений и уничтожаю любое зло, которое омрачит мой путь.~ */ GOTO 3
END

IF WEIGHT #2 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #402 /* ~Какая глупость завела тебя так далеко от цивилизации, жите<SONDAUGHTER> города?~ */
  IF ~~ THEN REPLY #413 /* ~Это не твое дело.~ */ GOTO 4
  IF ~~ THEN REPLY #414 /* ~Я странствую в поисках приключений и разыскиваю зло, которое необходимо уничтожить.~ */ GOTO 3
END

IF WEIGHT #3 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #403 /* ~У меня нет времени, чтобы тратить его на наивных искателей приключений.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #405 /* ~Странное совпадение, у меня те же цели, что и у тебя! Я охочусь на бандитов в этом регионе последние несколько месяцев. Возможно, если мы объединим усилия, то достигнем больших успехов. Что скажешь?~ */
  IF ~~ THEN REPLY #6274 /* ~Сейчас у меня нет на это времени. Может быть, в другой раз.~ */ GOTO 9
  IF ~  GlobalLT("Chapter","GLOBAL",2)
~ THEN REPLY #6275 /* ~Иди вперед, я последую за тобой, куда бы ты ни повел меня.~ */ GOTO 10
  IF ~  Global("Chapter","GLOBAL",2)
~ THEN REPLY #6275 /* ~Иди вперед, я последую за тобой, куда бы ты ни повел меня.~ */ GOTO 11
  IF ~  Global("Chapter","GLOBAL",3)
~ THEN REPLY #6275 /* ~Иди вперед, я последую за тобой, куда бы ты ни повел меня.~ */ GOTO 12
  IF ~  GlobalGT("Chapter","GLOBAL",3)
~ THEN REPLY #6275 /* ~Иди вперед, я последую за тобой, куда бы ты ни повел меня.~ */ GOTO 13
  IF ~  False()
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #6276 /* ~Я помогу тебе расправиться с бандитами, но только если расскажешь, почему ты потратил несколько месяцев на то, чтобы их выследить.~ */ GOTO 6
  IF ~  False()
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #6276 /* ~Я помогу тебе расправиться с бандитами, но только если расскажешь, почему ты потратил несколько месяцев на то, чтобы их выследить.~ */ DO ~SetGlobal("bd_kivans_revenge","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #6276 /* ~Я помогу тебе расправиться с бандитами, но только если расскажешь, почему ты потратил несколько месяцев на то, чтобы их выследить.~ */ DO ~SetGlobal("bd_kivans_revenge","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0
  SAY #406 /* ~Возможно, наши пути еще пересекутся.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 8 even though they appear after this state */
~  False()
~ THEN BEGIN 5 // from:
  SAY #407 /* ~Последние несколько дней я выслеживаю группу бандитов. Если хочешь, мы можем пойти по их следу вместе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.5
  SAY #408 /* ~Это не твое дело.~ */
  IF ~~ THEN REPLY #418 /* ~Что ж, тогда ты мне не нужен!~ */ GOTO 9
  IF ~  GlobalLT("Chapter","GLOBAL",2)
~ THEN REPLY #419 /* ~Что ж, кажется, ты действительно этого жаждешь. Мне не помешает хороший воин, так почему бы тебе не пойти со мной?~ */ GOTO 10
  IF ~  Global("Chapter","GLOBAL",2)
~ THEN REPLY #419 /* ~Что ж, кажется, ты действительно этого жаждешь. Мне не помешает хороший воин, так почему бы тебе не пойти со мной?~ */ GOTO 11
  IF ~  Global("Chapter","GLOBAL",3)
~ THEN REPLY #419 /* ~Что ж, кажется, ты действительно этого жаждешь. Мне не помешает хороший воин, так почему бы тебе не пойти со мной?~ */ GOTO 12
  IF ~  GlobalGT("Chapter","GLOBAL",3)
~ THEN REPLY #419 /* ~Что ж, кажется, ты действительно этого жаждешь. Мне не помешает хороший воин, так почему бы тебе не пойти со мной?~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 3.6 3.7
  SAY #409 /* ~Их главарь, полуогр по имени Тазок, лишил жизни того, кто был мне очень дорог.~ */
  IF ~~ THEN REPLY #420 /* ~Мне не нужен помешанный на мести. Можешь идти.~ */ GOTO 9
  IF ~  GlobalLT("Chapter","GLOBAL",2)
~ THEN REPLY #6280 /* ~Спасибо за честность. Можешь присоединиться ко мне.~ */ GOTO 10
  IF ~  Global("Chapter","GLOBAL",2)
~ THEN REPLY #6280 /* ~Спасибо за честность. Можешь присоединиться ко мне.~ */ GOTO 11
  IF ~  Global("Chapter","GLOBAL",3)
~ THEN REPLY #6280 /* ~Спасибо за честность. Можешь присоединиться ко мне.~ */ GOTO 12
  IF ~  Global("BeatTazok","GLOBAL",1)
~ THEN REPLY #32797 /* ~Этот зверь... уже встречался мне... и мы сражались. Он сбежал, но, разумеется, такого больше не повторится.~ */ GOTO 14
  IF ~  GlobalGT("chapter","GLOBAL",3)
Global("BeatTazok","GLOBAL",0)
~ THEN REPLY #32891 /* ~Я тоже разыскиваю Тазока. Мне удалось найти его лагерь, но его самого пока нет.~ */ GOTO 14
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #6281 /* ~Скажу тебе только одно, <GIRLBOY>, мне нужна твоя помощь, чтобы отомстить. Злой полуогр Тазок убил мою возлюбленную, Дехериану. Он ответит за это злодеяние, и я позабочусь об этом!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.0 6.0 7.0
  SAY #7069 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 6.1 7.1
  SAY #7070 /* ~Надеюсь, мы сработаемся.~ */
  IF ~  Global("TazokSays","GLOBAL",1)
~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",0)
~ THEN DO ~AddJournalEntry(32760,QUEST)
SetGlobalTimer("Kivan","GLOBAL",TWENTY_DAYS)
JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",1)
~ THEN DO ~AddJournalEntry(27212,QUEST)
SetGlobalTimer("Kivan","GLOBAL",TWENTY_DAYS)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2 6.2 7.2
  SAY #7070 /* ~Надеюсь, мы сработаемся.~ */
  IF ~  Global("TazokSays","GLOBAL",1)
~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",0)
~ THEN DO ~AddJournalEntry(32760,QUEST)
SetGlobalTimer("Kivan","GLOBAL",FOURTEEN_DAYS)
JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",1)
~ THEN DO ~AddJournalEntry(27212,QUEST)
SetGlobalTimer("Kivan","GLOBAL",FOURTEEN_DAYS)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.3 6.3 7.3
  SAY #7070 /* ~Надеюсь, мы сработаемся.~ */
  IF ~  Global("TazokSays","GLOBAL",1)
~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",0)
~ THEN DO ~AddJournalEntry(32760,QUEST)
SetGlobalTimer("Kivan","GLOBAL",SEVEN_DAYS)
JoinParty()
~ EXIT
  IF ~  Global("TazokSays","GLOBAL",0)
Global("bd_kivans_revenge","GLOBAL",1)
~ THEN DO ~AddJournalEntry(27212,QUEST)
SetGlobalTimer("Kivan","GLOBAL",SEVEN_DAYS)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 3.4 6.4
  SAY #7070 /* ~Надеюсь, мы сработаемся.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 7.4 7.5
  SAY #32798 /* ~Хорошо. Я рад, что он избежал смерти еще ненадолго... Я с нетерпением хочу увидеть, как жизнь будет угасать в его глазах. Медленно.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
