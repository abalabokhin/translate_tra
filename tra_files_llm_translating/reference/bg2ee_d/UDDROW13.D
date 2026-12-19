// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW13.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW13~

IF ~~ THEN BEGIN 0 // from:
  SAY #52795 /* ~No! We are loyal to the Spider Queen! We are her faithful servants!~ */
  IF ~~ THEN EXTERN ~UDDROW15~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52798 /* ~Yes! Loyal, we were! House DeVir! House DeVir!~ */
  IF ~~ THEN EXTERN ~UDDROW14~ 2
END

IF ~True()~ THEN BEGIN 2 // from:
  SAY #52824 /* ~I... I cannot await the punishment. Mother Lolth, I beg of you to forgive...~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXTERN ~UDDROW12~ 3
END
