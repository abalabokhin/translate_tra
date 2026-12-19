// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RNGSHA04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RNGSHA04~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #42155 /* ~You shall not free the master's consort, mortal!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
