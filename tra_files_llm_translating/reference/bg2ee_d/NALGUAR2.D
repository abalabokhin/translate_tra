// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALGUAR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALGUAR2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #46232 /* ~Intruders! We have intruders within the house! Kill them! A trial would bring too much scrutiny!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
