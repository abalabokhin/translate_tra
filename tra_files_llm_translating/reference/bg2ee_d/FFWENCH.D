// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFWENCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFWENCH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 3 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #25640 /* ~Don't you be listenin' to none o' Samuel's talk, now. We're out of almost everything.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 3 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #25641 /* ~Have a seat, if you wish... I've got three customers to serve before I can get to you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 3 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #25643 /* ~Get fresh with me, and Samuel will be kicking your hide. He was once a great adventurer, you know.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("IKFFWenchMazzy","GLOBAL",0)
InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 3 // from:
  SAY #25644 /* ~Mazzy! How is it going, my dear? I trust everything is well?~ */
  IF ~~ THEN DO ~SetGlobal("IKFFWenchMazzy","GLOBAL",1)
~ EXTERN ~MAZZYJ~ 79
END

IF ~~ THEN BEGIN 4 // from:
  SAY #25646 /* ~Surely enough... although it was difficult to drag my Samuel away. Sorry, dear... one of the drunks is hollering. Take care!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("IKFFWenchMinsc","GLOBAL",0)
InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25642 /* ~Careful, big man! I am a halfling serving lass, not a footstool!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFWenchMinsc","GLOBAL",1)
~ EXTERN ~MINSCJ~ 50
END

IF WEIGHT #5 ~RandomNum(2,1)
Global("playhouse","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #40931 /* ~Ah, ye're one of the folks that's taken over the playhouse, aren't you? Well, I don't know why Samuel even lets that place out. All folks around here do is criticize it... no offense.~ */
  IF ~~ THEN EXIT
END
