// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE3~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #56889 /* ~It... it's one of the dark people! *sob* Pl-please don't hurt me!~ */
  IF ~~ THEN EXIT
END
