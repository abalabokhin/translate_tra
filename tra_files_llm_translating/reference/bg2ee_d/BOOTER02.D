// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOOTER02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOOTER02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #39231 /* ~I can't believe the fools let you through! Ah well... if it takes a torturer to kill you, then so be it!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
