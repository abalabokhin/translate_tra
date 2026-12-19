// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHIGHTOR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHIGHTOR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1350 /* ~Ah. A visitor. Stay still for a moment. I can't see you clearly. My eyes are no longer strong. Have you come as a student or a patient?~ */
  IF ~~ THEN REPLY #1351 /* ~Uh... what?~ */ GOTO 1
  IF ~~ THEN REPLY #1352 /* ~A student, of course.~ */ GOTO 2
  IF ~~ THEN REPLY #1353 /* ~Patient.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1354 /* ~Student or patient... it's a simple question.~ */
  IF ~~ THEN REPLY #1355 /* ~For what purpose?~ */ GOTO 4
  IF ~~ THEN REPLY #1356 /* ~I'm a student.~ */ GOTO 2
  IF ~~ THEN REPLY #1357 /* ~I'm a patient.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 4.1
  SAY #1358 /* ~Excellent! Yxunomei finally listened to my requests. Now, children, if you are to become truly cultured in our society, you must learn the fine vocation that I learned over a thousand years ago. It is the most graceful, demanding art that our society has produced.~ */
  IF ~~ THEN REPLY #1359 /* ~And what, exactly, is this art?~ */ GOTO 5
  IF ~~ THEN REPLY #1360 /* ~I'm sure it is, you reptilian monster. Die!~ */ GOTO 6
  IF ~~ THEN REPLY #1361 /* ~Can you excuse me for a moment? I'll be right back.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 4.2
  SAY #1362 /* ~Ah. More hypnotized candidates from the baptist. Perhaps you will possess some of the knowledge we are looking for. Lie down on that table while I get out my instruments. I only hope you last a bit longer than your friends. Humanoids are such fragile creatures.~ */
  IF ~~ THEN REPLY #1364 /* ~We'll see who's weak, fiend.~ */ GOTO 6
  IF ~~ THEN REPLY #1365 /* ~Sure, just hold on a second...~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #1366 /* ~Need you ask?~ */
  IF ~~ THEN REPLY #1367 /* ~Well... yes.~ */ GOTO 7
  IF ~~ THEN REPLY #1368 /* ~Of course not. I'm a student.~ */ GOTO 2
  IF ~~ THEN REPLY #1369 /* ~No. I'm a patient.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #1370 /* ~Torture, of course. It is the method by which our people have gathered information for thousands of years. When purebloods like you are few or ineffective, we must rely on much more direct means for learning about our foes.~ */
  IF ~~ THEN REPLY #1371 /* ~Only creatures as vile as you would ever think of torture as an art.~ */ GOTO 6
  IF ~~ THEN REPLY #1372 /* ~Sure... I guess.~ */ GOTO 7
  IF ~~ THEN REPLY #1373 /* ~Yeah! That's what I've always thought, too. Torture's great.~ */ DO ~IncrementGlobal("Torturer_Bluff","GLOBAL",-1)
IncrementGlobal("LAW","GLOBAL",-1)
~ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 2.1 3.0 5.0
  SAY #1374 /* ~Damn these weak eyes for failing me! No matter. You will suffer all the same, weaklings.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2 3.1 4.0 5.1 5.2
  SAY #1375 /* ~Wait... wait... something about you doesn't seem right... Impostors! Impostors! Damn my eyes for failing me!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
