// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPSOLD08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPSOLD08~

IF ~Dead("kptrol03")~ THEN BEGIN 0 // from:
  SAY #49224 /* ~I've done what I can. The rest is up to you, <CHARNAME>.~ */
  IF ~~ THEN DO ~EscapeArea()
ActionOverride("Kpsold09",EscapeArea())~ EXIT
END
