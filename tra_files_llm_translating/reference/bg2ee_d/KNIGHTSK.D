// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KNIGHTSK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KNIGHTSK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11871 /* ~Thou couldst not cure what was done, but surely thy magics have increased, master! Thou didst care for me once—let me help in thy search... do not forget me here forever! Pleeaaaase!~ */
  IF ~~ THEN EXIT
END
