// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : POGHM10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~POGHM10~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~RandomNum(7,1)
~ THEN BEGIN 0 // from:
  SAY #20508 /* ~Mmph... mmph... oh... Khal... oh... Khal— NOO! I...~ [JAHEIR78] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~RandomNum(7,2)
~ THEN BEGIN 1 // from:
  SAY #20509 /* ~Jaheira, you were having another nightmare. It's a wonder you get any sleep at all.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(7,3)
~ THEN BEGIN 2 // from:
  SAY #20510 /* ~Will you cut that out?! It's a wonder the rest of us get any sleep at all!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~RandomNum(7,4)
~ THEN BEGIN 3 // from:
  SAY #20511 /* ~What was the vision this time? I hope it has not worsened.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~RandomNum(7,5)
~ THEN BEGIN 4 // from:
  SAY #20512 /* ~I... I am not so bad. This one was not so cruel as the others. Khalid was in the distance, but he would not come closer, and I could not see the way to him.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~RandomNum(7,7)
~ THEN BEGIN 5 // from:
  SAY #20514 /* ~He walked with us, from a distance. He smiled that I was content. I guess... I guess I was.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~RandomNum(7,6)
~ THEN BEGIN 6 // from:
  SAY #20516 /* ~Well, to see you traveling with a group probably meant a lot to him. It meant you could carry on.~ */
  IF ~~ THEN EXIT
END
