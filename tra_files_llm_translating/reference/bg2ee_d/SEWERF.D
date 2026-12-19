// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SEWERF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SEWERF~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19937 /* ~Away from me, beggar!~ */
  IF ~~ THEN EXIT
END
