// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DMREST.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMREST~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #55832 /* ~Do you wish to rest?~ */
  IF ~~ THEN REPLY #55833 /* ~Yes~ */ DO ~ActionOverride(LastTalkedToBy,Rest())
~ EXIT
  IF ~~ THEN REPLY #55834 /* ~No~ */ EXIT
  IF ~~ THEN REPLY #55885 /* ~Could I be healed instead?~ */ DO ~ApplySpell(LastTalkedToBy,RESTORE_FULL_HEALTH)
~ EXIT
END
