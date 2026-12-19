// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHOGRE04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHOGRE04~

IF ~Global("OgreAlliance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #33364 /* ~Grrrr... we no harm... grrrrrrr... no want trouble... grrrrr... you speak Madulf... grrrrr grrrrrowl!~ */
  IF ~~ THEN EXIT
END

IF ~Global("OgreAlliance","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #33366 /* ~Grrrr grrrrr... you help us... grrrowl! Welcome here... grrrrr...~ */
  IF ~~ THEN EXIT
END
