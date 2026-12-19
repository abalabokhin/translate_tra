// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARALEGS.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARALEGS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #73376 /* ~You there! Find an inn and get inside! It's far too dangerous out here!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
