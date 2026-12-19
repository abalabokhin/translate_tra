// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DFLEEZUM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFLEEZUM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7934 /* ~Hey! What 'er you doin' here?~ */
  IF ~~ THEN REPLY #10450 /* ~Uh, I must have lost my way. Perhaps you could help me.~ */ GOTO 1
  IF ~  Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #10451 /* ~I'm looking for Marketh. I've come to put an end to his tyranny.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10452 /* ~I reckon I might be able to. Where'r ya headed?~ */
  IF ~  Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #10453 /* ~To Marketh. I have come to stop his mad reign.~ */ GOTO 2
  IF ~  Global("Know_Seth","GLOBAL",1)
~ THEN REPLY #10456 /* ~I'm looking for Seth.~ */ GOTO 3
  IF ~~ THEN REPLY #10458 /* ~Oh, nowhere in particular. Farewell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #10459 /* ~Whoa, now, stranger. I can't let you do that. Marketh saved me and my brother's lives when I was imprisoned years ago. I'm obliged to keep him safe from harm.~ */
  IF ~~ THEN REPLY #10460 /* ~Why were you imprisoned?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #10461 /* ~Seth? That little runt's usually down by the front of the palace, harassing everyone who passes by. If ya can't find him there, he might be in his room on the third floor.~ */
  IF ~~ THEN REPLY #10462 /* ~Great. Thanks and farewell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #10463 /* ~The bell's on the third floor. I dunno what you'd want with it, but yeah... it's up there. Hmm...~ */
  IF ~~ THEN REPLY #10462 /* ~Great. Thanks and farewell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #10466 /* ~A long time ago, I led some men into battle. I got some people killed. I'm not proud a' what I done, but I did my time like a man. Me and my brother got framed for murder when we was in jail. We was to be hanged.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #10491 /* ~Marketh had a plan to escape, but he needed some experienced warriors to help him git out. He picked me and my brother. We been protectin' him ever since.~ */
  IF ~  Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #10492 /* ~Where's Marketh? I'm going to go talk to him.~ */ GOTO 7
  IF ~~ THEN REPLY #10494 /* ~That's great. Farewell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 1.2 3.0 4.0 6.0 6.1
  SAY #10495 /* ~I'm sorry, stranger, but I can't let ya go. I get the impression you're up to no good. I'm a gonna have to prevent you from wandering around in my employer's home, causin' mischief and the like.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
