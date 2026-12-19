// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL2~

IF ~~ THEN BEGIN 0 // from:
  SAY #9912 /* ~Yrrrssss!~ */
  IF ~~ THEN REPLY #27280 /* ~My apologies, great... uh... Crragtail. I did not know this was your realm.~ */ EXTERN ~SWSHAMAN~ 3
  IF ~~ THEN REPLY #27281 /* ~Oh, this is just too ridiculous. You are lord of the sewer?~ */ EXTERN ~SWSHAMAN~ 1
  IF ~~ THEN REPLY #27282 /* ~Talking or not, you are a plague beneath the city, and I am here to cure.~ */ EXTERN ~SWSHAMAN~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27313 /* ~Grrryipyap!~ */
  IF ~~ THEN REPLY #27314 /* ~So you have it then! I will take it from you and get out of this pathetic place!~ */ EXTERN ~SWSHAMAN~ 2
  IF ~~ THEN REPLY #27315 /* ~Perhaps we can come to some sort of agreement? I will pay, oh, 100 gold.~ */ EXTERN ~SWSHAMAN~ 6
  IF ~~ THEN REPLY #27316 /* ~Now, now, I will compensate you. Is 500 gold enough to satisfy?~ */ EXTERN ~SWSHAMAN~ 6
  IF ~PartyGoldGT(1999)
~ THEN REPLY #27318 /* ~I do not wish to diminish the glory of your rule, but how does 2,000 gold sound?~ */ EXTERN ~SWSHAMAN~ 9
  IF ~~ THEN REPLY #27319 /* ~I will not leave without it. Please, I need it desperately.~ */ EXTERN ~SWSHAMAN~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #27329 /* ~Huh?~ */
  IF ~~ THEN EXTERN ~SWSHAMAN~ 12
END
