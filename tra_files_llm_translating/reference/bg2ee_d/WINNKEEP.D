// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WINNKEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WINNKEEP~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #28755 /* ~Good tidings to you, young wayfarer. Welcome to the Mithrest Inn. How might I be of assistance?~ */
  IF ~~ THEN REPLY #28763 /* ~I wish to peruse your selection of services, if I may.~ */ GOTO 1
  IF ~~ THEN REPLY #28767 /* ~I wish nothing at this time.~ */ GOTO 2
  IF ~~ THEN REPLY #28768 /* ~Is there aught of interest that you might tell me? Interesting goings-on?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #28771 /* ~Certainly, <SIRMAAM>.~ */
  IF ~~ THEN DO ~StartStore("winnkeep",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #28774 /* ~Enjoy your time at the Mithrest.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #28776 /* ~Nothing of interest, <PRO_SIRMAAM>. This is a quiet place, and our customers prefer it that way.~ */
  IF ~~ THEN REPLY #28779 /* ~May I see a list of services?~ */ GOTO 1
  IF ~~ THEN REPLY #28782 /* ~Thank you. There is nothing else that I need.~ */ GOTO 2
END
