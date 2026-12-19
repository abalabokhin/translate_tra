// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DSAILOR1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSAILOR1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #22496 /* ~Me ship's been through some mighty terrible weather. The Sea of Swords has been a choppy and windy place for months now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #22497 /* ~Athkatla is the finest port south of Waterdeep... excellent trading here.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #22498 /* ~I hear that there's been a ship or two carryin' slaves to the port here. Can't believe they still allow that sort o' thing.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #22499 /* ~My ship's in dock, collectin' her cargo. You care to hire on?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("HaerDalis")
InParty("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
RandomNum(2,1)
Global("dsailor1haerdalis","AR0500",0)
~ THEN BEGIN 4 // from:
  SAY #22500 /* ~Sailing's the finest thing in the world, it is... nothing like spending your days on the open seas!~ */
  IF ~~ THEN DO ~SetGlobal("dsailor1haerdalis","AR0500",1)~ EXTERN ~HAERDAJ~ 35
END

IF WEIGHT #1 ~See("Korgan")
InParty("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
RandomNum(2,1)
Global("dsailor1korgan","AR0500",0)
~ THEN BEGIN 5 // from:
  SAY #22502 /* ~I have a mighty ship, she is. An' I tell you, there is nothing finer than sailing the seas of Faerûn!~ */
  IF ~~ THEN DO ~SetGlobal("dsailor1korgan","AR0500",1)~ EXTERN ~KORGANJ~ 19
END
