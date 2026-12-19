// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW24.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW24~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52879 /* ~Enter, and welcome to my store. I offer potions of drow design, as well as the work of the finest enslaved alchemists. What have you need of, <BROTHERSISTER>?~ */
  IF ~~ THEN REPLY #52924 /* ~Let me see the stock you keep.~ */ DO ~StartStore("uddrow24",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52925 /* ~Nothing at the moment.~ */ GOTO 2
  IF ~~ THEN REPLY #52926 /* ~I would've thought drow potions finer than any other. Why carry anything else?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #52928 /* ~There is nothing better than drow craftsmanship or alchemy, but we also take what we wish from those undeserving. You should know this.~ */
  IF ~~ THEN REPLY #52930 /* ~Of course. May I see your inventory now?~ */ DO ~StartStore("uddrow24",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52931 /* ~Certainly. I'll be going now.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #52929 /* ~May darkness protect.~ */
  IF ~~ THEN EXIT
END
