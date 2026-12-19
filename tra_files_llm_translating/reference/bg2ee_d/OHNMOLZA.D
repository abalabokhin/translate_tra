// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMOLZA.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMOLZA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #14895 /* ~Yes? Is there something I can help you with, my <LADYLORD>?~ */
  IF ~~ THEN REPLY #93698 /* ~Can you provide healing services?~ */ DO ~StartStore("OHNPRIE1",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #93699 /* ~I would like a room to rest for the night.~ */ DO ~RestParty()
AdvanceTime(2400)
StartMovie("restinn")
~ EXIT
  IF ~~ THEN REPLY #21384 /* ~No, I don't think so.~ */ EXIT
END
