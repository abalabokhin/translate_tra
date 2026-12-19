// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MEKIMP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MEKIMP01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #34280 /* ~Mirror is mine, manling! Mine!~ */
  IF ~~ THEN DO ~ActionOverride("mekear01",Enemy())
Enemy()~ EXIT
END
