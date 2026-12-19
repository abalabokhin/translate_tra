// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FABER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FABER~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18759 /* ~P-please don't hurt me! Oh, what am I to do?!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
