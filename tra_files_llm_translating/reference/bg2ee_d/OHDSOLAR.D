// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDSOLAR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDSOLAR~

IF ~  Global("OHD_gods_damned_martyrs","OH5500",1)
~ THEN BEGIN 0 // from:
  SAY #92100 /* ~That half-orc! He is the one who corrupted the tree! Destroy him!~ */
  IF ~~ THEN EXTERN ~DORN25J~ 159
END
