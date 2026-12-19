// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNCEN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNCEN1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #29507 /* ~For crimes against Amn, you are hereby sentenced to death.~ */
  IF ~~ THEN EXIT
END
