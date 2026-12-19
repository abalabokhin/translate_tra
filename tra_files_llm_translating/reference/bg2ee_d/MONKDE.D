// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKDE~

IF ~~ THEN BEGIN 0 // from:
  SAY #3273 /* ~Have you... have you ever heard of my people? The avariel?~ [AERIE89] */
  IF ~~ THEN REPLY #3274 /* ~Ahh, you are his tree amidst the cities and people, and despite your bending and bowing in the wind, you are his stability, as I suspect he is yours.~ */ GOTO 2
  IF ~~ THEN REPLY #3275 /* ~The winged elves? Very little. I thought they were all gone.~ */ GOTO 1
  IF ~~ THEN REPLY #3276 /* ~I really don't have time to discuss that right now, Aerie.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3277 /* ~Most of us were, according to what I remember my mother telling me. Killed by the dragons before the First Flowering. But some of us still survive in isolated places.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #3278 /* ~My own people live high in the mountains to the far south, in a place called Faenya-Dail, separated from contact with others. It is... was... a grand and majestic place.~ */
  IF ~~ THEN REPLY #3279 /* ~My memory is dim, but whenever the thought of it crosses my mind, my eyes still blur with tears.~ */ GOTO 4
  IF ~~ THEN REPLY #3280 /* ~Tell me more about your people, Aerie.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #3281 /* ~Well, we should really get moving on.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.0
  SAY #3282 /* ~Must you always be so melodramatic? It makes me ill.~ */
  IF ~~ THEN EXIT
END
