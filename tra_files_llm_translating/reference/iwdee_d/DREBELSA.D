// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DREBELSA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREBELSA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7955 /* ~You, Prime Dweller, you have trod the wrong path. All Primes who attempt to close these portals will die by the elements.~ */
  IF ~~ THEN REPLY #11301 /* ~Hey, we're not trying to close your portals.~ */ DO ~Enemy()
~ GOTO 1
  IF ~~ THEN REPLY #11302 /* ~If you try to harm me in any way, I'll knock you back to your home plane so fast you'll wish you were encased in ice.~ */ DO ~Enemy()
~ GOTO 2
  IF ~~ THEN REPLY #11303 /* ~Do your worst. I am not afraid.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11304 /* ~Perhaps not... but I am not in the trusting mood today. I have no pity for you Primes. Now, taste the flames you so carelessly abuse.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #11305 /* ~We shall see about that, boastful one. If your kind were more respectful of us purebloods, perhaps you would live longer.~ */
  IF ~~ THEN EXIT
END
