// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CAUTER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CAUTER~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19261 /* ~No, I'm nothing of the sort!~ */
  IF ~~ THEN REPLY #19262 /* ~Stand aside and you'll not be hurt.~ */ GOTO 1
  IF ~~ THEN REPLY #19263 /* ~Liar! We'll not allow our employer to be hounded in this manner!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19264 /* ~Well, move on, then! Get out of here!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19265 /* ~Well, you have one! We'll not allow our friend to be hounded in this manner!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #19266 /* ~Attack! Attack, quickly!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
