// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6WILL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6WILL~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #53485 /* ~The paladins of the Order of the Radiant Heart are here to fight at your side, <CHARNAME>! Glorious shall our victory be if this great evil can be brought to an end!~ */
  IF ~~ THEN EXIT
END

IF ~Global("AttackedOrder","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #53530 /* ~We are betrayed! The fool <CHARNAME> attacks?! Fall back, paladins, fall back!~ */
  IF ~~ THEN DO ~ActionOverride("c6eric",EscapeArea())
ActionOverride("c6nerit",EscapeArea())
ActionOverride("c6bran",EscapeArea())
EscapeArea()~ EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #55918 /* ~It was a grand battle, friend. I must return to my duties elsewhere. I am proud to have fought this evil with you.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
