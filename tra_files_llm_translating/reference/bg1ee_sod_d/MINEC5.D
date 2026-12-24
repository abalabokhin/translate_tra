// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINEC5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINEC5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4406 /* ~Итак, снова <MANWOMAN>-неумеха. Что ж, я не удивлен! Мне надоело работать на тебя и твоих хозяев из Железного Трона. Давай, покажи, что можешь! Меня всё равно моя жизнь больше не волнует!~ */
  IF ~~ THEN REPLY #4394 /* ~Конечно, я сделаю тебе такое одолжение.~ */ EXIT
  IF ~~ THEN REPLY #4407 /* ~Мне не нужны неприятности.~ */ EXIT
  IF ~~ THEN REPLY #4408 /* ~Похоже, ты меня с кем-то путаешь. Я не служу Железному Трону, наоборот, я собираюсь их свергнуть. Может быть, поможешь мне?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #4409 /* ~Думаешь, я совсем дурак?! Почему бы тебе не пойти и не трахнуть пару овец? Не желаю больше слушать твои нелепые россказни.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6306 /* ~Я всего лишь бедный несчастный шахтер и почти ничего не знаю. Мне очень жаль.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #9156 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
