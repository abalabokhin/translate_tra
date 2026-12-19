// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STARCHER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STARCHER~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #30164 /* ~Can't talk, <MANWOMAN>. I'm on duty.~ */
  IF ~~ THEN EXIT
END
