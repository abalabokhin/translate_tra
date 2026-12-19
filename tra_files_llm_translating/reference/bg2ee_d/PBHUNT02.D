// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PBHUNT02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PBHUNT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #36858 /* ~T'rael! Hold! Others have come through the portal!~ */
  IF ~~ THEN DO ~Face(0)
ActionOverride("pbhunt04",Face(0))~ EXTERN ~PBHUNT01~ 2
END
