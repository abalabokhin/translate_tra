// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL14.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL14~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8303 /* ~Темно, сыро, и так убого. Мама бы однозначно вышла из себя, если бы увидела меня здесь. Какой разврат и вырождение... И мне это нравится!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8304 /* ~Ну, надо же! Похоже, я на мели. Спустил все деньги на удовольствия, но всё же...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  NumTimesTalkedToGT(1)
~ THEN BEGIN 2 // from:
  SAY #8305 /* ~О-о, а ты, похоже, хочешь остаться в стороне от происходящего. Пожалуй, надо будет вернуться, когда я смогу позволить себе снять и тебя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8306 /* ~Мы должны заглянуть в этот бордель, <BROTHERSISTER>, и попробовать всё, что нам смогут там предложить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9142 /* ~Не подходи! Я отлуплю тебя, вот увидишь!~ */
  IF ~~ THEN EXIT
END
