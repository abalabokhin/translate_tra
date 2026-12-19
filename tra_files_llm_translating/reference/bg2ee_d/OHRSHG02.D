// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHG02.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHG02~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #82558 /* ~Be off with you.~ */
  IF ~~ THEN EXIT
END
