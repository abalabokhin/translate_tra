// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAWNMAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAWNMAS~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #32300 /* ~Blessed be the dawn! Do you require the services of Lathander?~ */
  IF ~~ THEN REPLY #32301 /* ~I would like to see what you have to offer.~ */ DO ~StartStore("Temlath",LastTalkedToBy())
~ EXIT
  IF ~~ THEN REPLY #32302 /* ~I do not.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #32303 /* ~Embrace the sunlight, my friend.~ */
  IF ~~ THEN EXIT
END
