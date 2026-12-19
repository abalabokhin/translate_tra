// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KARAN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KARAN1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #9714 /* ~Oh, you will fight, and you will run. I cannot be harmed outside a ritual of ascension, and only another druid can enter such a contest. Trademeet will fall!~ */
  IF ~~ THEN REPLY #9715 /* ~Return if you wish to try again. I welcome your ramblings with great amusement.~ */ GOTO 1
  IF ~~ THEN REPLY #9716 /* ~A day has passed, and still we have not confronted Sir William about his crimes. <CHARNAME>, we must make haste to the Mithrest in the Promenade District. I cannot live like this for long.~ [KELDOR93] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9717 /* ~I have been thinking, and I think that I may have been exceedingly harsh in my treatment of you once again.~ [VICONI74] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9718 /* ~You treat everyone else like dirt. Why should I be any different?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~NumInPartyGT(1)
~ THEN BEGIN 3 // from:
  SAY #20643 /* ~Spider~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
