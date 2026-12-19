// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNHUEGR.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNHUEGR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #92710 /* ~Hello! The name's Hue Greenleaf. I've got armor made by the finest smiths from Waterdeep to Kara-Tur! I've scoured all Faerûn for the very best, so buy with confidence! ~ */
  IF ~~ THEN REPLY #96011 /* ~Sounds good. Let me see what you've got.~ */ DO ~StartStore("ohnhuegr",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #96012 /* ~Perhaps I will, another time.~ */ EXIT
END
