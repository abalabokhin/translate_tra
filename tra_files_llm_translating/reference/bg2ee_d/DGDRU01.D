// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DGDRU01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGDRU01~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #49597 /* ~Foul unnatural creatures! Faldorn and her Shadow Druids protect this forest now!~ */
  IF ~~ THEN EXIT
END

IF ~False()
~ THEN BEGIN 1 // from:
  SAY #49598 /* ~For the grove! All intruders shall die!~ */
  IF ~~ THEN DO ~SetGlobal("SpawnDGTrolls","AR1900",2)
~ EXIT
END
