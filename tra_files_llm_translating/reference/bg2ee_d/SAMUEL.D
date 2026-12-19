// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAMUEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAMUEL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5153 /* ~That is none of your business.~ */
  IF ~~ THEN REPLY #6375 /* ~You must excuse me if I do not accept your version of the events. Are you mad?~ */ GOTO 1
  IF ~~ THEN REPLY #6376 /* ~That is the conclusion I've come to, though the priests of Helm will not believe what has happened. They will seek justice, and only your heads will suffice.~ */ GOTO 1
END

IF ~True()
~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #6377 /* ~That is dire news indeed. What do you suggest that we do?~ */
  IF ~~ THEN EXIT
END
