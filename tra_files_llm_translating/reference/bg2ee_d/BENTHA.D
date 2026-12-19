// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BENTHA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BENTHA~

IF ~Dead("ZORDRAL")
~ THEN BEGIN 0 // from:
  SAY #18757 /* ~Oh, my! More people looking for Master Corthala, is it? You are not one of those awful wizards, are you?~ */
  IF ~~ THEN REPLY #18760 /* ~Jaheira is what I am called, as you should well know. We have traveled together for some time, and the places we have gone number too many to name.~ */ GOTO 1
  IF ~~ THEN REPLY #18761 /* ~Well done, my friend! Truly, I doubted that you would survive to meet me. Welcome to my domain. I regret that my hospitality will result in your deaths. At them, my shadows! If they be fools, my other beasts shall strike them down. If not, the task shall fall to you, my shades. The circus now truly begins!~ [KALAH03] */ GOTO 2
  IF ~~ THEN REPLY #18762 /* ~Nooooooo! *cough* *cough* *cough* This isn't what was supposed to happen! This isn't what was promised to me!~ [KALAH11] */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18763 /* ~I cannot stay here, however. I will probably be in Athkatla, as the Harpers have a base of sorts within. If you can find it, that's where I'll be.~ */
  IF ~~ THEN DO ~GiveItem("POTN20",LastTalkedToBy)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18764 /* ~No, I am not. Why? Why do you call them awful?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18765 /* ~No, I am not one of the Cowled Wizards, but I am seeking Valygar on their behalf.~ */
  IF ~~ THEN DO ~GiveItem("POTN09",LastTalkedToBy)
EscapeArea()
~ EXIT
END

IF ~True()~ THEN BEGIN 4 // from:
  SAY #11865 /* ~I have heard enough of your meanderings.~ */
  IF ~~ THEN EXIT
END
