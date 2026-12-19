// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUJON2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUJON2~

IF ~~ THEN BEGIN 0 // from:
  SAY #61184 /* ~Irenicus cannot be affected until the parasites are destroyed.~ */
  IF ~~ THEN EXIT
END
