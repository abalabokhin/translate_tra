// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DOSENTRY.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOSENTRY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #8243 /* ~You halt.~ */
  IF ~~ THEN REPLY #8696 /* ~Greetings.~ */ GOTO 1
  IF ~~ THEN REPLY #8697 /* ~What's going on?~ */ GOTO 1
  IF ~~ THEN REPLY #8698 /* ~No.~ */ GOTO 2
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #8691 /* ~You trespass on orog territory.~ */
  IF ~~ THEN REPLY #8692 /* ~I didn't mean to trespass.~ */ GOTO 2
  IF ~~ THEN REPLY #8693 /* ~I'll be leaving, then.~ */ GOTO 2
  IF ~~ THEN REPLY #8694 /* ~So?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1 1.2
  SAY #8695 /* ~No matter. You die now.~ */
  IF ~~ THEN REPLY #8699 /* ~We'll see about that.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #8700 /* ~What, just you? Hahaha!~ */ DO ~Enemy()
~ EXIT
END
