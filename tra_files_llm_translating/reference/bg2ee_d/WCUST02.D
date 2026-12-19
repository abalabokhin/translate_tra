// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WCUST02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WCUST02~

IF ~~ THEN BEGIN 0 // from:
  SAY #28804 /* ~Really? You're so brave!~ */
  IF ~~ THEN EXTERN ~WCUST01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28810 /* ~Yes, the peasantry should not be allowed to walk about so freely. The stench alone makes me faint.~ */
  IF ~~ THEN EXTERN ~WCUST01~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28814 /* ~You must be a man of influence, m'lord.~ */
  IF ~~ THEN EXTERN ~WCUST01~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28822 /* ~My parents would be delighted to come over! Thank you, count.~ */
  IF ~~ THEN EXTERN ~WCUST01~ 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28824 /* ~If you would like, m'lord.~ */
  IF ~~ THEN EXTERN ~WCUST01~ 7
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #28826 /* ~How dare you approach a debutante, beggar! My father should have you flogged!~ */
  IF ~~ THEN EXIT
END
