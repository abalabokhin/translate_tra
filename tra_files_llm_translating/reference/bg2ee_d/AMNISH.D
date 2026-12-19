// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNISH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNISH~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10142 /* ~It's good to see even your kind of evil has a limit.~ */
  IF ~~ THEN EXIT
END
