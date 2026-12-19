// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MINERC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MINERC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #917 /* ~Detect magic~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3423 /* ~Andorian~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~RandomNum(2,2)
~ THEN BEGIN 2 // from:
  SAY #3425 /* ~Stanet~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6302 /* ~This task is the simple retrieval of some crucial documents, and you must be as discreet as possible. (As if these club-footed fools will manage.)~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #9160 /* ~One must maintain constant discipline and remember the four principles of virtue... that is my motto and everlasting burden.~ [KELDOR55] */
  IF ~~ THEN EXIT
END
