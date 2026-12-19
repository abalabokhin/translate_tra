// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STOLEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STOLEN2~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #58589 /* ~Pathetic attempt!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #58590 /* ~Your hands shall hang as trophies on my walls.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #58591 /* ~This mistake shall cost you your life.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
