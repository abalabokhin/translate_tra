// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSLV02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSLV02~

IF ~Global("PlayerLooksLikeDrow","GLOBAL",1)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 0 // from:
  SAY #52882 /* ~Please don't... don't hurt me! I've done nothing wrong! I... I will try to perform my tasks quicker...~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,15)~ EXIT
END

IF ~Global("PlayerLooksLikeDrow","GLOBAL",1)
Gender(LastTalkedToBy,MALE)~ THEN BEGIN 1 // from:
  SAY #52883 /* ~I am but a slave, sir... please don't hurt me. I am only trying to do my job, as you command...~ */
  IF ~~ THEN EXIT
END

IF ~Global("PlayerLooksLikeDrow","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #52884 /* ~S-surfacers? Here?! Thank the gods! P-please... please... free me! Remove my chains and let me escape, I beg of you!~ */
  IF ~~ THEN REPLY #52887 /* ~Very well... your chains do not look strong. This will only take a second.~ */ GOTO 3
  IF ~~ THEN REPLY #52888 /* ~Forget it, I've more important things to do.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #52885 /* ~Th-thank you! Thank you! There... there are others here I must free! I've got to help them! There must be a way out!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #52886 /* ~Y-you... you will not help me? Damn your soul! Damn your soul to the Abyss!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,60)~ EXIT
END
