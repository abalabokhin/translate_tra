// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDVICTIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDVICTIM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #52494 /* ~P-please... no more! *groan* I beg of you! I... I have done nothing to offend y-you, h-have I?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #52495 /* ~I... I'll be a b-b-better slave! Really, I will! J-just... d-don't do this!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #52496 /* ~No! No! I d-don't want to d-die! Don't p-press the button!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #52497 /* ~*groan* Ooohhhh... oooohhh, nooo, no...~ */
  IF ~~ THEN EXIT
END
