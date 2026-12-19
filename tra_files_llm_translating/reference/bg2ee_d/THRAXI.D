// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THRAXI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THRAXI~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #2307 /* ~Vittorio,

You drunken bastard! Give me back the gong or face the wrath of the Mercenaries of Riatavin! We shall remain at Delosar's Inn until you get it back. Weasel! Scum! Drunken lout!

Captain Dennis~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2309 /* ~A favorite toy of the halfling thief Regis, perfect for making people see his point of view.

STATISTICS:

Charge abilities:
– Dire Charm once per day (Save vs. Spell negates)
  Range: 35 ft.
  Duration: 1 turn
  Area of Effect: 1 creature

Weight: 1~ */
  IF ~~ THEN GOTO 2
END

IF ~False()~ THEN BEGIN 2 // from: 1.0
  SAY #2312 /* ~This door is extremely thick and heavy. It will take more force than you can muster to open it. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2314 /* ~It appears as if construction for a second level was started but never finished.~ */
  IF ~~ THEN EXTERN ~HAERDAJ~ 49
  IF ~~ THEN EXIT
END
