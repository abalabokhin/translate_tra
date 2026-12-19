// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FCOOK3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FCOOK3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7638 /* ~Very well. We will go now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7639 /* ~Do not think to dictate my path, Anomen.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7640 /* ~Ha! Your true spirit is revealed this day, and it carries the taint of a godless wanderer. Begone from my sight, for I am done with this party.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8992 /* ~We can beat this lout, Cernd. Let us stop this chatter and simply kill the bastard!~ */
  IF ~~ THEN EXIT
END
