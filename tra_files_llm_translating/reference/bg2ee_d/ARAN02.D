// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARAN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARAN02~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #39141 /* ~I admit I never thought the bitch Bodhi would have the courage to invade. No matter. You shall be the first to fall!~ [ARAN22] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
