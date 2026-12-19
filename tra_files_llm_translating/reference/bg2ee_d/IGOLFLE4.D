// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IGOLFLE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IGOLFLE4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19450 /* ~The chambers of the master's wife have been entered. All must be destroyed.~ [ZOMBI03] */
  IF ~~ THEN DO ~SetGlobal("Behavior","LOCALS",11)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58485 /* ~~ */
END
