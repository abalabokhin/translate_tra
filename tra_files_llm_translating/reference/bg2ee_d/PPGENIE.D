// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPGENIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPGENIE~

IF ~~ THEN BEGIN 0 // from:
  SAY #48253 /* ~Long has been the solitude, long has been the wait for release. Now come you.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #48254 /* ~My duty is simple. A gift for you that have broken the seal. Ask no more, for I am freed.~ */
  IF ~~ THEN EXIT
END
