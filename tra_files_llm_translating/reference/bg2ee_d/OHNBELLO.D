// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNBELLO.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNBELLO~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #92084 /* ~How may I help ya? *Achoo!*~ [OH92084] */
  IF ~~ THEN REPLY #90888 /* ~May I see your wares?~ */ DO ~StartStore("ohnconco",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #90889 /* ~Never mind. I must be leaving.~ */ EXIT
END
