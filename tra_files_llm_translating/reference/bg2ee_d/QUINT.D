// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QUINT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QUINT~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #24707 /* ~This place isn't open to your kind anymore. This estate and all its possessions are now in the care of Family Roenall. Move along, rabble.~ */
  IF ~~ THEN EXIT
END
