// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGNTGRD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGNTGRD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16428 /* ~You want something?~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 4
  IF ~~ THEN REPLY #17076 /* ~No, farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #17077 /* ~Why are you bothering me again? Go away!~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 4
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 4.0
  SAY #17080 /* ~So keep looking for him. You're no concern of mine unless you cause trouble. Now get moving before I accidentally step on you.~ */
  IF ~~ THEN REPLY #17081 /* ~Step on me and you will find a thorn in your foot that could prove fatal.~ */ GOTO 3
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #17083 /* ~Hmm. I think I'll put that to the test. Die, scum!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1
  SAY #17086 /* ~Oh? Well, I would like you to go away... Hmm. It doesn't look like either one of us is getting what they want.~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END
