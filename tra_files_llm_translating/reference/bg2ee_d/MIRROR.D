// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MIRROR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MIRROR~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #23343 /* ~Care to let me see the place then? How about upstairs?~ */
  IF ~~ THEN REPLY #23344 /* ~Interesting. Well, I'll be off.~ */ EXTERN ~DEATH2~ 11
  IF ~~ THEN REPLY #23345 /* ~Good talking to you. Be... be careful, friend.~ */ EXIT
END
