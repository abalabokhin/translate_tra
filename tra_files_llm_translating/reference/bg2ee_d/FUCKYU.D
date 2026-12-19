// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FUCKYU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FUCKYU~

IF ~~ THEN BEGIN 0 // from:
  SAY #1475 /* ~But this is murder! I am defenseless before you!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1476 /* ~Charmed~ */
  IF ~~ THEN EXIT
END
