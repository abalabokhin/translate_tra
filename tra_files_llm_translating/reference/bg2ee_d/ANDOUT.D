// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANDOUT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANDOUT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17944 /* ~I care not. The Cowled Wizards have hired me, and I will do as I am bid.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
