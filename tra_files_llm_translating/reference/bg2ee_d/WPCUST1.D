// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WPCUST1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WPCUST1~

IF ~RandomNum(2,1)~ THEN BEGIN 0 // from:
  SAY #71117 /* ~Lousy weather. Lousy life. Lousy kids. Lousy wife.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)~ THEN BEGIN 1 // from:
  SAY #71118 /* ~Life never turns out as well as you'd expect it to. If you're born poor, you die poor.~ */
  IF ~~ THEN EXIT
END
