// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TBSER1.DLG
// source   : data/ee.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TBSER1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #99858 /* ~Hey there! Wasn't that easy? What I'm going to do now is turn hostile. My circle will turn red, and then you can tap on me to attack.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #39199 /* ~All right then! Let's go... hit me if you can!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  Global("Hit","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #39200 /* ~Well done! That was a good hit. Belt will talk with you now.~ [TTSER102] */
  IF ~~ THEN DO ~SetGlobal("Hit","LOCALS",0)
SetGlobal("TutorialLesson","GLOBAL",3)
EscapeArea()
~ EXIT
END
