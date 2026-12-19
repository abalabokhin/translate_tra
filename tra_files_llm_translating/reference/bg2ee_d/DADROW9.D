// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW9~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57359 /* ~Go away. You will cause no end of trouble if you incite the anger of my overseer.~ */
  IF ~~ THEN EXIT
END
