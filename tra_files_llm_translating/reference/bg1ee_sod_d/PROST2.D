// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #8230 /* ~Ищешь компанию, детка? Хотя, думаю, нет. Похоже, тебя другая «тусовка» ждет. Что ж, может быть, в другой жизни.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #8231 /* ~О-о, какая жалость, миледи. Гунтера сегодня как раз нету.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8232 /* ~Тебе незачем было использовать на меня это заклинание очарования, я и так от тебя без ума, красотуля.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9104 /* ~Ты ничего от меня не получишь!~ */
  IF ~~ THEN EXIT
END
