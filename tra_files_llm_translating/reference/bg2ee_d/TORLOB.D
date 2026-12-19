// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TORLOB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TORLOB~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8470 /* ~Shop~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~True()
~ THEN BEGIN 1 // from:
  SAY #8471 /* ~I doubt it not. However, perhaps it is time to rememorize the virtues of chivalry and honesty.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8472 /* ~I know what you're about, Keldorn. Let me worry about training, and you may worry about your own affairs.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 3 // from:
  SAY #9067 /* ~Regardless, I tire of this game. You have come under the banner of another, and you shall die for it. Come, my comrades, see me prove my worth!~ */
  IF ~~ THEN EXIT
END
