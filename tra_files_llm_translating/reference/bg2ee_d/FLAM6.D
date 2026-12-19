// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAM6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAM6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #7476 /* ~Mazzy, your beauty and exuberance are a sheer delightful waste. I enjoy you in your own right. For someone so short, you are quite a delightfully comely lass.~ [EDWIN53] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7477 /* ~I do stoop to conquer, and lay down to indulge. My bedroll always has extra room, Mazzy. Too much of a decadent thing is wonderful.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 2 // from:
  SAY #9016 /* ~What is this delay, Deril? Do not make me chastise you for keeping us waiting. Perhaps you are not worthy?~ */
  IF ~~ THEN EXIT
END
