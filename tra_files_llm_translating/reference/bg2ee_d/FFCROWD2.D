// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCROWD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCROWD2~

IF ~~ THEN BEGIN 0 // from:
  SAY #29908 /* ~Ugh! Where's the actor that was here last time? Ughf!~ [FFCR0201] */
  IF ~~ THEN EXTERN ~FFCROWD3~ 0
END
