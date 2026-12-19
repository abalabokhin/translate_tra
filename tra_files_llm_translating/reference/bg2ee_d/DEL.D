// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEL~

IF ~~ THEN BEGIN 0 // from:
  SAY #4407 /* ~From soil to sea, grant me the bones of the slain to slay our enemies in turn!~ */
  IF ~~ THEN EXTERN ~YOSHJ~ 36
END

IF ~~ THEN BEGIN 1 // from:
  SAY #4408 /* ~Anguiliian~ */
  IF ~~ THEN EXTERN ~YOSHJ~ 37
END
