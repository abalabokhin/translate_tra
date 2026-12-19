// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GLART.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GLART~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #19961 /* ~I guess that makes sense, but it feels wrong. My head... hurts more when we split up. I guess I'll manage. I'm not going to let the dagger get me.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Dead("GARCLAX")
~ THEN BEGIN 1 // from:
  SAY #20610 /* ~It was my home, though it was a long time ago. I trained as a druid in the Forest of Tethir. Before that... well, I am told it was a chaotic time.~ */
  IF ~~ THEN EXIT
END
