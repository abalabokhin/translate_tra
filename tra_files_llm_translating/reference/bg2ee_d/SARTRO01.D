// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARTRO01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARTRO01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71363 /* ~We don't talk to civilians—Gromnir's orders! Speak to the captain if you have business here.~ */
  IF ~~ THEN EXIT
END
