// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RNGWLF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RNGWLF02~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41466 /* ~You will not steal my vengeance!~ */
  IF ~~ THEN EXIT
END
