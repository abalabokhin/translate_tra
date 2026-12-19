// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SWSFOLL6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SWSFOLL6~

IF ~~ THEN BEGIN 0 // from:
  SAY #27297 /* ~Peeeyewww... rrrr...~ */
  IF ~~ THEN REPLY #27299 /* ~No, I wouldn't want that at all. I am only here looking for an item. A staff.~ */ EXTERN ~SWSHAMAN~ 5
  IF ~~ THEN REPLY #27300 /* ~I do not tolerate threats from creatures that live in filth! ~ */ EXTERN ~SWSHAMAN~ 2
  IF ~~ THEN REPLY #27301 /* ~There's no need for threats like that. I am not here to harm you.~ */ EXTERN ~SWSHAMAN~ 4
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27331 /* ~Wha... RRRAAAGHHH!~ */
  IF ~~ THEN EXTERN ~SWSFOLL1~ 1
END
