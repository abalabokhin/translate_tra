// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDGITH02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDGITH02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52265 /* ~I speak through my supreme leader, Simyaz. If you wish my thoughts, you may ask him.~ */
  IF ~~ THEN EXIT
END
