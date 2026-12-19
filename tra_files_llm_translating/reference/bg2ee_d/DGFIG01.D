// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DGFIG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGFIG01~

IF ~!See([ENEMY])
~ THEN BEGIN 0 // from:
  SAY #49600 /* ~For the grove! All intruders shall die!~ */
  IF ~~ THEN DO ~SetGlobal("SpawnDGTrolls","AR1900",2)
~ EXIT
END
