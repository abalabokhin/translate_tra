// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LIN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #52999 /* ~This man has been tortured severely and is presently unconscious.~ */
  IF ~~ THEN EXIT
END
