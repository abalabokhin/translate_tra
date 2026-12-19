// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBPOL.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBPOL~

IF ~~ THEN BEGIN 0 // from:
  SAY #90448 /* ~"Another"? You blame me for your failures, Thassk?~ */
  IF ~~ THEN EXTERN ~OHBTHASS~ 2
END
