// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 7 6 5 even though they appear after this state */
~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #8366 /* ~Мне нужен всего один удачный бросок, ничего больше. Всего один, и я верну всё, что потерял! Ну же, Леди Удача, не подведи меня сейчас.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 7 6 5 even though they appear after this state */
~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #8367 /* ~Давай, давай! Папочке нужен новый плуг!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 even though they appear after this state */
~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #8368 /* ~А вот и денежки на корм лошадям. Чтобы хорошо бегали, а то я без них, как без ног.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 even though they appear after this state */
~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #8369 /* ~Торговые организации увольняют грузчиков направо и налево. Остается лишь работать в доках, но у меня с плечом проблемы. Пусть Леди Удача улыбнется сегодня заблудшим душам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8370 /* ~Не доставай народ за столами, малявка, а то словишь хорошую оплеуху.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("Warning","GLOBAL",1)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 5 // from:
  SAY #8371 /* ~А ну отвали! Это мой стол, и я здесь играю! Еще раз помешаешь мне, и я скормлю тебя свиньям!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("Warning","GLOBAL",1)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 6 // from:
  SAY #8372 /* ~Я предупреждал тебя, да! Но ты ведь так просто не отвяжешься, а?! Так и быть! Получай!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8374 /* ~Ты, <GIRLBOY>, похоже при деньгах. Снимешь для нас пару девочек на ночь, если заглянем в таверну «Тусклый фонарь»?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9176 /* ~Оставь меня! Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
