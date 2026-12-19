// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRAMB02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRAMB02~

IF ~~ THEN BEGIN 0 // from:
  SAY #49390 /* ~We do best, animal! Gerg did not sign on to be smacked about by filthy dog.~ */
  IF ~~ THEN EXTERN ~FIRAMB03~ 0
END

IF ~  Global("SPRITE_IS_DEADFIRAMB01","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #49396 /* ~Gerg not ready to die in stinkhold like this! I leave!~ */
  IF ~~ THEN DO ~ActionOverride("firamb03",EscapeArea())
EscapeArea()
~ EXIT
END
