// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RGRSTA01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RGRSTA01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33465 /* ~Answer my words, and you shall receive what all seek. Are you ready for the test?~ */
  IF ~~ THEN REPLY #33467 /* ~No one said anything about a test!~ */ GOTO 1
  IF ~~ THEN REPLY #33470 /* ~I am ready.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1 2.2 3.0 3.2 4.0
  SAY #33468 /* ~Return when the wisdom of Amaunator has filled you with its grace and beauty as the light fills you with warmth and health.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.1
  SAY #33473 /* ~Shadows die when touched by...~ */
  IF ~~ THEN REPLY #33474 /* ~Light, of course.~ */ GOTO 3
  IF ~~ THEN REPLY #33475 /* ~I'm fairly certain that ghouls can kill shadows.~ */ GOTO 1
  IF ~~ THEN REPLY #33476 /* ~The magic of a mighty mage.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #33477 /* ~Very good. Now, the second question. This temple holds...~ */
  IF ~~ THEN REPLY #33478 /* ~Priests.~ */ GOTO 1
  IF ~~ THEN REPLY #33479 /* ~Shadow mages.~ */ GOTO 5
  IF ~~ THEN REPLY #33481 /* ~Drunken sailors.~ */ GOTO 1
END

IF ~Global("ShadowSunStatue","GLOBAL",0)
NumTimesTalkedToGT(0)~ THEN BEGIN 4 // from:
  SAY #33485 /* ~Are you ready to try the test of knowledge once more?~ */
  IF ~~ THEN REPLY #33500 /* ~No, I am not wise yet.~ */ GOTO 1
  IF ~~ THEN REPLY #33501 /* ~Yes.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #33489 /* ~True. Now for the third question.~ */
  IF ~~ THEN REPLY #33491 /* ~How many questions are you going to ask me?~ */ GOTO 6
  IF ~~ THEN REPLY #33493 /* ~Go on, let's get this over with.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #33495 /* ~Three. This will be the last one.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0
  SAY #33496 /* ~Lightstone, Dawn's Light, and Sun Rays are all example of what?~ */
  IF ~~ THEN REPLY #33497 /* ~Magical tomes.~ */ GOTO 8
  IF ~~ THEN REPLY #33498 /* ~Holy symbols.~ */ GOTO 9
  IF ~~ THEN REPLY #33499 /* ~Types of light.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.2
  SAY #33502 /* ~So very close, but at the same time so very far away. Return when you have the answers to my words.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #33503 /* ~Amaunator's wisdom has surely touched you. Take this holy symbol with you and use it well to guide you through the temple.~ */
  IF ~~ THEN DO ~SetGlobal("ShadowSunStatue","GLOBAL",1)~ EXIT
END
