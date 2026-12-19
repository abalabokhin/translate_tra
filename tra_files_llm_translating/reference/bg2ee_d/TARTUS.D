// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TARTUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TARTUS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18889 /* ~These little beasties keep coming in through the portals. Perhaps if the portals are destroyed, one could defeat the beasts that have already come through.~ */
  IF ~~ THEN REPLY #18893 /* ~Potion of Extra Healing~ */ GOTO 1
  IF ~~ THEN REPLY #19050 /* ~Yes, yes, I know... Valygar is his name. What is this about land outside the city?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19051 /* ~Lavok, yes. Powerful sorcerer or some such from about five centuries ago. Has something to do with that big silver sphere that appeared in the slums, if you haven't seen it.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19052 /* ~Hmm. According to the files here, the Corthala family has a wee bit of land in the Umar Hills area. Dreadful area. Likely isn't worth much, all forested up as it is.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
