// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNWAR06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNWAR06~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #39286 /* ~I wondered if you might eventually drag yourself over to me. I'm afraid your Mistress Bodhi shall have to remain in her graveyard lair. Your little invasion shall end here and her plans with it!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
