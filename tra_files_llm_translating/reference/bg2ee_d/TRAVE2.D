// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRAVE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRAVE2~

IF ~NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8206 /* ~This is all very interesting, but I hardly think that I have time to hear it. Perhaps on another day.~ */
  IF ~~ THEN EXIT
END

IF ~NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8207 /* ~You asked. I pity your father, Gorion, that he would have to put up with such foul moods. I shall leave you to fester.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8208 /* ~A knight, however, has something of the stature that a paladin enjoys. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9040 /* ~Oh, stow it! I have come for Cernd's child, and you will hand it over!~ */
  IF ~~ THEN EXIT
END
