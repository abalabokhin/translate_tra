// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IGOLFLE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IGOLFLE2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52271 /* ~The golem stares straight ahead. It does not appear to see or hear you. You suspect that the golem is inactive. ~ */
  IF ~~ THEN EXIT
END
