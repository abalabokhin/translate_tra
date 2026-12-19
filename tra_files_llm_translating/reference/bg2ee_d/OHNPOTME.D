// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNPOTME.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNPOTME~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #91672 /* ~You're all right by Dukeem, I see. Very well. I have a wide selection of potions on offer.~ */
  IF ~~ THEN REPLY #91673 /* ~A wide selection? I'll be the judge of that. Let me see.~ */ DO ~StartStore("OHNPOTME",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91674 /* ~Potions? Not interested. ~ */ EXIT
END
