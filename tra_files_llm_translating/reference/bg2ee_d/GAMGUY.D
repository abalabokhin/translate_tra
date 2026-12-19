// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMGUY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMGUY~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #42988 /* ~Sorry, the gamblin' tables aren't running today. If you want anything to drink, then just head downstairs and talk to the bartender.~ */
  IF ~~ THEN EXIT
END
