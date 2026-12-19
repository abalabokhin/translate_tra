// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GARDEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GARDEN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11282 /* ~Well, I can't say I appreciate Korgan's company or the crudeness of his tongue. But by the gods, one can't deny his prowess!~ [KELDOR79] */
  IF ~~ THEN EXIT
END
