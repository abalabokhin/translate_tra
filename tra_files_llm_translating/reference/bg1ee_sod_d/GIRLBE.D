// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GIRLBE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GIRLBE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #8192 /* ~Я жду, когда папа вернется домой и уложит меня спать. Он наверняка скоро придет. Он ведь не может остаться в шахтах навсегда. Правда?~ */
  IF ~~ THEN REPLY #8193 /* ~Он не придет домой, потому что он мертв, малышка. Он пошел на удобрения, дал дуба, испустил дух, отбросил копыта, сыграл в ящик, окочурился.~ */ GOTO 2
  IF ~~ THEN REPLY #8194 /* ~Твой папа наверняка скоро вернется. Не волнуйся.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #8195 /* ~Я очень на это надеюсь. Я так по нему скучаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8196 /* ~А-а-а! Мой папа умер!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8197 /* ~Я твоя лучшая подружка.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9027 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END
