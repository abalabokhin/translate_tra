// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WMART2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WMART2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #61544 /* ~Greetings, adventurer. I am Deidre. I am a member of the Aurora's magic emporium and have access to her considerable collection of magical treasures.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #61545 /* ~Would you be interested in taking a look at my wares?~ */
  IF ~~ THEN REPLY #61546 /* ~Yes.~ */ DO ~StartStore("wmart2",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #61547 /* ~Not at the moment.~ */ EXIT
END
