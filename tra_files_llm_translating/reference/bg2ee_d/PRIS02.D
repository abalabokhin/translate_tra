// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRIS02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRIS02~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #29790 /* ~I am innocent! Innocent, I swear!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #29791 /* ~They... they're going to ship us off to Maztica to be laborers! You can't let that happen to us!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #29792 /* ~I... I've been framed! Yes, framed!~ */
  IF ~~ THEN EXIT
END
