// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLHALF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLHALF02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
Global("slhalf02mazzy","AR0400",0)
~ THEN BEGIN 0 // from:
  SAY #20005 /* ~Prithee, but you are a stout! You remind me of Littleman!~ */
  IF ~~ THEN DO ~SetGlobal("slhalf02mazzy","AR0400",1)~ EXTERN ~MAZZYJ~ 71
END

IF WEIGHT #1 ~See("Keldorn")
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,2)
Global("slhalf02keldorn","AR0400",0)
~ THEN BEGIN 1 // from:
  SAY #20009 /* ~Oh, my... you're the biggest Big Folk I think I've ever seen!~ */
  IF ~~ THEN DO ~SetGlobal("slhalf02keldorn","AR0400",1)~ EXTERN ~KELDORJ~ 58
END

IF WEIGHT #6 /* Triggers after states #: 6 5 4 3 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #20011 /* ~Oooh, I worry that Yondalla has abandoned us! Life here in the slums has become just terrible of late!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~!Dead("KalahIllusion")
RandomNum(2,1)
~ THEN BEGIN 3 // from:
  SAY #20014 /* ~My wee stouts were so wishing to go to that circus. I hear it is closed, however. How very sad.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Dead("KalahIllusion")
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #20015 /* ~You be the one who saved the circus, aren't you?! My, but you are a marvel!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~RandomNum(3,1)
~ THEN BEGIN 5 // from:
  SAY #20016 /* ~I'm having trouble finding some bread or cheese anywhere.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~RandomNum(3,2)
~ THEN BEGIN 6 // from:
  SAY #20017 /* ~*sigh* I do so miss the burrows.~ */
  IF ~~ THEN EXIT
END
