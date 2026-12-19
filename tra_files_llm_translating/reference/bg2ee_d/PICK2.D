// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PICK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PICK2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22339 /* ~Oh, pardon me, friend... I think you dropped something here...~ */
  IF ~CheckStatGT(LastTalkedToBy,14,WIS)~ THEN REPLY #22342 /* ~Thief! How dare you steal from me!~ */ GOTO 1
  IF ~~ THEN REPLY #22343 /* ~Hey! What are you doing? Did you just pick my pocket?!~ */ GOTO 2
  IF ~~ THEN REPLY #22344 /* ~Move along, gnome.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22349 /* ~Oh, no, no. I wasn't stealing this, my friend. Here you go!~ */
  IF ~~ THEN DO ~GiveGoldForce(10)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22350 /* ~Er... no, no, of course not. Oh, look up there! What is that?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #22354 /* ~Of course. Just trying to be helpful, is all.~ */
  IF ~~ THEN DO ~SetGlobal("RunAway","LOCALS",1)
~ EXIT
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #22355 /* ~I say... you're being rather rude with that accusing glare of yours. I am but an innocent gnome!~ */
  IF ~~ THEN EXIT
END
