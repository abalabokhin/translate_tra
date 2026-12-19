// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOP8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOP8~

IF ~~ THEN BEGIN 0 // from:
  SAY #29416 /* ~Right jolly day, eh <SIRMAAM>? Ye be wantin' t' take a gander at me bookies 'n scrolls?~ */
  IF ~~ THEN REPLY #29417 /* ~I would indeed.~ */ EXIT
  IF ~~ THEN REPLY #29418 /* ~Not at this time, thank you.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29419 /* ~As ye will. (Can't read, eh? 'Tis a fine pickle the Amnian school system's got itself into.)~ */
  IF ~~ THEN EXIT
END
