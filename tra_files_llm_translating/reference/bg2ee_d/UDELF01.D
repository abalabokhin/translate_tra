// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDELF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDELF01~

IF ~Global("init1","AR2401",1)~ THEN BEGIN 0 // from:
  SAY #52975 /* ~The dark enemy is there! Attack, that the forests will never again feel the taint of their step! For Suldanessellar!~ */
  IF ~~ THEN EXIT
END

IF ~Global("init1","AR2401",2)~ THEN BEGIN 1 // from:
  SAY #52977 /* ~You there! You are not of our enemy's dark design! Get to the surface and report to Elhan immediately. ~ */
  IF ~~ THEN DO ~SetGlobal("escapeElf","AR2401",1)
EscapeArea()~ EXIT
END
