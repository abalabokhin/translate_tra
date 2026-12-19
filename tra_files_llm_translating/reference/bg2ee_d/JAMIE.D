// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAMIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAMIE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18713 /* ~It took all my power to keep him from prying the knowledge of the sphere from what remained of my soul... and it has been so long I can barely remember when it all began.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
