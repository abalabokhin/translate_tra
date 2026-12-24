// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GIRBA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GIRBA2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8836 /* ~Я провела с папой целую неделю. Вот бы путешествия стали безопаснее, а то с ним очень скучно играть.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8837 /* ~Никто не улыбается так, как раньше. Им всем явно нужно развеселиться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 2 // from:
  SAY #8838 /* ~Некоторые девочки копят деньги, чтобы купить мечи, но я думаю, это глупо. Я хочу лук.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8839 /* ~Ты дашь мне куклу?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9024 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END
