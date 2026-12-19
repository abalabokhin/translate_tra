// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDELDER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDELDER~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #52273 /* ~What?! *YOU* are not my contact amongst your kind! I have been betrayed!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
