// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RODNIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RODNIM~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11786 /* ~Calmly, my friend. How is it that I can help?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
