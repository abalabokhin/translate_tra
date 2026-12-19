// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNIMIM.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNIMIM~

IF ~  True()
~ THEN BEGIN 0 // from: 0.1
  SAY #92716 /* ~...~ */
  IF ~~ THEN REPLY #92157 /* ~Let me see your selection of magical trinkets.~ */ DO ~StartStore("ohnimim",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #92718 /* ~Shouldn't you be able to communicate telepathically?~ */ GOTO 0
  IF ~~ THEN REPLY #96016 /* ~I've no time for this.~ */ EXIT
END
