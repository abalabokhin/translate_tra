// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GMTOWN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GMTOWN02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #30037 /* ~I am here to join the glorious army of Amn! There are victories to be had and both coin and women to earn!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #30038 /* ~When I am finally in the army, I wonder if I will sail to Maztica and join the colonial forces there... what a wonder it would be!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #30039 /* ~I wonder if the army would send me down south to fight that ogre fellow and his false "Sythillisian Empire"? We would show those creatures what a real war is!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #30044 /* ~You aren't planning on joining the army? Coward! I'm here and eager to sign up!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
RandomNum(2,1)
Global("gmtown02Valygar","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #30045 /* ~I think joining the army is the most noble thing one can do for his nation! I cannot wait to partake in glorious victories!~ */
  IF ~~ THEN DO ~SetGlobal("gmtown02Valygar","GLOBAL",1)
~ EXTERN ~VALYGARJ~ 23
END

IF WEIGHT #1 ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
RandomNum(2,1)
Global("gmtown02Anomen","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #30047 /* ~You there! You look like the knightly sort! Are you in the army? Can I join through you?~ */
  IF ~~ THEN DO ~SetGlobal("gmtown02Anomen","GLOBAL",1)
~ EXTERN ~ANOMENJ~ 148
END

IF WEIGHT #2 ~InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
Global("gmtown02Minsc","LOCALS",0)~ THEN BEGIN 6 // from:
  SAY #50334 /* ~You there! You with all the scars and muscles! You look like you can heft a sword well; you should be joining the army and serving your country!~ */
  IF ~~ THEN DO ~SetGlobal("gmtown02Minsc","LOCALS",1)~ EXTERN ~MINSCJ~ 143
END

IF WEIGHT #3 ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,2)
Global("gmtown02Keldorn","LOCALS",0)~ THEN BEGIN 7 // from:
  SAY #50335 /* ~Wow... that is quite an impressive array you got there, sir. You must be a knight of great stature within the army.~ */
  IF ~~ THEN DO ~SetGlobal("gmtown02Keldorn","LOCALS",1)~ EXTERN ~KELDORJ~ 175
END
