// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICTOWN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICTOWN3~

IF ~~ THEN BEGIN 0 // from:
  SAY #29412 /* ~Aye! Burn her now!~ [VICTO301] */
  IF ~~ THEN EXTERN ~VICTOWN2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29433 /* ~Huzzah! Huzzah!~ [VICTO302] */
  IF ~~ THEN EXTERN ~VICTOWN1~ 2
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #29460 /* ~This is only right and fair... all the drow elves are evil to the core, and this one is surely no exception! This will show them that we can't be pushed around!~ */
  IF ~~ THEN EXIT
END
