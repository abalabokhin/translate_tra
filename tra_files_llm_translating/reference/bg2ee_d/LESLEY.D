// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LESLEY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LESLEY~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18622 /* ~Duty calls, I see.~ [KELDOR24] */
  IF ~~ THEN REPLY #18623 /* ~Enslaved Genie~ */ GOTO 1
  IF ~~ THEN REPLY #18624 /* ~Enslaved Genie~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18625 /* ~Yes?~ [KELDOR25] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18626 /* ~Shapechange: Mind Flayer~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
