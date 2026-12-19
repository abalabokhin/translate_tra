// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRRAK01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRRAK01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49368 /* ~Go, my minions! Fulfill thy destiny and destroy the intruders! Even the master shall be impressed with these transmutations! Go!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2267.902])
Enemy()~ EXIT
END
