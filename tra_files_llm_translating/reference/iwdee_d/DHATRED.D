// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHATRED.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHATRED~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16924 /* ~What you want?~ */
  IF ~~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ GOTO 2
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #16927 /* ~Now what?~ */
  IF ~~ THEN REPLY #16925 /* ~I was wondering what you are doing.~ */ GOTO 2
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #16929 /* ~I hate this place. It make no sense.~ */
  IF ~~ THEN REPLY #16930 /* ~What makes no sense?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #16931 /* ~These... displays. All displays. Why? What it for? It make no sense.~ */
  IF ~~ THEN REPLY #16932 /* ~These creatures were once alive and swimming freely. People would come here to appreciate their beauty.~ */ GOTO 4
  IF ~~ THEN REPLY #16933 /* ~I have been asking myself the same question.~ */ GOTO 5
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #16935 /* ~Bah! Appreciate beauty now. All dead! Bah! Dead! I like dead...~ */
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #16936 /* ~Bah! You not help. Go away.~ */
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END
