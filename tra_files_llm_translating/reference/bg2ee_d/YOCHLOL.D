// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YOCHLOL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YOCHLOL~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #28251 /* ~There is the strayed one! Gather her, rothé... and kill the others!~ */
  IF ~~ THEN DO ~Enemy()
Shout(89)~ EXIT
END
