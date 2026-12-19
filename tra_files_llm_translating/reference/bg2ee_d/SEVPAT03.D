// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SEVPAT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SEVPAT03~

IF ~~ THEN BEGIN 0 // from:
  SAY #47432 /* ~A good jest, says Smelly! A good jest, he says!~ */
  IF ~~ THEN EXTERN ~SEVPAT04~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47434 /* ~Papa! Papa! Smelly is threatening me again, he is! Threatening!~ */
  IF ~~ THEN EXTERN ~SEVPAT02~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47453 /* ~oooOOOps! Smelly's getting mad, Papa! Smelly's getting mad!~ */
  IF ~~ THEN EXTERN ~SEVPAT04~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47460 /* ~Papa! Papa! Smelly be threatening me again! Threatening!~ */
  IF ~~ THEN EXTERN ~SEVPAT02~ 1
END

IF ~Global("tookBarisinsult","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #47474 /* ~Heeheehee! I stole somethings from Smelly, I did!~ */
  IF ~~ THEN EXTERN ~SEVPAT04~ 8
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47476 /* ~Pooky stole Smelly's brains while he sleeping! Heeheehee! Smelly won't miss 'em!~ */
  IF ~~ THEN EXTERN ~SEVPAT04~ 7
END
