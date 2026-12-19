// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRRAK02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRRAK02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~True()~ THEN BEGIN 0 // from:
  SAY #43553 /* ~I have nothing to say to you. If you must speak, speak to... to Grandmother. Yes.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("attacked","LOCALS",1)~ THEN BEGIN 1 // from:
  SAY #43554 /* ~You dare to attack us?! You dare! You are not even one of the filthy djinn who hunt us!~ */
  IF ~~ THEN EXTERN ~TRRAK01~ 4
END
