// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HLSHADE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HLSHADE~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #55970 /* ~Long have I guarded. Long have I suffered. Who are you, manling, to seek the mortal shell of Kangaxx?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #55971 /* ~When Evil was torn asunder, three pieces were locked away. For a millennium, I have guarded this piece, dispensing death to those that follow Darkness.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #55972 /* ~You are no different, manling. Your death was ordained when Kangaxx fell.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
