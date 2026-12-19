// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARELF05.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARELF05~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71424 /* ~We used to be able to rely on the dwarves when we needed help, but that was long ago. Now they treat us as bad as the humans do.~ */
  IF ~~ THEN EXIT
END
