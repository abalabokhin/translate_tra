// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GLART.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GLART~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #19961 /* ~Тебе нельзя входить туда! Гноллов держат в пещере, пока все не успокоится. Если войдешь... не надейся, что сможешь выйти!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Dead("GARCLAX")
~ THEN BEGIN 1 // from:
  SAY #20610 /* ~Я же говорил, что в пещере гноллы. Не нужно было тебе лезть туда, Арденор сейчас не в настроении.~ */
  IF ~~ THEN EXIT
END
