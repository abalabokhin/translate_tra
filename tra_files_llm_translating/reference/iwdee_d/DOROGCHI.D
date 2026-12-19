// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DOROGCHI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOROGCHI~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #6186 /* ~Who are you? What you do here?~ */
  IF ~  Global("Saablic_Quest","GLOBAL",1)
~ THEN REPLY #8479 /* ~I am looking for the orog chieftain.~ */ GOTO 1
  IF ~~ THEN REPLY #8481 /* ~Just passing through.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8482 /* ~You have found him. What do you want?~ */
  IF ~~ THEN REPLY #8483 /* ~I have come to obtain your badge.~ */ GOTO 2
  IF ~~ THEN REPLY #8484 /* ~I suggest you defend yourself.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #8485 /* ~You will get nothing, and you will die.~ */
  IF ~~ THEN REPLY #8486 /* ~I beg to differ.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8487 /* ~The wizard?! Where IS he?!~ */
  IF ~~ THEN REPLY #8488 /* ~In these caves, just north of here.~ */ GOTO 4
  IF ~~ THEN REPLY #8489 /* ~Sorry, I can't tell you that.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8490 /* ~You! You stay here while we kill him.~ */
  IF ~~ THEN REPLY #8491 /* ~Okay.~ */ DO ~SetGlobal("Attack_Saablic","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #8492 /* ~Then you will die now.~ */
  IF ~~ THEN REPLY #8493 /* ~I don't think so.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #8494 /* ~Nobody passes through. You die.~ */
  IF ~~ THEN REPLY #8495 /* ~We'll see about that.~ */ DO ~Enemy()
~ EXIT
END
