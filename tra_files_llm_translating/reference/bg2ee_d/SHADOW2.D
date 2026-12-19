// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHADOW2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHADOW2~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #16966 /* ~Please free us! Hendak can tell you how!~ */
  IF ~~ THEN DO ~MoveToPoint([593.1777])~ EXIT
END
