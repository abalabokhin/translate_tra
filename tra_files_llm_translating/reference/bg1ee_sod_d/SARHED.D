// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SARHED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SARHED~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #15339 /* ~Я не допущу, чтобы кто-то узнал, что ты мне не нравишься... Защищайся!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #15341 /* ~Убирайся отсюда! Мне не нравится выражение твоего лица.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #15342 /* ~Хм. Держу пари, ты из тех искателей приключений, которые хотят изменить мир и всё такое. Что ж, иди и навтыкай ограм на юге, если тебе от этого станет легче.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27419 /* ~Охота на огров
Сархедра, довольно странная дварфская воительница, сообщила мне о лагере огров, расположенном где-то чуть южнее.~ */ EXIT
END

IF WEIGHT #1 ~  GlobalLT("OgresDead","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #15343 /* ~Кажется, я сказала тебе, иди и доставай огров! Это прямо к югу отсюда. А теперь проваливай... Ох уж эти долбаные искатели приключений...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("OgresDead","GLOBAL",2)
~ THEN BEGIN 4 // from:
  SAY #15344 /* ~Так быстро. Проклятье, я даже и не знаю. Иди и поговори с кем-нибудь еще, я не люблю давать задания. И мне, э-э... надо кое с кем встретиться в другом месте.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
IncrementGlobal("OgresDead","GLOBAL",1)
EraseJournalEntry(27419)
EscapeArea()
~ SOLVED_JOURNAL #27420 /* ~Охота на огров
Я убил огров, о которых упоминала Сархедра. Однако когда она узнала об этом, то так заволновалась, пытаясь придумать для меня новое поручение, что забыла выдать мне награду. Ладно, думаю, несколько дохлых огров — уже достаточное вознаграждение.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #15346 /* ~Может, хватит уже со мной разговаривать?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 6 // from:
  SAY #15348 /* ~А у тебя, <GIRLBOY>, с мозгами плоховато, да?~ */
  IF ~~ THEN EXIT
END
