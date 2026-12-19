// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNIS2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNIS2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3216 /* ~There now, with enemies gone it is time for reflection. Those of evil intent will fear you when the time comes; no need to posture for those that already know.~ */
  IF ~~ THEN REPLY #3219 /* ~Lead by example, for the individual knows what is right and true.~ */ EXIT
  IF ~~ THEN REPLY #3220 /* ~Please, it is so dark... and late... and I am so tired. Is there no chance that we might stop and rest for a while?~ [AERIEB4] */ GOTO 1
  IF ~~ THEN REPLY #3221 /* ~You bear the wounds of battle well, Keldorn. A warrior of your ability would be well respected in my home of Rashemen.~ [MINSC59] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3217 /* ~Minsc calms... you are right... Thank you, Keldorn. You are... an inspiration to me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3218 /* ~I am glad, my dove, but if you won't let me trade Sigil, then I would even trade the moon and all its changes! Come, the night is still young and our spirits still free to fly.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~True()
~ THEN BEGIN 3 // from:
  SAY #3222 /* ~Carsomyr +5~ */
  IF ~~ THEN DO ~SetGlobalTimer("Amnish2","GLOBAL",10)
~ EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #5749 /* ~Then let us get on with whatever else you need.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 5 // from:
  SAY #8908 /* ~I have heard enough of such things. Let us quit the whining.~ */
  IF ~~ THEN EXIT
END
