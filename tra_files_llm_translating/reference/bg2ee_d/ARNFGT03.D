// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNFGT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNFGT03~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #35078 /* ~You got business here, you do it and get out. I have my eye on you.~ */
  IF ~~ THEN EXIT
END
