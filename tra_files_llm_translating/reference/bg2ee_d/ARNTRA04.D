// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNTRA04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNTRA04~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39118 /* ~Ha! Finally! I hate these stupid trap courses. I'll simply press this idiot button and...~ */
  IF ~~ THEN DO ~Face(10)
SetGlobal("KillArntra04","AR0307",1)
~ EXIT
END
