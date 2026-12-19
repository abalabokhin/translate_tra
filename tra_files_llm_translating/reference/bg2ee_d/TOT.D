// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TOT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TOT~

IF ~~ THEN BEGIN 0 // from:
  SAY #1942 /* ~Mommy! Jan's back!~ */
  IF ~~ THEN EXTERN ~TAT~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1943 /* ~I wanna use it right now! Where's the cat?~ */
  IF ~~ THEN EXTERN ~TAT~ 1
END

IF ~RandomNum(3,1)~ THEN BEGIN 2 // from:
  SAY #1944 /* ~Ye're really, really ugly.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 3 // from:
  SAY #22179 /* ~Tat keeps pinching me!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 4 // from:
  SAY #22182 /* ~My uncle Jan could whup you in a fight.~ */
  IF ~~ THEN EXIT
END
