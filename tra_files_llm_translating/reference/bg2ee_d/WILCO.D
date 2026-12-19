// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILCO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILCO~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17943 /* ~There is more to this story than I was told. Perhaps you should tell me everything.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
