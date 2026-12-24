// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NHUNTC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NHUNTC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #937 /* ~Я действительно считаю, что герцогу Эльтану следует привести сюда подразделение Пламенного Кулака и приструнить этих лесных дикарей.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #938 /* ~Не могу поверить, что они убили Эльбана. Ублюдки! Они заплатят за это!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6319 /* ~Я благородный человек, так что можешь не сомневаться в правдивости моих слов. В этих лесах обитают несколько дикарей. Они называют себя «друидами», но это всего лишь название, скрывающее их кровожадную натуру. Этих убийц следует истребить, поскольку они уже лишили жизни одного из моих лучших друзей!~ */
  IF ~~ THEN JOURNAL #7090 /* ~Под воздействием очарования дворянин-охотник рассказал мне о том, что друиды убили его друга.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9147 /* ~Ты ничем не лучше животных, на которых я охочусь! Отвали!~ */
  IF ~~ THEN EXIT
END
