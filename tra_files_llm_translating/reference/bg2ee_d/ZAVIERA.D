// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ZAVIERA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ZAVIERA~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #25136 /* ~*snort* *giggle* Hee hehehehe...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #25137 /* ~Ha ha! *snicker* *giggle* Hoo hoo hahaha!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #25138 /* ~Heh... *snort* Ha ha ha!~ */
  IF ~~ THEN EXIT
END
