// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUMFIG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUMFIG01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #61126 /* ~Wha—?! Where am I? What has happened?~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
