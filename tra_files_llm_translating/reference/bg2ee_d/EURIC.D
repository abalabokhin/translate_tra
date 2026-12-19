// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EURIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EURIC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 1 even though they appear after this state */
~Global("HelpEuric","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #15242 /* ~~ [ANOMEN29] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("GivenEuricQuest", "GLOBAL",1)
PartyHasItem("AMUL14")
Global("HelpEuric","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #15243 /* ~With all speed, comrade!~ [ANOMEN30] */
  IF ~~ THEN DO ~SetGlobal("HelpEuric","GLOBAL",1)
TakePartyItem("AMUL14")
AddexperienceParty(1100)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15244 /* ~Here's 5 gold pieces, Garoll. I'm interested in hearing what's been going on around here, if you know of it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~false()~ THEN BEGIN 3 // from:
  SAY #15245 /* ~Lassal~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #3 ~True()
~ THEN BEGIN 4 // from:
  SAY #15246 /* ~Lassal~ */
  IF ~~ THEN EXIT
END
