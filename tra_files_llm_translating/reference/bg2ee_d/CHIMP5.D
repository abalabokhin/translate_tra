// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHIMP5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHIMP5~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11340 /* ~I shall not wait for you to stab me with your righteous daggers, knight! I have no wish to suffer your poisons! (Insolent and dirty, insolent and dirty.)~ */
  IF ~~ THEN DO ~
~ EXIT
END
