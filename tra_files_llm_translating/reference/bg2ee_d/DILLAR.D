// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DILLAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DILLAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 8 7 6 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8287 /* ~~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8296 /* ~Projected Image~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8297 /* ~Do not question me. Get out of here before I cut your tongue from its case.~ */ GOTO 2
  IF ~~ THEN REPLY #8298 /* ~Trapped in Maze~ */ GOTO 3
  IF ~~ THEN REPLY #8299 /* ~Imprisonment~ */ GOTO 4
  IF ~~ THEN REPLY #8300 /* ~Stoneskin~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8288 /* ~That is none of your business. Let me pass; I have not come to hurt you...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8289 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8290 /* ~If there be an evil here, old man, I assure you that we are quite well equipped for it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8291 /* ~Mislead~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #8292 /* ~Contingency Active~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 6 // from:
  SAY #8293 /* ~Protected from the Elements~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8301 /* ~~ */
  IF ~~ THEN JOURNAL #8302 /* ~Allies recruited for the struggle against Bodhi

I asked the temple of Helm to help fight Bodhi, but they said they couldn't. They suggested that I ask the Most Noble Order of the Radiant Heart if I haven't already.~ */ EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 8 // from:
  SAY #8976 /* ~I'm not exactly sure what came over me there. Glad it passed, but it seemed to do the trick. Let's see what our thick friend brings back with him.~ */
  IF ~~ THEN EXIT
END
