// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW25.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW25~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52932 /* ~Do you wish to see the magic I have acquired? I have many a magical device fashioned by drow hand, as well as some taken from lesser races that did not deserve them.~ */
  IF ~~ THEN REPLY #52934 /* ~Yes, I shall see what you have.~ */ DO ~StartStore("uddrow25",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52935 /* ~No, I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #52936 /* ~Lolth guide your step.~ */
  IF ~~ THEN EXIT
END
