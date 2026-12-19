// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORPIMG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORPIMG1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #33598 /* ~Don't be touchin' Mr. Pimlico's stuff! I'm watchin' ye...~ */
  IF ~~ THEN EXIT
END
