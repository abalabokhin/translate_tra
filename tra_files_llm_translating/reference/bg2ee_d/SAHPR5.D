// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHPR5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHPR5~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #62050 /* ~The Shark-Father watches. Do you require the services of this temple?~ */
  IF ~~ THEN REPLY #62051 /* ~Yes. May I see your services?~ */ DO ~StartStore("sahpr1",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #62052 /* ~I need nothing from you.~ */ EXIT
END
