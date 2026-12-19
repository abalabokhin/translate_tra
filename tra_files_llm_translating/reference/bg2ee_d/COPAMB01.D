// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : COPAMB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~COPAMB01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #49848 /* ~You slaving bastard! My family's blood still stains your hands!~ */
  IF ~~ THEN EXIT
END
