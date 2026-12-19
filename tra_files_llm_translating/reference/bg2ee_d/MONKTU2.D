// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKTU2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKTU2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17618 /* ~I suppose you're right. What kind of reward might I expect from a task of this kind, then?~ */
  IF ~~ THEN EXIT
END
