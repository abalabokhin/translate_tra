// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CREW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CREW~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #22195 /* ~You will find him by the Pit of the Faithless... do hurry, my <LADYLORD>! The beholder continues to mesmerize and murder the innocent even as we speak!~ */
  IF ~~ THEN EXIT
END
