// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GLAD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GLAD2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #16966 /* ~Please free us! Hendak can tell you how!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #16968 /* ~Have mercy! We are being kept as slaves to die!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #16965 /* ~The slavers bring us here to be sold to Lehtinan and used as fighters in his arena. Hendak has sworn to kill them all.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Keldorn")
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,1)
Global("glad2keldorn","AR0406",0)
~ THEN BEGIN 3 // from:
  SAY #16971 /* ~Please help us! We are slaves meant to be butchered!~ */
  IF ~~ THEN DO ~SetGlobal("glad2keldorn","AR0406",1)~ EXTERN ~KELDORJ~ 57
END

IF WEIGHT #1 ~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
Global("glad2mazzy","AR0406",0)
~ THEN BEGIN 4 // from:
  SAY #16974 /* ~Help us, if you are able! We beg you!~ */
  IF ~~ THEN DO ~SetGlobal("glad2mazzy","AR0406",1)~ EXTERN ~MAZZYJ~ 69
END

IF ~~ THEN BEGIN 5 // from:
  SAY #17358 /* ~Praise be! We are free! Free at last!~ [GLAD201] */
  IF ~~ THEN EXTERN ~HENDAK~ 15
END
