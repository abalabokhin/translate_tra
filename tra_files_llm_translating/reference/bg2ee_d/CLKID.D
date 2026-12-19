// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLKID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLKID~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #27771 /* ~Hullo, Father.~ */
  IF ~~ THEN EXTERN ~CLDAD~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27776 /* ~*sigh* Mommy, I don't like this daddy. I liked the other daddies better.~ */
  IF ~~ THEN EXTERN ~CLMOM~ 4
END

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 2 // from:
  SAY #27784 /* ~*sigh* I don't want another daddy. I just want to go home.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Gender(LastTalkedToBy,MALE)

~ THEN BEGIN 3 // from:
  SAY #27785 /* ~You wouldn't be my daddy, would you?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(3,2)
~ THEN BEGIN 4 // from:
  SAY #27786 /* ~I've had quite a few daddies over the last couple of years. Mommy gets them to pay "their dues," as she calls it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~RandomNum(3,3)
~ THEN BEGIN 5 // from:
  SAY #27787 /* ~If my daddies had better memories, Mommy and I would be very poor.~ */
  IF ~~ THEN EXIT
END
