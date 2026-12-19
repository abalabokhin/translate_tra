// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BRUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BRUS~

IF ~Global("GaelanMove","GLOBAL",0)
Global("RefusedGaelan","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #38854 /* ~You can press Tab while on the main screen, and your party members' Hit Points will appear above their heads.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
