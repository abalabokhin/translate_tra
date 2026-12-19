// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSDWM.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSDWM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #92702 /* ~Aye, slave. Ye need weapons, do ye? I've the best selection in the pits right here.~ */
  IF ~~ THEN REPLY #92211 /* ~Let's see what you've got.~ */ DO ~StartStore("ohnsdwm",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91944 /* ~Eh, perhaps another time.~ */ EXIT
END
