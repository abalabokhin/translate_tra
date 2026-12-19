// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HGFLEE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HGFLEE~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #51444 /* ~Please no kill me, <RACE>! I just work in pits! No hate you! No hurt you!~ */
  IF ~~ THEN REPLY #51445 /* ~You attacked me, and for that you shall die!~ */ GOTO 1
  IF ~~ THEN REPLY #51448 /* ~You are truly pitiful. Run away and don't return.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #51446 /* ~This bad! Bad! I fight if you make me!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #51450 /* ~Yes! Yes! Very pity! Very! I go and not return!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
