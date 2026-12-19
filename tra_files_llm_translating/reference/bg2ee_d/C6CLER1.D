// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6CLER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6CLER1~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #53493 /* ~I am here from the temple of the dawn to support you in this battle, <CHARNAME>. Let the forces of good and righteousness be victorious this day!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #53534 /* ~Away! Flee! <CHARNAME> has turned on us! We will be overwhelmed!~ */
  IF ~~ THEN EXIT
END
