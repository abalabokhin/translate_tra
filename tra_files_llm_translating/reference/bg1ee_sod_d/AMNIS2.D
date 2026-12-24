// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNIS2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNIS2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3216 /* ~Что ты здесь делаешь?! Это казармы солдат Амна. Если у тебя нет веских причин здесь находиться, тебе лучше уйти.~ */
  IF ~~ THEN REPLY #3219 /* ~Ох, извиняюсь, я уже ухожу.~ */ EXIT
  IF ~~ THEN REPLY #3220 /* ~Я хочу вступить в ряды армии Амна.~ */ GOTO 1
  IF ~~ THEN REPLY #3221 /* ~Мне просто хотелось осмотреться.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3217 /* ~Нам не нужны новобранцы. А теперь уходи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3218 /* ~Нечего тут осматриваться. А теперь убирайся отсюда!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  True()
~ THEN BEGIN 3 // from:
  SAY #3222 /* ~Убирайся сейчас же, или мы выведем тебя силой, если понадобится.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Amnish2","GLOBAL",10)
~ EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #5749 /* ~Я всего лишь стражник. Не думаю, что могу тебе что-нибудь рассказать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8908 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END
