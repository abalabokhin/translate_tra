// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHADRA01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHADRA01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #33401 /* ~How amusing that you petty fleshlings would dare disturb the slumber of the shadow dragon. Are you daft? Blind? Whatever, I shall tear your bodies apart and feast on your innards while you whimper and cry for mercy.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
