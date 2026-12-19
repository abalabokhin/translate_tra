// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAILAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAILAL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19639 /* ~We're mighty grateful for everything you've done, my <LADYLORD>.~ */
  IF ~~ THEN REPLY #19640 /* ~Yes, now our trip won't have been a waste at all!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19641 /* ~I think what you've done is SO heroic!~ */
  IF ~~ THEN EXIT
END
