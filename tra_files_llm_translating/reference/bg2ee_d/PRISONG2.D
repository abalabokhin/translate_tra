// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRISONG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRISONG2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #29754 /* ~I'm sorry, but the prison is closed during the evening... no outside admittance is allowed. If you wish to visit a prisoner, return in the morn.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END
