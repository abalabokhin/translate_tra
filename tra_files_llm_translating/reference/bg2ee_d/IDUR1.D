// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IDUR1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IDUR1~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #16751 /* ~The master is gone, and the prisoners have escaped. Gray ones, attack!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
