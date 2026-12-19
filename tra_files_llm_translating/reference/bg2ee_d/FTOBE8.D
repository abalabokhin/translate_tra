// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOBE8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOBE8~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8185 /* ~How might you command more respect, Anomen?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8186 /* ~In time, I shall surely command more respect with these fools. 'Tis hardly much of a party that you have put together.~ [ANOMEN66] */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 2 // from:
  SAY #8187 /* ~I'm not in the mood for your complaining. Silence yourself and fall back into line.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8188 /* ~If one cannot take criticism, then one has no right to travel these roads. I've put up with criticism all of my life. Once I become a knight, I shall put up with no more.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #9060 /* ~I have come to retrieve the child, and I shall take it by force if I have to!~ */
  IF ~~ THEN EXIT
END
