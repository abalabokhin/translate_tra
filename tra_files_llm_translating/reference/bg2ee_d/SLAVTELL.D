// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLAVTELL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLAVTELL~

IF ~Global("FREESLAV","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10452 /* ~Without your power, that must have been a difficult journey.~ */
  IF ~~ THEN EXIT
END

IF ~Global("FREESLAV","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #10453 /* ~It sounds like you got what you deserved.~ */
  IF ~~ THEN EXIT
END
