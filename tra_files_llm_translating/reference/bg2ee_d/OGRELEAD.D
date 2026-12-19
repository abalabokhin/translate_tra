// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OGRELEAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OGRELEAD~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11828 /* ~I have no desire to speak with you further.~ */
  IF ~~ THEN EXIT
END
