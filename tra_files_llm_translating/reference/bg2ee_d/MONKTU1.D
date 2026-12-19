// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKTU1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKTU1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17616 /* ~That's not enough compensation for a harsh task, I think. Find somebody else.~ */
  IF ~~ THEN EXIT
END
