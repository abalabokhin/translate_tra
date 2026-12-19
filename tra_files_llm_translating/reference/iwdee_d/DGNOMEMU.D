// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGNOMEMU.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGNOMEMU~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7929 /* ~This deep gnome has had his tongue cut out. He looks at you sadly for a moment before returning to work.~ */
  IF ~~ THEN EXIT
END
