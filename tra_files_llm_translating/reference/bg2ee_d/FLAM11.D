// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAM11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAM11~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #7549 /* ~Your words are strange, wizard. Stranger still are the thoughts behind them. Er, stand back a step if you don't mind. Boo has expressed a dislike for your company, and I cannot say I am surprised...~ [MINSC71] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7550 /* ~Is the hamster speaking to you now, Minsc? Are his thoughts entertaining?~ [EDWIN68] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 2 // from:
  SAY #9009 /* ~Oh... I... I need some healing... Oh, it hurts so much!~ [AERIE15] */
  IF ~~ THEN EXIT
END
