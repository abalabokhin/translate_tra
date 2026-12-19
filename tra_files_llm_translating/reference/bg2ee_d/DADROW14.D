// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW14.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW14~

IF ~~ THEN BEGIN 0 // from:
  SAY #56811 /* ~I would say no more to her. You will only harm yourself.~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #56812 /* ~Do not disturb the liaison. She has much to contemplate.~ */
  IF ~~ THEN EXIT
END
