// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MICK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MICK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17933 /* ~Why should you fear this Lavok? This ancestor of yours is certainly dead.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
