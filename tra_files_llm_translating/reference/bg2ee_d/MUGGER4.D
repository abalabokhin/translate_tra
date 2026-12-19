// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUGGER4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUGGER4~

IF ~~ THEN BEGIN 0 // from:
  SAY #19738 /* ~I hears ya, boss.~ */
  IF ~~ THEN EXTERN ~SLVIC01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #19742 /* ~I gots it. Yup.~ */
  IF ~~ THEN EXTERN ~MUGGER2~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #19744 /* ~I's rights behind ya, boss.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
