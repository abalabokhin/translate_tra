// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELF4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELF4~

IF ~Global("ElvenAvatar","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #54462 /* ~Eeek! More monsters! More monsters!~ */
  IF ~~ THEN EXTERN ~SUELF5~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54465 /* ~They're dead! *sob* Mother and Father are dead! *sob sob*~ */
  IF ~~ THEN EXTERN ~SUELF5~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54476 /* ~*sob* Waaaaahh... they're dead! They're dead! I knew it!~ */
  IF ~~ THEN EXTERN ~SUELF5~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54480 /* ~Th-they are? *sob* Mother and Father are okay? *sniffle* L-let's go to the gates! I... I w-want Mother!~ */
  IF ~~ THEN DO ~ActionOverride("Suelf5",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #54485 /* ~EEEEEKK!~ */
  IF ~~ THEN EXTERN ~SUELF5~ 6
END

IF ~Global("ElvenAvatar","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #54488 /* ~Eeek! More monsters! More monsters!~ */
  IF ~~ THEN EXTERN ~SUELF5~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #54491 /* ~B-but what about Mother and F-father? They told us to wait inside... and then there were those aw-awful... noises... *sob*~ */
  IF ~~ THEN EXTERN ~SUELF5~ 8
END
