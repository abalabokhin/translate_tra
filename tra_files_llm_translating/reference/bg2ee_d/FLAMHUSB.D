// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMHUSB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMHUSB~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #15756 /* ~I think I'll be on my way now.~ */
  IF ~~ THEN DO ~enemy()
~ EXIT
END
