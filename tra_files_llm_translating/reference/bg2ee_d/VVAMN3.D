// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVAMN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVAMN3~

IF ~~ THEN BEGIN 0 // from:
  SAY #43111 /* ~Are you sure that's some of them? Don't look like them.~ */
  IF ~~ THEN EXTERN ~VVAMN2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43113 /* ~Sir! He was just making sure they were not a threat.~ */
  IF ~~ THEN EXTERN ~VVAMN1~ 1
END
