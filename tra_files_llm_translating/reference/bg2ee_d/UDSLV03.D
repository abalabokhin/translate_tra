// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSLV03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSLV03~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52889 /* ~*Grrrrrowwwwrrr* I... *Grrr* ...work harder! No hurt! *Grrrrwwwwrrr*~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,10)~ EXIT
END
