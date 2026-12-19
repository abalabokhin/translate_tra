// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMPUN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMPUN~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17168 /* ~I, Hendak, plead with you to aid people who have little to give you in return except their eternal gratitude!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
