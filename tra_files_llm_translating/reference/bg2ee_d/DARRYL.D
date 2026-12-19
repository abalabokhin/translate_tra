// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DARRYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DARRYL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10261 /* ~I am ready to continue my tale... if you are willing to hear it.~ [VICONI83] */
  IF ~~ THEN EXIT
END
