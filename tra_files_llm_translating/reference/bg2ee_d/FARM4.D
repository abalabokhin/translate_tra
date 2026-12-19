// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FARM4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FARM4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 3 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #3317 /* ~You could just say you don't know. Boo makes more sense, and he does not have thumbs.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 1 // from:
  SAY #3318 /* ~It would take far more than a couple of scars to hide all the other beauty you possess, Aerie.~ */
  IF ~~ THEN EXTERN ~FTOWN3~ 0
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6143 /* ~Melodic Chain +3~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 3 // from:
  SAY #8986 /* ~I... I...~ */
  IF ~~ THEN EXIT
END
