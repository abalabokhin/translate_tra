// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VIVIEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VIVIEN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19134 /* ~I can look it up. It'll cost you 100 gp, though.~ */
  IF ~~ THEN REPLY #19139 /* ~Very well, then. Here it is.~ */ GOTO 1
  IF ~~ THEN REPLY #19143 /* ~Tell me about this Lavok, then, instead.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19146 /* ~Never mind, I'll be going.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19149 /* ~I see. You mentioned something about the family having land outside the city... can you tell me where that is?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
