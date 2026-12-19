// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RNGSHA02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RNGSHA02~

IF ~~ THEN BEGIN 0 // from:
  SAY #42120 /* ~Sssssthhh... Mazzy... you left us here... no matter... join the delightful darknesss... 

(The shadow chitters in a most disturbing manner.)~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 104
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42122 /* ~He's given us back... our existence... sssthhh... we're all here, Mazzy. Join us... embrace the master...~ */
  IF ~~ THEN EXTERN ~SHADEL~ 5
END
