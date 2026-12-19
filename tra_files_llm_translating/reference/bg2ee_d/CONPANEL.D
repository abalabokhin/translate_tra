// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CONPANEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CONPANEL~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #39588 /* ~You have initiated planar travel. The inner door will now open. You may not leave the sphere until the master allows it.~ */
  IF ~~ THEN DO ~DestroySelf()~ EXIT
END
