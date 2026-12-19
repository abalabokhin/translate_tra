// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELRYNG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELRYNG1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 4 3 1 5 even though they appear after this state */
~!InParty("Anomen")~ THEN BEGIN 0 // from:
  SAY #7646 /* ~Ho there! You are not welcome here. Begone!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~InParty("Anomen")
!Dead("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("SaerkPlot","GLOBAL",1)
!GlobalGT("AnomenDecide","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #7647 /* ~Lord Anomen! Welcome home. Your father waits within. He is in the kitchen, deep in drink.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 35
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7661 /* ~Yes, m'lord. Nothing has changed. When your sister... died, things became worse. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 36
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~Global("SaerkPlot","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #8046 /* ~Cor Delryn is not in at present. He is away in Calimshan on business. He would like the estate to be left alone while he's gone.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~InParty("Anomen")
!Dead("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("SaerkPlot","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #30411 /* ~Lord Anomen! Welcome home! I'm afraid that you've arrived at a bad time. You should not enter when your father is like this.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 149
END

IF WEIGHT #0 ~InParty("Anomen")
!Dead("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("AnomenDecide","GLOBAL",4)
~ THEN BEGIN 5 // from:
  SAY #36978 /* ~Hello, m'lord. Your father is angry. Enter at your own peril.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~True()~ THEN BEGIN 6 // from:
  SAY #61435 /* ~Greetings. A pearl to you, <LADYLORD> <GABBER>.~ */
  IF ~~ THEN EXIT
END
