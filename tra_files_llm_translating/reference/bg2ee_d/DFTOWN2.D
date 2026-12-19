// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DFTOWN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFTOWN2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #22372 /* ~My husband has mentioned the thief master Mae'Var many times... he be a cruel and wicked lout, he is.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #22373 /* ~Have ye seen me little boy here? I ha' been looking for him everywhere! Oh, go on, you don't know nothin'.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #22374 /* ~I have th' feeling it's going to rain again, by Helm. Tsk! Time to put out the pots and pans once more, methinks.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #22375 /* ~Careful, now... there's some mighty queer people roamin' the docks, there is. You must always be on yer guard.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)
Global("dftown2jan","AR0500",0)~ THEN BEGIN 4 // from:
  SAY #22376 /* ~Aye now... weren't ye just selling turnips but a few weeks past, gnome? I'm sure I've seen ye.~ */
  IF ~~ THEN DO ~SetGlobal("dftown2jan","AR0500",1)~ EXTERN ~JANJ~ 54
END

IF WEIGHT #1 ~See("Edwin")
InParty("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
RandomNum(2,1)
Global("dftown2edwin","AR0500",0)
~ THEN BEGIN 5 // from:
  SAY #22378 /* ~You should see th' wizard that Mae'Var has workin' for 'im now. A more obnoxious and ugly man I don't think I've ever seen!~ */
  IF ~~ THEN DO ~SetGlobal("dftown2edwin","AR0500",1)~ EXTERN ~EDWINJ~ 23
END
