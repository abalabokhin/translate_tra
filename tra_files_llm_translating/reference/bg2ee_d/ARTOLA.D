// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARTOLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARTOLA~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #19916 /* ~You are welcome to try. While I am bound, neither myself nor the flask can be damaged. While I am bound, I cannot give you your weapon.~ */
  IF ~~ THEN EXIT
END
