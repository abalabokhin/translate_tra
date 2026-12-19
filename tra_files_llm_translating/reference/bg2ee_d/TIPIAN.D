// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TIPIAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TIPIAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18735 /* ~Mithral Medallion~ */
  IF ~~ THEN REPLY #18736 /* ~You? Are you not the evil necromancer Lavok?~ */ GOTO 1
  IF ~~ THEN REPLY #18737 /* ~Ah, it is the sky after all. I had forgotten how it looked after so long. I thank you... I... I wish...~ [LAVOK17] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18739 /* ~...I sense within you a power and ability similar to my own, yes? You are a wizard. Yes, I am correct.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18741 /* ~I shall do my utmost.~ [KELDOR33] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~False()~ THEN BEGIN 3 // from:
  SAY #18745 /* ~Er... why, yes, I am. He said I could look around if I wished.~ */
  IF ~~ THEN EXIT
END
