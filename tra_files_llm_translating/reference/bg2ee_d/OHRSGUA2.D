// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSGUA2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSGUA2~

IF ~~ THEN BEGIN 0 // from:
  SAY #82714 /* ~For Shar!~ */
  IF ~~ THEN EXTERN ~OHRSGUA1~ 1
  IF ~  Dead("OHRSGUA1")
~ THEN EXIT
END
