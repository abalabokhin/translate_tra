// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRAINER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRAINER1~

IF ~!Dead("KalahIllusion")
~ THEN BEGIN 0 // from:
  SAY #14910 /* ~Aiiieeeya! Oh! Ah, oh. You startled me, please forgive me. *shudder*~ */
  IF ~~ THEN REPLY #14911 /* ~What is the problem?~ */ GOTO 3
  IF ~~ THEN REPLY #14912 /* ~Next time watch what you're doing.~ */ GOTO 1
  IF ~~ THEN REPLY #14913 /* ~You should try to calm down. I'll leave you alone.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #14914 /* ~Y-yes, of course. D-d-didn't mean to f-frighten you, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 3.1
  SAY #14915 /* ~I *gulp* I'll try. Good b-b-business to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #14916 /* ~The p-problem? I was in the circus tent, and I g-g-got out just in time! Just in time to save my life! *gasp* Oh, it was t-terrible!~ */
  IF ~~ THEN REPLY #14917 /* ~Relax and tell me what happened from the beginning, friend.~ */ GOTO 12
  IF ~~ THEN REPLY #14918 /* ~Quit your whining and stop bothering me. I've better things to do.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 12.0
  SAY #14919 /* ~I don't know who the performer was. I was so mad about b-being delayed, you see, I stayed in the b-back of the tent and p-prepared my tigers.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 5 // from: 13.0
  SAY #14920 /* ~Their bodies began shifting right before my eyes! The tent was disappearing, being replaced by... things I had n-never seen before! I ran for the exit.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #14921 /* ~I escaped j-j-just in time! I'm the only one who c-came out, and no one who has g-gone in has come back. *shudder* The th-things I saw. Horrible!~ */
  IF ~~ THEN REPLY #14922 /* ~Are you sure you don't know anything about this "special performance"?~ */ GOTO 9
  IF ~~ THEN REPLY #14923 /* ~What kinds of things did you see when you fled, Fearghus?~ */ GOTO 14
  IF ~~ THEN REPLY #14925 /* ~I think I may have to take a closer look into this.~ */ GOTO 8
  IF ~~ THEN REPLY #14926 /* ~I've never heard such a ridiculous story in my life.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.3 9.2 10.2
  SAY #14928 /* ~N-no! It's the truth! I s-swear! *shudder*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2 9.1 10.1
  SAY #14929 /* ~I wouldn't g-go in the tent if I were you. Oh, I don't know what I'm going to d-do! *shudder* I'm so frightened!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0 10.0
  SAY #14948 /* ~N-no. Somebody came who the b-boss knew, and wanted to do something sp-special. I don't know who it was or why this happened.~ */
  IF ~~ THEN REPLY #14949 /* ~What kinds of things did you see when you fled, Fearghus?~ */ GOTO 14
  IF ~~ THEN REPLY #14950 /* ~I think I may have to take a closer look into this.~ */ GOTO 8
  IF ~~ THEN REPLY #14951 /* ~I've never heard such a ridiculous story in my life.~ */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 14.0
  SAY #14952 /* ~The whole tent was being replaced b-by something else, like we were b-being moved somewhere. I d-don't know. *shudder*~ */
  IF ~~ THEN REPLY #14953 /* ~Are you sure you don't know anything about this "special performance"?~ */ GOTO 9
  IF ~~ THEN REPLY #14954 /* ~I think I may have to take a closer look into this.~ */ GOTO 8
  IF ~~ THEN REPLY #14955 /* ~I've never heard such a ridiculous story in my life.~ */ GOTO 7
END

IF ~Dead("KalahIllusion")~ THEN BEGIN 11 // from:
  SAY #19642 /* ~Th-the circus has been s-s-saved? Oh, I m-must see this for m-myself! Thank you so much!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.0
  SAY #24996 /* ~Well, I g-go by Tatu the Tiger Tamer. I was g-going to put on my sh-show this morning, b-but it got delayed because of a special p-performance.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 13 // from: 4.0
  SAY #24998 /* ~Not long after th-that, I felt sick all over. The tent g-got all wavy. I looked out into the main t-tent at the audience... th-they were all changing!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 14 // from: 6.1 9.0
  SAY #24999 /* ~I, I'm not sure. People were changing, I could see it with m-my eyes. Like their skin was m-m-melting.~ */
  IF ~~ THEN GOTO 10
END
