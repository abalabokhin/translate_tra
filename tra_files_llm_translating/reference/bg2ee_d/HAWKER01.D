// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAWKER01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAWKER01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #60857 /* ~Come! Enter the Adventurer Mart! Behind me, you will find all the equipment any adventurer needs.~ */
  IF ~~ THEN REPLY #60858 /* ~I don't want to talk to you.~ */ GOTO 2
  IF ~~ THEN REPLY #60859 /* ~What do they sell?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #60860 /* ~Weapons both magical and plain! Stolen armor from the lairs of dragons! Scrolls of sorcery! Anything you need, we have!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #60861 /* ~A good day to you then, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
