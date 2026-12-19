// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WHITKD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WHITKD~

IF ~~ THEN BEGIN 0 // from:
  SAY #9280 /* ~Perhaps you should talk with her.~ */
  IF ~~ THEN EXTERN ~OGRED~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9281 /* ~I say kill the bastard. Who is he, anyway?~ */
  IF ~~ THEN EXTERN ~VOICE~ 15
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9282 /* ~Kalah~ */
  IF ~~ THEN EXTERN ~VOICE~ 17
END
