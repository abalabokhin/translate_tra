// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FARM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FARM3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3315 /* ~Что ты делаешь в моем доме?! Убирайся отсюда, пока я не отлупил тебя!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Farmer","GLOBAL",20)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6142 /* ~Я знаю только одно, как одиноко быть без женщины. Я прожил на этой ферме целых двадцать три года в полном одиночестве, с тех пор как умерла моя Лиза. *вздыхает*~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  GlobalTimerExpired("Farmer","GLOBAL")
~ THEN BEGIN 2 // from:
  SAY #6893 /* ~Я уже сказал тебе убираться, так УБИРАЙСЯ!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Farmer2","GLOBAL",40)
~ EXIT
END

IF WEIGHT #3 ~  GlobalTimerExpired("Farmer2","GLOBAL")
~ THEN BEGIN 3 // from:
  SAY #6894 /* ~Ну, может, ты уйдешь уже... сделаешь одолжение?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8985 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
