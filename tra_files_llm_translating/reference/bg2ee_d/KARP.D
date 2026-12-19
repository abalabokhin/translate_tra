// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KARP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KARP~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19479 /* ~~ */
  IF ~~ THEN REPLY #19480 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #19481 /* ~The spell is lost.~ [KELDOR42] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19482 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19483 /* ~Book of King Strohm III~ */
  IF ~~ THEN EXIT
END
