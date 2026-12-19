// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : POGHM7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~POGHM7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~True()~ THEN BEGIN 0 // from:
  SAY #3419 /* ~My comrades... fallen... My last breaths are of rage.~ */
  IF ~~ THEN REPLY #3421 /* ~Andorian~ */ EXIT
  IF ~~ THEN REPLY #3483 /* ~Hear ye! Hear ye!~ */ GOTO 1
  IF ~~ THEN REPLY #3485 /* ~Gaius~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3487 /* ~Blessed Bolt~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3491 /* ~This is a crossbow bolt that has been permanently enchanted with the spell Bless. The enchantment will remain until it is fired out of a crossbow, at which time the magic will fade. It has been fabled that if a rakshasa is struck with this bolt, it will die instantly.

STATISTICS:

THAC0: +1
Damage: 1d8+1 (missile)
Launcher: Crossbow

Weight: 0~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6365 /* ~Orc Leather +3~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #9107 /* ~Yoshimo~ */
  IF ~~ THEN EXIT
END
