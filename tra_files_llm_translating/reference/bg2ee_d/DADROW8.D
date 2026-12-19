// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW8~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57360 /* ~The business of my House does not concern you. Go.~ */
  IF ~~ THEN EXIT
END
