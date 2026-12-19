// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IGOLFLE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IGOLFLE3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19447 /* ~The sanctity of the mistress's room has been violated. The intruders will die!~ [ZOMBI03] */
  IF ~~ THEN DO ~SetGlobal("Behavior","LOCALS",11)
Enemy()~ EXIT
END
