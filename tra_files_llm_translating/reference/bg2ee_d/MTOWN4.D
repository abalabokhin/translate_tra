// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWN4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWN4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 3 even though they appear after this state */
~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #13945 /* ~I witnessed the wizard going crazy myself! Fire and sorcery he used, terrorizing everyone!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 3 even though they appear after this state */
~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #13947 /* ~I was told by a friend that a Talassan priest disappeared two days ago. Can't say I'm particularly saddened by it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 3 even though they appear after this state */
~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #13949 /* ~Crime has been awful lately. I was pickpocketed three times last week, and I didn't even realize it until I returned home! Bah!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown4jan","AR0700",0)
~ THEN BEGIN 3 // from:
  SAY #13961 /* ~I was told by a friend that Lehtinan has a pretty shady business set up at the Copper Coronet. I wonder what he meant?~ */
  IF ~~ THEN DO ~SetGlobal("mtown4jan","AR0700",1)~ EXTERN ~JANJ~ 46
END

IF WEIGHT #5 /* Triggers after states #: 6 even though they appear after this state */
~RandomNum(5,4)~ THEN BEGIN 4 // from:
  SAY #13985 /* ~My cousin is a wizard, poor chap. He moved to Baldur's Gate so the cowled ones wouldn't bother him.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~RandomNum(5,5)~ THEN BEGIN 5 // from:
  SAY #14477 /* ~The weather has been quite dry here, hasn't it? I'm waiting for it to start raining myself.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~See("Viconia")
InParty("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown4viconia","AR0700",0)~ THEN BEGIN 6 // from:
  SAY #14487 /* ~By Lathander! Is that not one of the dark elves amongst you? How utterly appalling!~ */
  IF ~~ THEN DO ~SetGlobal("mtown4viconia","AR0700",1)~ EXTERN ~VICONIJ~ 0
END
