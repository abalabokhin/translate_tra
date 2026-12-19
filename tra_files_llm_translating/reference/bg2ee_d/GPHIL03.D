// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GPHIL03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GPHIL03~

IF ~~ THEN BEGIN 0 // from:
  SAY #29557 /* ~Yeah, boss?~ */
  IF ~~ THEN EXTERN ~GPHIL02~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29559 /* ~Right, boss.~ */
  IF ~~ THEN DO ~Attack("gphil01")
~ EXTERN ~GPHIL01~ 3
END
