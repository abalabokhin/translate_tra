// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GYLLIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GYLLIA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19515 /* ~Blood an' glory! Now ye DIE!~ [KORGAN12] */
  IF ~~ THEN REPLY #19516 /* ~~ [KORGAN13] */ GOTO 1
  IF ~~ THEN REPLY #19517 /* ~~ [KORGAN14] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19518 /* ~Get me some healin', ye blasted fool! Do it now!~ [KORGAN15] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19519 /* ~Who exactly is this Kalah?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
