// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LANDLORD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LANDLORD~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #14701 /* ~I can't believe this! My building is underneath that thing... or inside it... or somewhere...~ */
  IF ~~ THEN REPLY #14704 /* ~Your building?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #14705 /* ~I own a tenement. Came back from the Coronet a few weeks back and WHAM, there it was! Replaced my building, it did.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #14707 /* ~Hey, now... I wonder if that means that I own it? It IS my land, after all.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #14708 /* ~Yeah... hey... HEY ALL YOU FOLKS! THIS HERE IS MY BIG SPHERE! GOT THAT? IT'S MINE!~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 4 // from:
  SAY #14712 /* ~MY SPHERE! MY SPHERE! IT'S ON MY LAND, SO IT'S MINE!~ */
  IF ~~ THEN EXIT
END
