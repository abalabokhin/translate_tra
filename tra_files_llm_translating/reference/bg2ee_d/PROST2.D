// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PROST2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PROST2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #8230 /* ~Praise the goddess! My thanks for your timely intervention!~ [VICONIB1] */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #8231 /* ~Arrogant or extremely competent. Believe what you wish; my tale is true.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8232 /* ~This is true. Still, I should not complain. These incidental battles are a part of life and are over so quickly that they cause only a little inconvenience.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 3 // from:
  SAY #9104 /* ~Mazzy~ */
  IF ~~ THEN EXIT
END
