// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMBRID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMBRID~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20556 /* ~"Gllgghh" indeed! Now for the rest of you!~ */
  IF ~~ THEN REPLY #20557 /* ~Yes, let's make this very easy indeed! Kracer, take the shot!~ */ GOTO 1
  IF ~~ THEN REPLY #20559 /* ~Druids are so much fun when they curse. To the dance, me fellows!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20560 /* ~Eughh, should I let ye polish me boots while you're down on your knees? Ye have the spine of a noble, that is for certain. What the... hold still, lassie!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20561 /* ~Oh for crying at the moon, don't prostrate yourself before this weasel. That's all I'm going to stand!~ */
  IF ~~ THEN EXIT
END
