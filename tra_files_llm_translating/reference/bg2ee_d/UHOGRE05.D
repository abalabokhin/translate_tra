// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHOGRE05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHOGRE05~

IF ~Global("OgreAlliance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #33368 /* ~*grunt* No want trouble. You speak Madulf, you have business with us, yes? *grunt*~ */
  IF ~~ THEN EXIT
END

IF ~Global("OgreAlliance","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #33369 /* ~*grunt* Good see you. You <RACE> welcome, you help us fellows. *grunt*~ */
  IF ~~ THEN EXIT
END
