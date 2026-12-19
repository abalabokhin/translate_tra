// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CORANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CORANP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #15453 /* ~If you refuse to give me a straight answer, then you must answer to Kelemvor!~ */
  IF ~~ THEN REPLY #15454 /* ~Don't bother me, commoner. I'm here to see Hendak. I hear he's a brute!~ */ DO ~~ GOTO 1
  IF ~~ THEN REPLY #15455 /* ~I have offered you a chance to rest and prepare. None shall wonder why this chance has now been removed from you. The game will continue now...~ */ DO ~~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15456 /* ~I say, get me a chilled glass, servant. I grow rather warm in here.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #15457 /* ~Are you prepared to continue to Kalah's domain?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #0 ~false()~ THEN BEGIN 3 // from:
  SAY #15432 /* ~Congratulations, <CHARNAME>, Kalah is most amused by your progress. You may yet live as long as you continue to provide such entertainment. Are you ready to proceed?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #1 ~false()~ THEN BEGIN 4 // from:
  SAY #15433 /* ~Hoy there! Are you going to enter the fights? I hear they can get exceptionally barbaric!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16796 /* ~This area lacks a Herald currently, and I seek to establish one. You will help, by doing what's right. You know what is right, don't you?~ */
  IF ~~ THEN DO ~~ EXIT
END
