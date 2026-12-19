// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LUCY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LUCY~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #58410 /* ~Somewhat haughtily, Lucy turns away as you approach. The wyvern ignores you.~ */
  IF ~~ THEN EXIT
END
