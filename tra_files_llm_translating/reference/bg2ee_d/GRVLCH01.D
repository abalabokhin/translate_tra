// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GRVLCH01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GRVLCH01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #59588 /* ~Long have I rested in the halls below the Old City. Long have I been at peace. Your disturbance shall not go unpunished!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
