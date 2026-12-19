// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRPLE04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRPLE04~

IF ~Global("geniesgone","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #47364 /* ~Now that those genies are gone, I hear Mistress Jeanne is going to reopen the tent! Woo hoo, I'm first in line!~ */
  IF ~~ THEN EXIT
END
