// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSLAYER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSLAYER~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59669 /* ~*I... am the strength. Even in deathhh... you will die... All of you will DIEEE!*~ [DRSLAY01] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
