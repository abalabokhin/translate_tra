// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIREXE01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIREXE01~

IF ~~ THEN BEGIN 0 // from:
  SAY #48282 /* ~Aye, sir!~ */
  IF ~~ THEN EXTERN ~PIRPRV01~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #48292 /* ~Aye aye, sir!~ */
  IF ~~ THEN DO ~ActionOverride("pirgrd01",EscapeArea())
EscapeArea()~ EXIT
END
