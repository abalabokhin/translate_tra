// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #41005 /* ~I am... a guardian. Dead... dead was the king and covered was he, that the scars of victory not frighten the living.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #60931 /* ~Death must have beauty for the hero that falls; death must have beauty so others continue. Death... has a mask that lets others see. Death...~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
