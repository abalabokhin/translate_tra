// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20719 /* ~And who might you be then, blind one?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20720 /* ~How do you get about, then, if you have no eyes? The idea of forcing your followers to be blind seems to me a foolish one.~ */
  IF ~~ THEN EXIT
END
