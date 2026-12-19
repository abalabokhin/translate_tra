// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JANGIT02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JANGIT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #34465 /* ~(A voice rings out within your mind.)

Hold, brother! I sense treachery!~ */
  IF ~~ THEN DO ~Enemy()~ EXTERN ~JANGIT01~ 1
END
