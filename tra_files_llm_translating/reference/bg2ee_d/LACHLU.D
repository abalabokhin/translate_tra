// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LACHLU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LACHLU~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15479 /* ~Very well, then. We have forever to wait, and I am eternal. Take as much time as you feel you need, mortal.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #15481 /* ~I'd prefer to know who this Kalah is before I play any of your games.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #15482 /* ~Very well, I am ready.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #15483 /* ~Yes, actually, I just saw them down the street.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
