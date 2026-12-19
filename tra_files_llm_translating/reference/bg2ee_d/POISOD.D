// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : POISOD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~POISOD~

IF ~~ THEN BEGIN 0 // from:
  SAY #9283 /* ~Kalah~ */
  IF ~~ THEN EXTERN ~VOICE~ 21
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9284 /* ~Hendak~ */
  IF ~~ THEN REPLY #9286 /* ~Beastmaster~ */ EXTERN ~VOICE~ 22
  IF ~~ THEN REPLY #9287 /* ~Beastmaster~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #9285 /* ~Hendak~ */
  IF ~~ THEN EXTERN ~VOICE~ 23
END
