// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GNOBLEF2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GNOBLEF2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #30066 /* ~If you aren't from one of the great families or involved in the mercantile companies, then you aren't much of anyone in Amn.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #30067 /* ~Those fools in Riatavin should be rounded up and all put to death! The nerve of them trying to break away and join Tethyr!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #30068 /* ~I think it is terribly foolish that the council's members are kept secret. How do we know who rules us? And just who is my husband supposed to bribe? It's scandalous!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #30070 /* ~Business has been poor this year... I may have to go without that lovely lacquered new carriage I had my eye on. *sigh*~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
Global("gnoblef2Mazzy","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #30071 /* ~Well... will you look at that? A little halfling all dolled up in armor and such. Why, aren't you just the cutest thing?~ */
  IF ~~ THEN DO ~SetGlobal("gnoblef2Mazzy","GLOBAL",1)
~ EXTERN ~MAZZYJ~ 86
END

IF WEIGHT #1 ~InParty("Nalia")
See("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)
Global("gnoblef2Nalia","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #30074 /* ~Wait one moment... I had my change purse here but a scant moment ago? Where could it have gone? How shall I ever do my afternoon shopping?~ */
  IF ~~ THEN DO ~GiveGoldForce(18)
SetGlobal("gnoblef2Nalia","GLOBAL",1)
~ EXTERN ~NALIAJ~ 133
END

IF WEIGHT #2 ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("gnoblef2Aerie","LOCALS",0)~ THEN BEGIN 6 // from:
  SAY #50355 /* ~Oh... you look just like one of my maids there, elf. Perhaps you would care to fill in for her? My wardrobe has just been ghastly to organize without her.~ */
  IF ~~ THEN DO ~SetGlobal("gnoblef2Aerie","LOCALS",1)~ EXTERN ~AERIEJ~ 110
END

IF WEIGHT #3 ~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
RandomNum(2,2)
Global("gnoblef2Edwin","LOCALS",0)~ THEN BEGIN 7 // from:
  SAY #50357 /* ~Excuse me there... the fellow in the robes. Could you hail a carriage for me now? I would like to be taken home.~ */
  IF ~~ THEN DO ~SetGlobal("gnoblef2Edwin","LOCALS",1)~ EXTERN ~EDWINJ~ 91
END
