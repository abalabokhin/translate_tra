// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6BGUARD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6BGUARD~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #55649 /* ~Thy audacity is impressive, <CHARNAME>. It does thee little good, for my mistress has ordained a baptism of blood and pain for thee.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
