// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TALMISS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TALMISS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #30221 /* ~Chaos prevail! Do you require the services of Talos?~ */
  IF ~~ THEN REPLY #30222 /* ~I do.~ */ DO ~StartStore("temtalos",LastTalkedToBy())
~ EXIT
  IF ~~ THEN REPLY #30223 /* ~Not at present.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #30224 /* ~Leave then, for Talos will only abide your presence for so long.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~GlobalTimerNotExpired("StoleAmulet","AR0904")
~ THEN BEGIN 2 // from:
  SAY #30225 /* ~Some idiot thief has stolen my necklace! Talos curse you, for there shall be no services offered this day!~ */
  IF ~~ THEN EXIT
END
