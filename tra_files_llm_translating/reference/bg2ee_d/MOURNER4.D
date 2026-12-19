// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOURNER4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOURNER4~

IF ~~ THEN BEGIN 0 // from:
  SAY #26534 /* ~He was a most excellent butler.~ */
  IF ~~ THEN EXTERN ~MOURNER3~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26537 /* ~Jeeves, dear.~ */
  IF ~~ THEN EXTERN ~MOURNER3~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26541 /* ~Don't get excited, dear! Your heart shouldn't have to put up with such poor service. Try not to think about it.~ */
  IF ~~ THEN EXTERN ~MOURNER3~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26548 /* ~We should get back, dear. The new Jeeves is waiting with lunch.~ */
  IF ~~ THEN DO ~SetGlobalTimer("CDMourner3Timer","ar0800",ONE_HOUR)
~ EXTERN ~MOURNER3~ 4
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #26550 /* ~Excuse me, friend. Jeeves has passed away, and Arthur here is getting quite misty.~ */
  IF ~~ THEN EXIT
END
