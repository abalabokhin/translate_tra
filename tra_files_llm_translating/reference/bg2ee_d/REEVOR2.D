// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REEVOR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REEVOR2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16849 /* ~Is there no evidence of what's behind all this trouble?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #16850 /* ~Is there no evidence of what's behind all this trouble?~ */
  IF ~~ THEN DO ~~ EXIT
END
