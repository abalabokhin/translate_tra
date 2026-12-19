// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJORILBG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJORILBG~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17100 /* ~I have better things to do than talk with you. You want something?~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 4
  IF ~~ THEN REPLY #9837 /* ~No, farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #17101 /* ~Why are you bothering me again? Go away!~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 4
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 4.0
  SAY #17206 /* ~See the throne over there and the guy in front of it? Need another hint?~ */
  IF ~~ THEN REPLY #17207 /* ~No, I think I understand quite well. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #17214 /* ~I do not like your attitude. I think I need to teach you some manners.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #17215 /* ~Ha! I'm going to enjoy this more than you can imagine. Die, scum!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1
  SAY #17216 /* ~Ha! I don't care. Go bother someone else with your questions.~ */
  IF ~~ THEN REPLY #16884 /* ~I'm here to see your leader.~ */ GOTO 2
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END
