// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELMINS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELMINS~

IF ~~ THEN BEGIN 0 // from:
  SAY #315 /* ~Wild color changes~ */
  IF ~~ THEN REPLY #326 /* ~Contingency—Mislead~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #327 /* ~arena~ */ DO ~~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #316 /* ~Squirrels... Everywhere squirrels!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #317 /* ~I'm so itchy!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #319 /* ~Area effect~ */
  IF ~~ THEN EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #12741 /* ~And who is this woman I might wish you to be?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #12742 /* ~No, you are not my creature to play with. I apologize for anything I may have done.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 6 // from:
  SAY #12743 /* ~And who might you be, then?~ */
  IF ~~ THEN DO ~~ EXIT
END
