// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARPRIS2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARPRIS2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #73344 /* ~Vinke grovels before your kindliness. Thank you for my freedom.~ */
  IF ~~ THEN DO ~ReputationInc(1)
EscapeArea()
~ EXIT
END
