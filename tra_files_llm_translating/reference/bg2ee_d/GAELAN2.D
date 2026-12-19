// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAELAN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAELAN2~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #38968 /* ~Traitor! I would've helped ye! Die!~ [GAELEN35] */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
