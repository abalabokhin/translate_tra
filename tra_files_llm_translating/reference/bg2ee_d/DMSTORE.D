// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DMSTORE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMSTORE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #55832 /* ~Do you wish to rest?~ */
  IF ~~ THEN REPLY #55833 /* ~Yes~ */ EXIT
  IF ~~ THEN REPLY #55834 /* ~No~ */ EXIT
END
