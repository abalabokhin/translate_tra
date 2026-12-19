// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHOGRE02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHOGRE02~

IF ~Global("OgreAlliance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #33348 /* ~You business you speak to Madulf. Madulf lead us away from Sythillis.~ */
  IF ~~ THEN EXIT
END

IF ~Global("OgreAlliance","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #33352 /* ~We protect village from orcs. We trade with village, get good things. We give you thanks, <RACE>.~ */
  IF ~~ THEN EXIT
END
