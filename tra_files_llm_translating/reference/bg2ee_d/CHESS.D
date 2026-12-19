// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHESS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHESS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23074 /* ~It sounds like a foolish and prideful undertaking, if you ask me.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23075 /* ~I am Meronia, a Harper stationed here. You can identify us by the amulets we wear, though that is only in this city. Exactly what I do here, that is Harper business.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END
